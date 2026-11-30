#include <stdio.h>

#define RESOURCE "embed_resource.txt"
#define COUNT (1 + 1)

#if __has_embed(RESOURCE limit(COUNT)) != __STDC_EMBED_FOUND__
#error expected a populated resource
#endif
#if __has_embed(RESOURCE __limit__(0)) != __STDC_EMBED_EMPTY__
#error expected an empty resource
#endif
#if __has_embed("no-embed-resource.txt") != __STDC_EMBED_NOT_FOUND__
#error missing resource reported as available
#endif
#if __has_embed(RESOURCE vendor::unknown(1))
#error unsupported parameter reported as available
#endif

static const unsigned char data[] = {
#embed RESOURCE limit(COUNT) prefix(7,) suffix(,8) if_empty(9)
};
static const unsigned char empty[] = {
#embed RESOURCE limit(0) prefix(7,) suffix(,8) if_empty(9)
};

int main(void) {
    printf("%zu %d %d %d %d\n", sizeof(data), data[0], data[1], data[2], data[3]);
    printf("%zu %d\n", sizeof(empty), empty[0]);
    return sizeof(data) != 4 || sizeof(empty) != 1;
}
