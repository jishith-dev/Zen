#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <stdbool.h>
#include <time.h>
#include <winsock2.h>
#include <ws2tcpip.h>
#include <windows.h>
#include <psapi.h>
#include <tlhelp32.h>
#include <direct.h>
#include <conio.h>
#pragma comment(lib, "ws2_32.lib")
#pragma comment(lib, "psapi.lib")
#include <io.h>
#include <openssl/evp.h>
#include <openssl/hmac.h>
#include <openssl/rand.h>
#include <stdint.h>
#include <stdarg.h>
#include "zenArc.h"
#include <time.h>
#include <ctype.h>

static UINT zen_old_cp;

static void zen_restore_cp(void) { SetConsoleOutputCP(zen_old_cp); }

__attribute__((constructor)) static void zen_utf8_console(void) {
  zen_old_cp = GetConsoleOutputCP();
  SetConsoleOutputCP(CP_UTF8);
  atexit(zen_restore_cp);
}

static void zen_error(const char *type, const char *msg) {
  fprintf(stderr, "\033[1;31m[Zen  %s]\n  └── %s\033[0m\n", type, msg);
  exit(1);
}

__attribute__((constructor)) static void _zen_win_init(void) {
  HANDLE h = GetStdHandle(STD_OUTPUT_HANDLE);
  DWORD mode = 0;
  if (GetConsoleMode(h, &mode)) {
    SetConsoleMode(h, mode | ENABLE_VIRTUAL_TERMINAL_PROCESSING);
  }
}

typedef void (*ZenThreadFn)(void *);

typedef struct {
  ZenThreadFn fn;
  void *arg;
  long id;
} ZenThreadData;

static HANDLE *zen_threads = NULL;
static int zen_thread_count = 0;
static int zen_thread_capacity = 0;

static volatile LONG zen_active_thread_count = 0;
static volatile LONG64 zen_next_thread_id = 0;
static __thread long zen_current_thread_id = -1; // -1 = main thread

static DWORD WINAPI _zen_thread_runner(LPVOID arg) {
  ZenThreadData *data = (ZenThreadData *)arg;

  zen_current_thread_id = data->id;

  data->fn(data->arg);

  InterlockedDecrement(&zen_active_thread_count);

  free(data);
  return 0;
}

void _zen_thread(ZenThreadFn fn, void *ctx) {
  if (zen_thread_count >= zen_thread_capacity) {
    int newCapacity = zen_thread_capacity == 0 ? 64 : zen_thread_capacity * 2;

    HANDLE *grown = realloc(zen_threads, sizeof(HANDLE) * newCapacity);

    if (!grown) {
      zen_error("MemoryError", "Failed to grow thread handle table");
    }

    zen_threads = grown;
    zen_thread_capacity = newCapacity;
  }

  ZenThreadData *data = malloc(sizeof(ZenThreadData));

  if (!data) {
    zen_error("MemoryError", "Failed to allocate thread context");
  }

  data->fn = fn;
  data->arg = ctx;
  data->id = (long)InterlockedIncrement64(&zen_next_thread_id) - 1;

  InterlockedIncrement(&zen_active_thread_count);

  HANDLE h = CreateThread(NULL, 0, _zen_thread_runner, data, 0, NULL);

  if (!h) {
    InterlockedDecrement(&zen_active_thread_count);
    free(data);

    zen_error("ThreadError", "Failed to create thread");
  }

  zen_threads[zen_thread_count++] = h;
}

void _threads_waitAll() {
  for (int i = 0; i < zen_thread_count; i++) {
    WaitForSingleObject(zen_threads[i], INFINITE);
    CloseHandle(zen_threads[i]);
  }

  zen_thread_count = 0;
}

long _threads_count(void) { return (long)zen_active_thread_count; }

long _threads_currentId(void) { return zen_current_thread_id; }

char *_sys_clipboard_get(void) {
  if (!OpenClipboard(NULL))
    zen_error("ClipboardError", "Failed to read from clipboard");

  HANDLE h = GetClipboardData(CF_TEXT);

  if (!h) {
    CloseClipboard();
    char *out = zen_string_alloc(0);
    if (!out)
      zen_error("MemoryError", "Failed to allocate memory for clipboard buffer");
    out[0] = '\0';
    return out;
  }

  char *data = (char *)GlobalLock(h);
  size_t len = data ? strlen(data) : 0;

  char *out = zen_string_alloc(len);
  if (!out) {
    GlobalUnlock(h);
    CloseClipboard();
    zen_error("MemoryError", "Failed to allocate memory for clipboard buffer");
  }

  if (data)
    memcpy(out, data, len);
  out[len] = '\0';

  GlobalUnlock(h);
  CloseClipboard();

  return out;
}

void _sys_clipboard_set(const char *text) {
  if (!text)
    zen_error("ClipboardError", "Cannot set clipboard to null text");

  if (!OpenClipboard(NULL))
    zen_error("ClipboardError", "Failed to write to clipboard");

  EmptyClipboard();

  size_t len = strlen(text) + 1;
  HGLOBAL hMem = GlobalAlloc(GMEM_MOVEABLE, len);

  if (!hMem) {
    CloseClipboard();
    zen_error("MemoryError", "Failed to allocate clipboard memory");
  }

  memcpy(GlobalLock(hMem), text, len);
  GlobalUnlock(hMem);

  SetClipboardData(CF_TEXT, hMem);
  CloseClipboard();
}

void _sys_clipboard_clear(void) { _sys_clipboard_set(""); }

int _sys_clipboard_hasText(void) {
  char *text = _sys_clipboard_get();
  int has = text[0] != '\0';
  zen_release(text);
  return has;
}

#define ZRE_MAX 4096

enum { ZRE_JMP, ZRE_SPLIT, ZRE_SET, ZRE_BOL, ZRE_EOL, ZRE_END };

