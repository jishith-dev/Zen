#ifndef ZEN_ARC_H
#define ZEN_ARC_H

#include <stddef.h>
#include <stdint.h>

/* heap object types (selects the destroy function) */
#define ZEN_TYPE_STRING 1
#define ZEN_TYPE_LIST   2

#define ZEN_TYPE_HTTP_SERVER   3
#define ZEN_TYPE_HTTP_REQUEST  4
#define ZEN_TYPE_HTTP_RESPONSE 5
#define ZEN_TYPE_JSON          6
#define ZEN_TYPE_MAP           7
#define ZEN_TYPE_TCP           8
#define ZEN_TYPE_TCP_SERVER    9

/* 3..63 are for built-in structs (Map, Json, ...) */

typedef void (*ZenDestroyFn)(void *object);

void *zen_alloc(size_t size, uint32_t type); /* new object, count = 1 */
void  zen_retain(void *object);              /* count++ (NULL is ignored) */
void  zen_release(void *object);             /* count--; destroy at 0 (NULL is ignored) */

/* each heap type registers one destroy function that releases everything it owns */
void  zen_register_destroy(uint32_t type, ZenDestroyFn fn);

/* strings: the single source of truth, replaces strdup and raw malloc */
char *zen_string_alloc(size_t len);                      /* len chars + NUL, NUL set, caller fills text */
char *zen_string_new(const char *s);                     /* copy of s (NULL becomes "") */
char *zen_string_new_len(const char *s, size_t len);     /* copy of first len bytes */

/* debug builds only (-DZEN_DEBUG): number of live heap objects, 0 otherwise */
long  zen_live_count(void);

#endif
