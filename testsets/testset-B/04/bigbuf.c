/* bigbuf.c -- give every stdio stream opened with fopen a 4 MiB buffer. */
#define _GNU_SOURCE
#include <dlfcn.h>
#include <stdio.h>

typedef FILE *(*fopen_fn)(const char *, const char *);

FILE *fopen(const char *path, const char *mode)
{
    static fopen_fn real;
    if (!real) real = (fopen_fn)dlsym(RTLD_NEXT, "fopen");
    FILE *f = real(path, mode);
    if (f) setvbuf(f, NULL, _IOFBF, 4u << 20);
    return f;
}