typedef struct {
  int op, a, b;
  unsigned char set[32];
} zre_node;

typedef struct {
  int s, e, lo, hi;
} zre_frag;

typedef struct {
  zre_node nodes[ZRE_MAX];
  int mark[ZRE_MAX], list[2][ZRE_MAX];
  int n, depth, err, gen, len, count, hit;
  const char *p;
} zre;

static zre_frag zre_alt(zre *r);

static int zre_new(zre *r, int op, int a, int b) {
  if (r->n >= ZRE_MAX) {
    r->err = 1;
    return 0;
  }
  zre_node *x = &r->nodes[r->n];
  x->op = op;
  x->a = a;
  x->b = b;
  memset(x->set, 0, 32);
  return r->n++;
}

static void zre_add_char(zre_node *x, int c) { x->set[c >> 3] |= 1 << (c & 7); }

static int zre_class(zre *r, zre_node *x) {
  static const struct {
    const char *name;
    int (*fn)(int);
  } cls[] = {{"alnum", isalnum}, {"alpha", isalpha}, {"blank", isblank},
             {"cntrl", iscntrl}, {"digit", isdigit}, {"graph", isgraph},
             {"lower", islower}, {"print", isprint}, {"punct", ispunct},
             {"space", isspace}, {"upper", isupper}, {"xdigit", isxdigit}};
  const char *end = strstr(r->p + 2, ":]");
  if (!end)
    return 0;
  size_t len = end - (r->p + 2);
  for (int i = 0; i < 12; i++) {
    if (strlen(cls[i].name) == len && !memcmp(cls[i].name, r->p + 2, len)) {
      for (int c = 1; c < 256; c++)
        if (cls[i].fn(c))
          zre_add_char(x, c);
      r->p = end + 2;
      return 1;
    }
  }
  return 0;
}

static void zre_bracket(zre *r, zre_node *x) {
  int neg = *r->p == '^';
  if (neg)
    r->p++;
  for (int first = 1; *r->p && (first || *r->p != ']'); first = 0) {
    if (r->p[0] == '[' && r->p[1] == ':') {
      if (!zre_class(r, x)) {
        r->err = 1;
        return;
      }
      continue;
    }
    int lo = (unsigned char)*r->p++, hi = lo;
    if (r->p[0] == '-' && r->p[1] && r->p[1] != ']') {
      hi = (unsigned char)r->p[1];
      r->p += 2;
    }
    if (hi < lo)
      r->err = 1;
    for (int c = lo; c <= hi; c++)
      zre_add_char(x, c);
  }
  if (*r->p != ']') {
    r->err = 1;
    return;
  }
  r->p++;
  if (neg)
    for (int i = 0; i < 32; i++)
      x->set[i] ^= 0xFF;
}

static zre_frag zre_atom(zre *r) {
  zre_frag f;
  f.lo = r->n;
  int c = (unsigned char)*r->p++;
  if (c == '(') {
    r->depth++;
    zre_frag g = zre_alt(r);
    r->depth--;
    if (*r->p == ')')
      r->p++;
    else
      r->err = 1;
    g.lo = f.lo;
    g.hi = r->n;
    return g;
  }
  f.e = zre_new(r, ZRE_JMP, -1, -1);
  if (c == '^' || c == '$') {
    f.s = zre_new(r, c == '^' ? ZRE_BOL : ZRE_EOL, f.e, -1);
  } else {
    f.s = zre_new(r, ZRE_SET, f.e, -1);
    zre_node *x = &r->nodes[f.s];
    if (c == '.') {
      memset(x->set, 0xFF, 32);
    } else if (c == '[') {
      zre_bracket(r, x);
    } else {
      if (c == '*' || c == '+' || c == '?')
        r->err = 1;
      if (c == '\\') {
        if (*r->p)
          c = (unsigned char)*r->p++;
        else
          r->err = 1;
      }
      zre_add_char(x, c);
    }
  }
  f.hi = r->n;
  return f;
}

static zre_frag zre_clone(zre *r, zre_frag f) {
  int off = r->n - f.lo;
  for (int i = f.lo; i < f.hi && !r->err; i++) {
    int k = zre_new(r, ZRE_JMP, -1, -1);
    if (r->err)
      break;
    r->nodes[k] = r->nodes[i];
    if (r->nodes[k].a >= 0)
      r->nodes[k].a += off;
    if (r->nodes[k].b >= 0)
      r->nodes[k].b += off;
  }
  zre_frag g = {f.s + off, f.e + off, f.lo + off, f.hi + off};
  return g;
}

static zre_frag zre_loop(zre *r, zre_frag f, int skip, int repeat) {
  int e = zre_new(r, ZRE_JMP, -1, -1);
  int split = zre_new(r, ZRE_SPLIT, f.s, e);
  r->nodes[f.e].a = repeat ? split : e;
  if (skip)
    f.s = split;
  f.e = e;
  f.hi = r->n;
  return f;
}

static int zre_number(zre *r) {
  int v = 0;
  while (isdigit((unsigned char)*r->p)) {
    v = v * 10 + (*r->p++ - '0');
    if (v > 255) {
      r->err = 1;
      return 0;
    }
  }
  return v;
}

static zre_frag zre_bound(zre *r, zre_frag f) {
  int m = zre_number(r), n = m;
  if (*r->p == ',') {
    r->p++;
    n = isdigit((unsigned char)*r->p) ? zre_number(r) : -1;
  }
  if (*r->p != '}' || (n >= 0 && n < m)) {
    r->err = 1;
    return f;
  }
  r->p++;
  zre_frag out;
  out.lo = f.lo;
  out.s = out.e = zre_new(r, ZRE_JMP, -1, -1);
  int count = n < 0 ? m + 1 : n;
  zre_frag cur = f;
  for (int k = 0; k < count && !r->err; k++) {
    zre_frag next = cur;
    if (k + 1 < count)
      next = zre_clone(r, cur);
    if (k >= m)
      cur = zre_loop(r, cur, 1, n < 0);
    r->nodes[out.e].a = cur.s;
    out.e = cur.e;
    cur = next;
  }
  out.hi = r->n;
  return out;
}

