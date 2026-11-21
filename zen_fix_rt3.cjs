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

edit("listRuntime.c", [
[`#define ZEN_LIST_STRING 4`, `#define ZEN_LIST_STRING 4\n#define ZEN_LIST_MAP 6`],
[`  if (list->deepestType == ZEN_LIST_STRING)
    zen_release(((char **)list->data)[index]);`,
 `  if (list->deepestType == ZEN_LIST_STRING || list->deepestType == ZEN_LIST_MAP)
    zen_release(((void **)list->data)[index]);`],
[`  char *out = malloc(outLen + 1);`, `  char *out = zen_string_alloc(outLen);`],
[`        char *mapJson = zen_map_json(mapHandle);
        jbuf_append(jb, mapJson);
        break;`,
 `        char *mapJson = zen_map_json(mapHandle);
        jbuf_append(jb, mapJson);
        zen_release(mapJson);
        break;`],
], `

char *jbuf_finish(JsonBuf *jb) {
  char *r = zen_string_new_len(jb->buf, jb->len);
  free(jb->buf);
  jb->buf = NULL;
  return r;
}
`);

edit("mapRuntime.c", [
[`void jbuf_init(JsonBuf *jb);`, `void jbuf_init(JsonBuf *jb);\nchar *jbuf_finish(JsonBuf *jb);`],
[`  jbuf_append_char(&jb, '}');\n\n  return jb.buf;`, `  jbuf_append_char(&jb, '}');\n\n  return jbuf_finish(&jb);`],
[`_zen_list_get_deepest_type(list));\n\n    return jb.buf;`,
 `_zen_list_get_deepest_type(list));\n\n    return jbuf_finish(&jb);`],
], "");
