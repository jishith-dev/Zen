#include "zenArc.h"

#include <stdatomic.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>

#define ZEN_MAX_TYPES 64

/* header sits right before the payload; 16 bytes keeps the payload aligned */
typedef struct {
  _Alignas(16) atomic_uint ref_count;
  uint16_t type;
  uint16_t small;
} ZenHeader;

_Static_assert(sizeof(ZenHeader) == 16, "ZenHeader must be 16 bytes");

static ZenDestroyFn zen_destroy_table[ZEN_MAX_TYPES];

#define HEADER_OF(obj) ((ZenHeader *)((char *)(obj) - sizeof(ZenHeader)))

#define ZEN_SMALL_BLOCK 64
#define ZEN_CACHE_MAX 256

static _Thread_local void *zen_cache[ZEN_CACHE_MAX];
static _Thread_local int zen_cache_n;

#ifdef ZEN_DEBUG
static atomic_long zen_live_total;
static atomic_long zen_live_by_type[ZEN_MAX_TYPES];
static atomic_flag zen_report_registered = ATOMIC_FLAG_INIT;

static void zen_leak_report(void) {
  long total = atomic_load(&zen_live_total);
  if (total == 0)
    return;

  fprintf(stderr, "[Zen LeakReport]\n  └── %ld object(s) still alive at exit\n", total);
  for (int t = 0; t < ZEN_MAX_TYPES; t++) {
    long n = atomic_load(&zen_live_by_type[t]);
    if (n != 0)
      fprintf(stderr, "      type %d: %ld\n", t, n);
  }
}
#endif

static void zen_arc_fatal(const char *msg) {
  fprintf(stderr, "[Zen RuntimeError]\n  └── %s\n", msg);
  exit(1);
}

void zen_register_destroy(uint32_t type, ZenDestroyFn fn) {
  if (type >= ZEN_MAX_TYPES)
    zen_arc_fatal("Invalid heap object type");
  zen_destroy_table[type] = fn;
}

void *zen_alloc(size_t size, uint32_t type) {
  if (type >= ZEN_MAX_TYPES)
    zen_arc_fatal("Invalid heap object type");

  size_t total = sizeof(ZenHeader) + size;
  ZenHeader *h;
  if (total <= ZEN_SMALL_BLOCK)
    h = zen_cache_n > 0 ? (ZenHeader *)zen_cache[--zen_cache_n] : (ZenHeader *)malloc(ZEN_SMALL_BLOCK);
  else
    h = (ZenHeader *)malloc(total);
  if (h == NULL)
    zen_arc_fatal("Out of memory");

  atomic_init(&h->ref_count, 1);
  h->type = type;
  h->small = (total <= ZEN_SMALL_BLOCK);

#ifdef ZEN_DEBUG
  if (!atomic_flag_test_and_set(&zen_report_registered))
    atexit(zen_leak_report);
  atomic_fetch_add(&zen_live_total, 1);
  atomic_fetch_add(&zen_live_by_type[type], 1);
#endif

  return (char *)h + sizeof(ZenHeader);
}

void zen_retain(void *object) {
  if (object == NULL)
    return;

  atomic_fetch_add_explicit(&HEADER_OF(object)->ref_count, 1, memory_order_relaxed);
}

void zen_release(void *object) {
  if (object == NULL)
    return;

  ZenHeader *h = HEADER_OF(object);

  unsigned prev = atomic_fetch_sub_explicit(&h->ref_count, 1, memory_order_release);

#ifdef ZEN_DEBUG
  if (prev == 0) {
    fprintf(stderr, "[Zen RuntimeError]\n  └── Release of an object whose count is already zero\n");
    abort();
  }
#endif

  if (prev == 1) {
    atomic_thread_fence(memory_order_acquire);

    ZenDestroyFn fn = zen_destroy_table[h->type];
    if (fn != NULL)
      fn(object);

#ifdef ZEN_DEBUG
    atomic_fetch_sub(&zen_live_total, 1);
    atomic_fetch_sub(&zen_live_by_type[h->type], 1);
#endif
    // if (h->small && zen_cache_n < 0)
    if (h->small && zen_cache_n < ZEN_CACHE_MAX)
      zen_cache[zen_cache_n++] = h;
    else
      free(h);
  }
}

/* strings: payload is the text itself, so a string pointer is still a normal char * */

char *zen_string_alloc(size_t len) {
  char *s = (char *)zen_alloc(len + 1, ZEN_TYPE_STRING);
  s[len] = '\0';
  return s;
}

char *zen_string_new_len(const char *src, size_t len) {
  char *s = zen_string_alloc(len);
  if (len > 0)
    memcpy(s, src, len);
  return s;
}

char *zen_string_new(const char *src) {
  if (src == NULL)
    src = "";
  return zen_string_new_len(src, strlen(src));
}

long zen_live_count(void) {
#ifdef ZEN_DEBUG
  return atomic_load(&zen_live_total);
#else
  return 0;
#endif
}