static zre_frag zre_repeat(zre *r) {
  zre_frag f = zre_atom(r);
  while (!r->err) {
    char c = *r->p;
    if (c == '*' || c == '+' || c == '?') {
      r->p++;
      f = zre_loop(r, f, c != '+', c != '?');
    } else if (c == '{' && isdigit((unsigned char)r->p[1])) {
      r->p++;
      f = zre_bound(r, f);
    } else {
      break;
    }
  }
  return f;
}

static zre_frag zre_cat(zre *r) {
  zre_frag f;
  f.lo = r->n;
  f.s = f.e = zre_new(r, ZRE_JMP, -1, -1);
  while (!r->err && *r->p && *r->p != '|' && !(*r->p == ')' && r->depth)) {
    zre_frag g = zre_repeat(r);
    r->nodes[f.e].a = g.s;
    f.e = g.e;
  }
  f.hi = r->n;
  return f;
}

static zre_frag zre_alt(zre *r) {
  zre_frag f = zre_cat(r);
  while (!r->err && *r->p == '|') {
    r->p++;
    zre_frag g = zre_cat(r);
    int e = zre_new(r, ZRE_JMP, -1, -1);
    int s = zre_new(r, ZRE_SPLIT, f.s, g.s);
    r->nodes[f.e].a = e;
    r->nodes[g.e].a = e;
    f.s = s;
    f.e = e;
    f.hi = r->n;
  }
  return f;
}

static void zre_step(zre *r, int i, int pos, int *list) {
  if (r->mark[i] == r->gen)
    return;
  r->mark[i] = r->gen;
  zre_node *x = &r->nodes[i];
  switch (x->op) {
  case ZRE_SPLIT:
    zre_step(r, x->a, pos, list);
    zre_step(r, x->b, pos, list);
    break;
  case ZRE_JMP:
    zre_step(r, x->a, pos, list);
    break;
  case ZRE_BOL:
    if (pos == 0)
      zre_step(r, x->a, pos, list);
    break;
  case ZRE_EOL:
    if (pos == r->len)
      zre_step(r, x->a, pos, list);
    break;
  case ZRE_SET:
    list[r->count++] = i;
    break;
  default:
    r->hit = 1;
  }
}

int _zen_regex_match(const char *str, const char *pattern) {
  zre *r = calloc(1, sizeof(zre));
  if (!r)
    return -1;
  r->p = pattern;
  zre_frag f = zre_alt(r);
  int end = zre_new(r, ZRE_END, -1, -1);
  if (r->err) {
    free(r);
    return -1;
  }
  r->nodes[f.e].a = end;
  r->len = (int)strlen(str);
  r->gen = 1;
  zre_step(r, f.s, 0, r->list[0]);
  int cur = 0;
  for (int pos = 0; pos < r->len && !r->hit; pos++) {
    int total = r->count, c = (unsigned char)str[pos];
    r->count = 0;
    r->gen++;
    for (int k = 0; k < total; k++) {
      zre_node *x = &r->nodes[r->list[cur][k]];
      if (x->set[c >> 3] & (1 << (c & 7)))
        zre_step(r, x->a, pos + 1, r->list[!cur]);
    }
    zre_step(r, f.s, pos + 1, r->list[!cur]);
    cur = !cur;
  }
  int hit = r->hit;
  free(r);
  return hit;
}

double _sys_performance() {

  static LARGE_INTEGER freq;
  static int initialized = 0;

  if (!initialized) {
    QueryPerformanceFrequency(&freq);
    initialized = 1;
  }

  LARGE_INTEGER counter;
  QueryPerformanceCounter(&counter);

  return (double)counter.QuadPart * 1000.0 / (double)freq.QuadPart;
}

char *_sys_input(const char *prompt) {

  char buf[1024];

  if (prompt != NULL) {
    printf("%s", prompt);
    fflush(stdout);
  }

  if (!fgets(buf, sizeof(buf), stdin)) {
    buf[0] = '\0';
  }

  // remove newline
  size_t len = strlen(buf);
  if (len > 0 && buf[len - 1] == '\n') {
    buf[len - 1] = '\0';
  }

  // allocate fresh memory per call
  char *out = zen_string_alloc(len);

  if (!out) {
    fprintf(
        stderr,
        "\033[1;31m[Zen  MemoryError]\n  └── Failed to allocate memory for input buffer\033[0m\n");
    exit(1);
  }

  strcpy(out, buf);

  return out;
}

void _sys_panic(const char *msg) {
  fprintf(stderr, "\033[1;31m");

  fprintf(stderr, "[Zen  PanicError]\n  └── %s\n", msg);

  fprintf(stderr, "\033[0m");

  exit(1);
}

void _sys_color(const char *color) {

  if (strcmp(color, "black") == 0)
    printf("\033[30m");

  else if (strcmp(color, "red") == 0)
    printf("\033[31m");

  else if (strcmp(color, "green") == 0)
    printf("\033[32m");

  else if (strcmp(color, "yellow") == 0)
    printf("\033[33m");

  else if (strcmp(color, "blue") == 0)
    printf("\033[34m");

  else if (strcmp(color, "magenta") == 0)
    printf("\033[35m");

  else if (strcmp(color, "cyan") == 0)
    printf("\033[36m");

  else if (strcmp(color, "white") == 0)
    printf("\033[37m");

  else if (strcmp(color, "brightBlack") == 0)
    printf("\033[90m");

  else if (strcmp(color, "brightRed") == 0)
    printf("\033[91m");

  else if (strcmp(color, "brightGreen") == 0)
    printf("\033[92m");

  else if (strcmp(color, "brightYellow") == 0)
    printf("\033[93m");

  else if (strcmp(color, "brightBlue") == 0)
    printf("\033[94m");

  else if (strcmp(color, "brightMagenta") == 0)
    printf("\033[95m");

  else if (strcmp(color, "brightCyan") == 0)
    printf("\033[96m");

  else if (strcmp(color, "brightWhite") == 0)
    printf("\033[97m");

  else if (strcmp(color, "bold") == 0)
    printf("\033[1m");

  else if (strcmp(color, "underline") == 0)
    printf("\033[4m");

  else if (strcmp(color, "reverse") == 0)
    printf("\033[7m");

  else if (strcmp(color, "reset") == 0)
    printf("\033[0m");

  fflush(stdout);
}

