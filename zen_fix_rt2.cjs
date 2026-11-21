const fs = require("fs");
const path = require("path");
process.chdir(path.join(__dirname, "src/codegen/runtime"));

function edit(file, pairs, append) {
  let s = fs.readFileSync(file, "utf8");
  for (const [a, b] of pairs) {
    const n = s.split(a).length - 1;
    if (n !== 1) { console.error(file + ": " + n + " matches for:\n" + a); process.exit(1); }
    s = s.replace(a, () => b);
  }
  fs.writeFileSync(file, s + append);
  console.log("ok " + file);
}

/* ---------- mapRuntime.c ---------- */
const mf = "mapRuntime.c";
let m = fs.readFileSync(mf, "utf8");

const reD = /static void _zen_map_destroy\(void \*o\) \{[\s\S]*?\n\}\n/;
if (!reD.test(m)) { console.error("map_destroy not found"); process.exit(1); }
m = m.replace(reD, () => `static void _zen_map_destroy(void *o) {
  ZenMap *map = o;
  for (int i = 0; i < map->count; i++) {
    free(map->entries[i].key);
    _zen_map_free_value(map->entries[i].type, map->entries[i].value);
  }
  free(map->entries);
}
`);

const a = m.indexOf("static char *_zen_map_value_to_string(");
const b = m.indexOf("\nZenList *zen_map_keys");
if (a < 0 || b < 0) { console.error("value_to_string not found"); process.exit(1); }
m = m.slice(0, a) + m.slice(a, b).replace(/strdup\(/g, "zen_string_new(") + m.slice(b);
fs.writeFileSync(mf, m);

edit(mf, [
[`#include <stdint.h>`, `#include "zenArc.h"\n#include <stdint.h>`],
[`void _zen_list_free(ZenList *list);\nvoid _zen_map_free_internal(ZenMap *map);\n`, ``],
[`  case ZEN_INT:
  case ZEN_BOOL:
  case ZEN_DOUBLE:
  case ZEN_STRING:
  case ZEN_LONG:
  case ZEN_BYTE:
    free(value);
    break;

  case ZEN_LIST:
    _zen_list_free((ZenList *)value);
    break;

  case ZEN_MAP:
    _zen_map_free_internal((ZenMap *)value);
    break;
`,
`  case ZEN_INT:
  case ZEN_BOOL:
  case ZEN_DOUBLE:
  case ZEN_LONG:
  case ZEN_BYTE:
    free(value);
    break;

  case ZEN_STRING:
  case ZEN_LIST:
  case ZEN_MAP:
    zen_release(value);
    break;
`],
[`  char *dupValue = strdup(value);
  if (!dupValue)
    zen_error("MemoryError", "Failed to allocate memory for String value");

  _zen_map_set(map, key, dupValue, ZEN_STRING, 0, 0);`,
 `  _zen_map_set(map, key, zen_string_new(value), ZEN_STRING, 0, 0);`],
[`  return (char *)e->value;`, `  zen_retain(e->value);\n  return (char *)e->value;`],
[`  _zen_map_set(map, key, value, ZEN_LIST, depth, deepestType);`,
 `  zen_retain(value);\n  _zen_map_set(map, key, value, ZEN_LIST, depth, deepestType);`],
[`  return (ZenList *)e->value;`, `  zen_retain(e->value);\n  return (ZenList *)e->value;`],
[`  _zen_map_set(map, key, value, ZEN_MAP, 0, 0);`,
 `  zen_retain(value);\n  _zen_map_set(map, key, value, ZEN_MAP, 0, 0);`],
[`  _zen_map_check_alive(child);\n  return child;`,
 `  _zen_map_check_alive(child);\n  zen_retain(child);\n  return child;`],
[`    char *key = strdup(map->entries[i].key);
    if (!key)
      zen_error("MemoryError", "Failed to allocate memory for Map key");`,
 `    char *key = zen_string_new(map->entries[i].key);`],
[`    char *key = strdup(e->key);
    if (!key)
      zen_error("MemoryError", "Failed to allocate memory for Map key");`,
 `    char *key = zen_string_new(e->key);`],
[`  char *out = malloc(strlen(leaf) + (size_t)depth * 6 + 1);
  if (!out)
    zen_error("MemoryError", "Failed to allocate memory for Map type");`,
 `  char *out = zen_string_alloc(strlen(leaf) + (size_t)depth * 6);`],
], `

__attribute__((constructor)) static void _zen_map_register(void) {
  zen_register_destroy(ZEN_TYPE_MAP, _zen_map_destroy);
}
`);

/* ---------- tcp.c ---------- */
edit("tcp.c", [
[`#include <stdbool.h>`, `#include <stdbool.h>\n#include "zenArc.h"`],
[`  ZenTcp *tcp = malloc(sizeof(ZenTcp));
  if (!tcp) {
    zen_close_socket(connected);
    return NULL;
  }`,
 `  ZenTcp *tcp = zen_alloc(sizeof(ZenTcp), ZEN_TYPE_TCP);`],
[`  ZenTcp *tcp = malloc(sizeof(ZenTcp));
  if (!tcp) {
    zen_close_socket(client);
    return NULL;
  }`,
 `  ZenTcp *tcp = zen_alloc(sizeof(ZenTcp), ZEN_TYPE_TCP);`],
[`  ZenTcpServer *server = malloc(sizeof(ZenTcpServer));
  if (!server) {
    zen_close_socket(s);
    return NULL;
  }`,
 `  ZenTcpServer *server = zen_alloc(sizeof(ZenTcpServer), ZEN_TYPE_TCP_SERVER);`],
[`  }\n\n  free(tcp);\n}`, `  }\n}`],
[`  }\n\n  free(server);\n}`, `  }\n}`],
], `

static void _tcp_destroy(void *o) { _zen_tcp_close((ZenTcp *)o); }
static void _tcp_server_destroy(void *o) { _zen_tcp_server_close((ZenTcpServer *)o); }

__attribute__((constructor)) static void _zen_tcp_register(void) {
  zen_register_destroy(ZEN_TYPE_TCP, _tcp_destroy);
  zen_register_destroy(ZEN_TYPE_TCP_SERVER, _tcp_server_destroy);
}
`);
