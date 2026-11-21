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
[`#define ZEN_LIST_STRING 4\n#define ZEN_LIST_MAP 6`, `#define ZEN_LIST_STRING 4`],
[`  if (list->deepestType == ZEN_LIST_STRING || list->deepestType == ZEN_LIST_MAP)
    zen_release(((void **)list->data)[index]);`,
 `  if (list->deepestType == ZEN_LIST_STRING)
    zen_release(((char **)list->data)[index]);`],
], "");

edit("mapRuntime.c", [
[`if (_zen_list_get_deepest_type(list) == 0)`, `if (ZEN_IS_STRUCT(deepestType))`],
[`_zen_list_append_json(&jb, list, _zen_list_get_depth(list), _zen_list_get_deepest_type(list));`,
 `_zen_list_append_json(&jb, list, depth, deepestType);`],
], "");