static const char *_time_time_raw() {
  static char buffer[32];

  time_t now = time(NULL);
  struct tm *t = localtime(&now);

  snprintf(buffer, sizeof(buffer), "%02d:%02d:%02d", t->tm_hour, t->tm_min, t->tm_sec);

  return buffer;
}

int _time_date() {
  time_t now = time(NULL);
  return localtime(&now)->tm_mday;
}

int _time_month() {
  time_t now = time(NULL);
  return localtime(&now)->tm_mon + 1;
}

int _time_day() {
  time_t now = time(NULL);
  return localtime(&now)->tm_wday;
}

int _time_year() {
  time_t now = time(NULL);
  return localtime(&now)->tm_year + 1900;
}

static const char *_os_battery_raw() {

  static char result[64];

  SYSTEM_POWER_STATUS s;

  if (!GetSystemPowerStatus(&s)) {
    return "unknown#0";
  }

  const char *state = s.ACLineStatus == 1 ? "charging" : "discharging";

  sprintf(result, "%s#%d", state, s.BatteryLifePercent);

  return result;
}

bool _net_online() {

  WSADATA wsa;
  WSAStartup(MAKEWORD(2, 2), &wsa);

  struct addrinfo *res;

  if (getaddrinfo("google.com", "80", NULL, &res) != 0) {
    WSACleanup();
    return false;
  }

  SOCKET sock = socket(res->ai_family, res->ai_socktype, res->ai_protocol);

  bool ok = connect(sock, res->ai_addr, (int)res->ai_addrlen) == 0;

  closesocket(sock);
  WSACleanup();

  freeaddrinfo(res);

  return ok;
}

int _os_cpuCount() {
  SYSTEM_INFO si;
  GetSystemInfo(&si);
  return (int)si.dwNumberOfProcessors;
}

static const char *_os_cpuArch_raw() { return "x86/amd64-windows"; }

static const char *_os_cpuModel_raw() { return "windows-cpu"; }

double _os_cpuSpeed() { return -1; }

long _os_totalMemory() {
  MEMORYSTATUSEX status;
  status.dwLength = sizeof(status);
  if (GlobalMemoryStatusEx(&status))
    return (long)(status.ullTotalPhys);
  return -1;
}

long _os_freeMemory() {
  MEMORYSTATUSEX status;
  status.dwLength = sizeof(status);
  if (GlobalMemoryStatusEx(&status))
    return (long)(status.ullAvailPhys);
  return -1;
}

long _os_usedMemory() {
  long t = _os_totalMemory();
  long f = _os_freeMemory();

  if (t == -1 || f == -1)
    return -1;
  return t - f;
}

long _os_processMemory() {
  PROCESS_MEMORY_COUNTERS pmc;
  if (GetProcessMemoryInfo(GetCurrentProcess(), &pmc, sizeof(pmc)))
    return (long)(pmc.WorkingSetSize / 1024);
  return -1;
}

static const char *_os_osName_raw() { return "Windows"; }

static const char *_os_osVersion_raw() { return "Windows-version"; }

char *_os_hostname() {
  char tmp[256];
  DWORD size = sizeof(tmp);

  if (!GetComputerNameA(tmp, &size))
    return zen_string_new("unknown");

  tmp[sizeof(tmp) - 1] = '\0';

  char *out = zen_string_alloc(strlen(tmp));
  if (!out)
    return zen_string_new("unknown");

  strcpy(out, tmp);
  return out;
}

static const char *_os_username_raw() {
  static char name[128];
  DWORD size = sizeof(name);
  if (GetUserNameA(name, &size))
    return name;
  return "unknown";
}

double _os_uptime() { return GetTickCount64() / 1000.0; }

int _fs_changeDir(const char *path) { return _chdir(path); }

char *_fs_cwd() {
  char *buf = zen_string_alloc(1023);
  if (!buf)
    return NULL;

  if (!_getcwd(buf, 1024)) {
    zen_release(buf);
    return NULL;
  }
  return buf;
}

static const char *_sys_getEnv_raw(const char *key) {
  const char *val = getenv(key);
  return val ? val : "";
}

char *_fs_readFile(const char *path) {
  FILE *f = fopen(path, "rb");
  if (!f) {
    char *empty = zen_string_alloc(0);
    empty[0] = '\0';
    return empty;
  }

  fseek(f, 0, SEEK_END);
  long size = ftell(f);
  rewind(f);

  char *buffer = zen_string_alloc(size);
  if (!buffer) {
    fclose(f);
    char *empty = zen_string_alloc(0);
    empty[0] = '\0';
    return empty;
  }

  fread(buffer, 1, size, f);
  buffer[size] = '\0';

  fclose(f);
  return buffer;
}

int _sys_exec(const char *cmd) {
  if (!cmd)
    return -1;
  return system(cmd);
}

int _fs_writeFile(const char *path, const char *content) {
  FILE *f = fopen(path, "wb");

  if (!f) {
    return 1;
  }

  size_t length = strlen(content);

  if (fwrite(content, 1, length, f) != length) {
    fclose(f);
    return 1;
  }

  fclose(f);
  return 0;
}

int _fs_appendFile(const char *path, const char *content) {
  FILE *f = fopen(path, "a");
  if (!f)
    return 1;

  fputs(content, f);
  fclose(f);

  return 0;
}

bool _fs_exists(const char *path) { return GetFileAttributesA(path) != INVALID_FILE_ATTRIBUTES; }

int _fs_deleteFile(const char *path) { return remove(path); }

int _fs_renameFile(const char *oldname, const char *newname) { return rename(oldname, newname); }

int _fs_makeDir(const char *path) { return _mkdir(path); }

char *_int_to_string(int x) {
  char *res = zen_string_alloc(19);

  int i = 0;
  int isNeg = 0;

  if (x == 0) {
    res[i++] = '0';
    res[i] = '\0';
    return res;
  }

  if (x < 0) {
    isNeg = 1;
    x = -x;
  }

  char temp[20];
  int t = 0;

  while (x > 0) {
    temp[t++] = (x % 10) + '0';
    x /= 10;
  }

  if (isNeg) {
    res[i++] = '-';
  }

  while (t > 0) {
    res[i++] = temp[--t];
  }

  res[i] = '\0';
  return res;
}

char *_long_to_string(long long x) {
  char *res = zen_string_alloc(31);

  int i = 0;
  int isNeg = 0;

  if (x == 0) {
    res[i++] = '0';
    res[i] = '\0';
    return res;
  }

  if (x < 0) {
    isNeg = 1;
    x = -x;
  }

  char temp[32];
  int t = 0;

  while (x > 0) {
    temp[t++] = (x % 10) + '0';
    x /= 10;
  }

  if (isNeg) {
    res[i++] = '-';
  }

  while (t > 0) {
    res[i++] = temp[--t];
  }

  res[i] = '\0';
  return res;
}

char *_double_to_string(double x) {
  int len = snprintf(NULL, 0, "%f", x);
  if (len < 0) {
    return NULL;
  }

  char *res = zen_string_alloc((size_t)len);
  if (!res) {
    return NULL;
  }

  snprintf(res, (size_t)len + 1, "%f", x);
  return res;
}

char *_bool_to_string(bool x) {
  const char *str = x ? "true" : "false";

  char *res = zen_string_alloc(strlen(str));
  strcpy(res, str);

  return res;
}

int _string_to_int(char *str) {
  if (str == NULL)
    return 0;

  int result = 0;
  int i = 0;
  int sign = 1;

  if (str[0] == '-') {
    sign = -1;
    i++;
  }

  while (str[i] != '\0') {
    if (str[i] < '0' || str[i] > '9') {
      break;
    }

    result = result * 10 + (str[i] - '0');
    i++;
  }

  return result * sign;
}

int _string_to_int_ascii(char *str) {
  if (!str || !*str)
    return 0;

  return (int)(unsigned char)str[0];
}

char *_int_to_string_ascii(int value) {
  char *out = zen_string_alloc(1);

  out[0] = (char)value;
  out[1] = '\0';

  return out;
}

double _string_to_double(char *str) {
  if (str == NULL)
    return 0.0;
  return atof(str);
}

bool _string_to_bool(char *str) { return (str != NULL && strlen(str) > 0); }

char *_str_concat(const char *a, const char *b) {
  if (!a)
    a = "";
  if (!b)
    b = "";

  size_t len_a = strlen(a);
  size_t len_b = strlen(b);

  char *res = zen_string_alloc(len_a + len_b);
  if (!res)
    return NULL;

  memcpy(res, a, len_a);
  memcpy(res + len_a, b, len_b);
  res[len_a + len_b] = '\0';

  return res;
}

char *_zen_char_to_string(char c) {
  char *s = zen_string_alloc(1);
  s[0] = c;
  s[1] = '\0';
  return s;
}

void _zen_str_check(const char *s, int i) {
  int color = _isatty(_fileno(stderr));

  if (!s) {
    fflush(stdout);
    if (color)
      fputs("\033[1;31m", stderr);
    fputs("[Zen RuntimeError] string is null", stderr);
    if (color)
      fputs("\033[0m", stderr);
    fputc('\n', stderr);
    exit(1);
  }
  long long len = (long long)strlen(s);
  if (i < 0 || (long long)i >= len) {
    char preview[11];
    int n = len < 10 ? (int)len : 10;
    for (int k = 0; k < n; k++)
      preview[k] = (s[k] >= 32 && s[k] < 127) ? s[k] : '?';
    preview[n] = '\0';

    fflush(stdout);
    if (color)
      fputs("\033[1;31m", stderr);
    fprintf(stderr, "[Zen RuntimeError] string index %d out of bounds (length %lld) in \"%s%s\"", i,
            len, preview, len > 10 ? "..." : "");
    if (color)
      fputs("\033[0m", stderr);
    fputc('\n', stderr);
    exit(1);
  }
}

static const char *_zen_last_slash(const char *path) {
  const char *fwd = strrchr(path, '/');
  const char *bwd = strrchr(path, '\\');

  if (fwd && bwd)
    return fwd > bwd ? fwd : bwd;
  return fwd ? fwd : bwd;
}

char *_path_basename(const char *path) {

  const char *slash = _zen_last_slash(path);

  if (!slash) {
    return zen_string_new(path);
  }

  return zen_string_new(slash + 1);
}

char *_path_dirname(const char *path) {

  const char *slash = _zen_last_slash(path);

  if (!slash) {
    return zen_string_new(".");
  }

  size_t len = slash - path;

  char *out = zen_string_alloc(len);

  strncpy(out, path, len);
  out[len] = '\0';

  return out;
}

char *_path_extname(const char *path) {

  const char *dot = strrchr(path, '.');

  if (!dot) {
    return zen_string_new("");
  }

  return zen_string_new(dot);
}

#define IS_SEP(c) ((c) == '/' || (c) == '\\')

static char *_path_dup(const char *s, size_t n) {
  char *out = (char *)malloc(n + 1);
  if (!out)
    return NULL;
  memcpy(out, s, n);
  out[n] = '\0';
  return out;
}

char *_path_join(int count, ...) {
  if (count < 2)
    return NULL;

  va_list args;
  va_start(args, count);

  char *result = _path_dup("", 0);
  if (!result) {
    va_end(args);
    return NULL;
  }

  for (int i = 0; i < count; i++) {
    const char *part = va_arg(args, const char *);
    if (!part) {
      free(result);
      va_end(args);
      return NULL;
    }

    size_t lenA = strlen(result);

    while (lenA > 1 && IS_SEP(result[lenA - 1])) {
      if (lenA == 3 && result[1] == ':')
        break;
      result[--lenA] = '\0';
    }

    if (i > 0) {
      while (IS_SEP(*part))
        part++;
    }
    size_t lenB = strlen(part);

    if (lenB == 0)
      continue;

    int needSep = lenA > 0 && !IS_SEP(result[lenA - 1]) && !(lenA == 2 && result[1] == ':');

    char *out = realloc(result, lenA + needSep + lenB + 1);

    if (!out) {
      free(result);
      va_end(args);
      return NULL;
    }

    result = out;

    if (needSep)
      result[lenA++] = '\\';

    memcpy(result + lenA, part, lenB + 1);
  }

  va_end(args);
  char *r = zen_string_new(result);
  free(result);
  return r;
}

static int isSep(char c) { return c == '/' || c == '\\'; }

char *_path_normalize(const char *path) {
  if (!path)
    path = "";

  size_t len = strlen(path);
  size_t i = 0;

  int drive = len >= 2 && path[1] == ':' && ((path[0] | 32) >= 'a' && (path[0] | 32) <= 'z');
  if (drive)
    i = 2;

  int unc = !drive && len > 2 && isSep(path[0]) && isSep(path[1]) && !isSep(path[2]);
  int absolute = unc || (i < len && isSep(path[i]));
  size_t pinned = unc ? 2 : 0;
  int trailing = len > 0 && isSep(path[len - 1]);

  const char **seg = malloc(sizeof(char *) * (len / 2 + 2));
  size_t *segLen = malloc(sizeof(size_t) * (len / 2 + 2));
  char *out = malloc(len + 4);

  if (!seg || !segLen || !out) {
    free(seg);
    free(segLen);
    free(out);
    return NULL;
  }

  size_t count = 0;

  while (i < len) {
    while (i < len && isSep(path[i]))
      i++;
    if (i >= len)
      break;

    size_t start = i;
    while (i < len && !isSep(path[i]))
      i++;
    size_t n = i - start;

    if (n == 1 && path[start] == '.')
      continue;

    if (n == 2 && path[start] == '.' && path[start + 1] == '.') {
      int lastIsParent = count > 0 && segLen[count - 1] == 2 && seg[count - 1][0] == '.' &&
                         seg[count - 1][1] == '.';

      if (count > pinned && !lastIsParent) {
        count--;
      } else if (!absolute) {
        seg[count] = path + start;
        segLen[count] = n;
        count++;
      }
      continue;
    }

    seg[count] = path + start;
    segLen[count] = n;
    count++;
  }

  size_t pos = 0;

  if (drive) {
    out[pos++] = path[0];
    out[pos++] = ':';
  }

  if (unc) {
    out[pos++] = '\\';
    out[pos++] = '\\';
  } else if (absolute) {
    out[pos++] = '\\';
  }

  for (size_t k = 0; k < count; k++) {
    if (k > 0)
      out[pos++] = '\\';
    memcpy(out + pos, seg[k], segLen[k]);
    pos += segLen[k];
  }

  if (count == 0 && !absolute)
    out[pos++] = '.';
  if (trailing && out[pos - 1] != '\\')
    out[pos++] = '\\';

  out[pos] = '\0';

  free(seg);
  free(segLen);

  char *r = zen_string_new(out);
  free(out);
  return r;
}

void _os_exit(int code) { exit(code); }

long _os_pid(void) { return (long)GetCurrentProcessId(); }

long _os_parentPid(void) {
  DWORD pid = GetCurrentProcessId();
  DWORD ppid = (DWORD)-1;

  HANDLE snap = CreateToolhelp32Snapshot(TH32CS_SNAPPROCESS, 0);

  if (snap == INVALID_HANDLE_VALUE)
    return -1;

  PROCESSENTRY32 pe;
  pe.dwSize = sizeof(PROCESSENTRY32);

  if (Process32First(snap, &pe)) {
    do {
      if (pe.th32ProcessID == pid) {
        ppid = pe.th32ParentProcessID;
        break;
      }
    } while (Process32Next(snap, &pe));
  }

  CloseHandle(snap);

  return (long)ppid;
}

char *_os_platform(void) { return zen_string_new("windows"); }

bool _os_isWindows(void) {
  char *p = _os_platform();
  bool result = (strcmp(p, "windows") == 0);
  zen_release(p);
  return result;
}

bool _os_isLinux(void) {
  char *p = _os_platform();
  bool result = (strcmp(p, "linux") == 0);
  zen_release(p);
  return result;
}

bool _os_isMac(void) {
  char *p = _os_platform();
  bool result = (strcmp(p, "darwin") == 0);
  zen_release(p);
  return result;
}

bool _os_isAndroid(void) {
  char *p = _os_platform();
  bool result = (strcmp(p, "android") == 0);
  zen_release(p);
  return result;
}

void _sys_setEnv(char *name, char *value) { _putenv_s(name, value); }

bool _sys_hasEnv(char *name) { return getenv(name) != NULL; }

char *_sys_readLine(void) {
  size_t bufsize = 256;
  char *buffer = (char *)malloc(bufsize);
  if (!buffer) {
    return zen_string_new("");
  }

  if (fgets(buffer, (int)bufsize, stdin) == NULL) {
    free(buffer);
    return zen_string_new("");
  }

  size_t len = strlen(buffer);
  if (len > 0 && buffer[len - 1] == '\n') {
    buffer[len - 1] = '\0';
    len--;
  }
  if (len > 0 && buffer[len - 1] == '\r') {
    buffer[len - 1] = '\0';
  }

  char *line = zen_string_new(buffer);
  free(buffer);
  return line;
}

char *_sys_execOutput(char *cmd) {
  FILE *pipe = _popen(cmd, "r");
  if (!pipe) {
    return zen_string_new("");
  }

  size_t capacity = 256;
  size_t length = 0;
  char *result = (char *)malloc(capacity);
  if (!result) {
    _pclose(pipe);
    return zen_string_new("");
  }
  result[0] = '\0';

  char chunk[256];
  while (fgets(chunk, sizeof(chunk), pipe) != NULL) {
    size_t chunkLen = strlen(chunk);

    while (length + chunkLen + 1 > capacity) {
      capacity *= 2;
      char *newResult = (char *)realloc(result, capacity);
      if (!newResult) {
        free(result);
        _pclose(pipe);
        return zen_string_new("");
      }
      result = newResult;
    }

    memcpy(result + length, chunk, chunkLen);
    length += chunkLen;
    result[length] = '\0';
  }

  _pclose(pipe);

  if (length > 0 && result[length - 1] == '\n') {
    result[length - 1] = '\0';
  }

  char *out = zen_string_new(result);
  free(result);
  return out;
}

long _time_millis(void) { return (long)GetTickCount64(); }

long _time_now(void) { return (long)time(NULL); }

char *_time_format(long t) {
  time_t timestamp = (time_t)t;

  struct tm *tm_info = localtime(&timestamp);

  if (!tm_info) {
    return NULL;
  }

  char *buffer = zen_string_alloc(31);

  if (!buffer) {
    return NULL;
  }

  strftime(buffer, 32, "%Y-%m-%d %H:%M:%S", tm_info);

  return buffer;
}

void _time_sleep(long ms) { Sleep((DWORD)ms); }

char *_os_homeDir() {
  const char *home = getenv("USERPROFILE");
  char *out;

  if (!home) {
    const char *drive = getenv("HOMEDRIVE");
    const char *path = getenv("HOMEPATH");

    if (drive && path) {
      out = zen_string_alloc(strlen(drive) + strlen(path));
      strcpy(out, drive);
      strcat(out, path);
      return out;
    }

    home = "";
  }

  out = zen_string_alloc(strlen(home));
  strcpy(out, home);
  return out;
}

static char *_sys_key_raw() {
  static char key[2] = "";

  if (!_kbhit()) {
    key[0] = '\0';
    return key;
  }

  int ch = _getch();

  if (ch == '\r' || ch == '\n') {
    return "enter";
  }

  key[0] = (char)ch;
  key[1] = '\0';
  return key;
}

// Ptr

void _zen_ptr_storeInt(void *p, int value) { *(int *)p = value; }

int _zen_ptr_loadInt(void *p) { return *(int *)p; }

void _zen_ptr_storeLong(void *p, long value) { *(long *)p = value; }

long _zen_ptr_loadLong(void *p) { return *(long *)p; }

void _zen_ptr_storeByte(void *p, int8_t value) { *(int8_t *)p = value; }

int8_t _zen_ptr_loadByte(void *p) { return *(int8_t *)p; }

void _zen_ptr_storeDouble(void *p, double value) { *(double *)p = value; }

double _zen_ptr_loadDouble(void *p) { return *(double *)p; }

void _zen_ptr_storeBool(void *p, bool value) { *(bool *)p = value; }

bool _zen_ptr_loadBool(void *p) { return *(bool *)p; }

void _zen_ptr_storeString(void *p, char *value) { *(char **)p = value; }

char *_zen_ptr_loadString(void *p) { return *(char **)p; }

void _zen_ptr_storePtr(void *p, void *value) { *(void **)p = value; }

void *_zen_ptr_loadPtr(void *p) { return *(void **)p; }

bool _zen_ptr_isNull(void *p) { return p == NULL; }

void *_zen_ptr_offset(void *p, int bytes) { return (void *)((char *)p + bytes); }

void _zen_ptr_copyFrom(void *dst, void *src, int bytes) { memcpy(dst, src, (size_t)bytes); }

void _zen_ptr_copyTo(void *src, void *dst, int bytes) { memcpy(dst, src, (size_t)bytes); }

int8_t _string_to_byte(const char *str) {
  if (!str || str[0] == '\0')
    return 0;

  return (int8_t)(unsigned char)str[0];
}

char *_byte_to_string(int8_t value) {
  char *str = zen_string_alloc(1);

  if (!str)
    return NULL;

  str[0] = (char)value;
  str[1] = '\0';

  return str;
}

void _zen_ptr_fill(void *p, int value, int bytes) { memset(p, value, (size_t)bytes); }

void _zen_ptr_free(void *p) { free(p); }

char *_str_dup(const char *s) {
  return zen_string_new(s);
}

bool _fs_isDir(const char *path) {
  if (!path)
    return false;
  DWORD a = GetFileAttributesA(path);
  return a != INVALID_FILE_ATTRIBUTES && (a & FILE_ATTRIBUTE_DIRECTORY) != 0;
}

bool _fs_isFile(const char *path) {
  if (!path)
    return false;
  DWORD a = GetFileAttributesA(path);
  return a != INVALID_FILE_ATTRIBUTES && (a & FILE_ATTRIBUTE_DIRECTORY) == 0;
}

typedef struct {
  DWORD pid;
  HANDLE handle;
} ZenProc;

static ZenProc *zen_procs = NULL;
static int zen_proc_count = 0;
static int zen_proc_cap = 0;
static SRWLOCK zen_proc_lock = SRWLOCK_INIT;

static int _zen_proc_find(DWORD pid) {
  for (int i = 0; i < zen_proc_count; i++) {
    if (zen_procs[i].pid == pid)
      return i;
  }
  return -1;
}

static void _zen_proc_add(DWORD pid, HANDLE h) {
  if (zen_proc_count >= zen_proc_cap) {
    int newCap = zen_proc_cap == 0 ? 16 : zen_proc_cap * 2;
    ZenProc *grown = realloc(zen_procs, sizeof(ZenProc) * newCap);
    if (!grown) {
      CloseHandle(h);
      return;
    }
    zen_procs = grown;
    zen_proc_cap = newCap;
  }

  zen_procs[zen_proc_count].pid = pid;
  zen_procs[zen_proc_count].handle = h;
  zen_proc_count++;
}

static void _zen_proc_remove(int index) {
  CloseHandle(zen_procs[index].handle);
  zen_procs[index] = zen_procs[zen_proc_count - 1];
  zen_proc_count--;
}

int64_t _sys_spawn(const char *cmd) {
  if (!cmd)
    return -1;

  const char *prefix = "cmd.exe /S /C \"";
  size_t len = strlen(prefix) + strlen(cmd) + 2;
  char *cmdline = (char *)malloc(len);
  if (!cmdline)
    return -1;

  snprintf(cmdline, len, "%s%s\"", prefix, cmd);

  STARTUPINFOA si;
  PROCESS_INFORMATION pi;
  ZeroMemory(&si, sizeof(si));
  ZeroMemory(&pi, sizeof(pi));
  si.cb = sizeof(si);

  BOOL ok = CreateProcessA(NULL, cmdline, NULL, NULL, FALSE, 0, NULL, NULL, &si, &pi);
  free(cmdline);

  if (!ok)
    return -1;

  CloseHandle(pi.hThread);

  AcquireSRWLockExclusive(&zen_proc_lock);
  _zen_proc_add(pi.dwProcessId, pi.hProcess);
  ReleaseSRWLockExclusive(&zen_proc_lock);

  return (int64_t)pi.dwProcessId;
}

int _sys_kill(int64_t pid, int sig) {
  if (pid <= 0)
    return -1;

  HANDLE h = NULL;
  int owned = 0;

  AcquireSRWLockShared(&zen_proc_lock);
  int i = _zen_proc_find((DWORD)pid);
  if (i >= 0)
    h = zen_procs[i].handle;
  ReleaseSRWLockShared(&zen_proc_lock);

  if (!h) {
    h = OpenProcess(PROCESS_TERMINATE | PROCESS_QUERY_LIMITED_INFORMATION, FALSE, (DWORD)pid);
    if (!h)
      return -1;
    owned = 1;
  }

  int result = -1;

  if (sig == 0) {
    DWORD code = 0;
    if (GetExitCodeProcess(h, &code) && code == STILL_ACTIVE)
      result = 0;
  } else {
    if (TerminateProcess(h, 1))
      result = 0;
  }

  if (owned)
    CloseHandle(h);
  return result;
}

int _sys_wait(int64_t pid) {
  if (pid <= 0)
    return -1;

  HANDLE h = NULL;
  int owned = 0;

  AcquireSRWLockShared(&zen_proc_lock);
  int i = _zen_proc_find((DWORD)pid);
  if (i >= 0)
    h = zen_procs[i].handle;
  ReleaseSRWLockShared(&zen_proc_lock);

  if (!h) {
    h = OpenProcess(SYNCHRONIZE | PROCESS_QUERY_LIMITED_INFORMATION, FALSE, (DWORD)pid);
    if (!h)
      return -1;
    owned = 1;
  }

  int result = -1;
  DWORD code = 0;

  if (WaitForSingleObject(h, INFINITE) == WAIT_OBJECT_0 && GetExitCodeProcess(h, &code)) {
    result = (int)code;
  }

  if (owned) {
    CloseHandle(h);
  } else {
    AcquireSRWLockExclusive(&zen_proc_lock);
    int j = _zen_proc_find((DWORD)pid);
    if (j >= 0)
      _zen_proc_remove(j);
    ReleaseSRWLockExclusive(&zen_proc_lock);
  }

  return result;
}

bool _sys_isRunning(int64_t pid) {
  if (pid <= 0)
    return false;

  HANDLE h = NULL;
  int owned = 0;

  AcquireSRWLockShared(&zen_proc_lock);
  int i = _zen_proc_find((DWORD)pid);
  if (i >= 0)
    h = zen_procs[i].handle;
  ReleaseSRWLockShared(&zen_proc_lock);

  if (!h) {
    h = OpenProcess(PROCESS_QUERY_LIMITED_INFORMATION, FALSE, (DWORD)pid);
    if (!h)
      return false;
    owned = 1;
  }

  DWORD code = 0;
  bool running = GetExitCodeProcess(h, &code) && code == STILL_ACTIVE;

  if (owned)
    CloseHandle(h);
  return running;
}

void _zen_string_free(char *s) { zen_release(s); }
char *_time_time() { return zen_string_new(_time_time_raw()); }
char *_os_battery() { return zen_string_new(_os_battery_raw()); }
char *_os_cpuArch() { return zen_string_new(_os_cpuArch_raw()); }
char *_os_cpuModel() { return zen_string_new(_os_cpuModel_raw()); }
char *_os_osName() { return zen_string_new(_os_osName_raw()); }
char *_os_osVersion() { return zen_string_new(_os_osVersion_raw()); }
char *_os_username() { return zen_string_new(_os_username_raw()); }
char *_sys_getEnv(const char *key) { return zen_string_new(_sys_getEnv_raw(key)); }
char *_sys_key() { return zen_string_new(_sys_key_raw()); }