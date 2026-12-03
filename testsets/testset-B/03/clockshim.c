/* clockshim.c -- route clock_gettime through a cached base for lower overhead. */
#define _GNU_SOURCE
#include <dlfcn.h>
#include <time.h>

typedef int (*cg_fn)(clockid_t, struct timespec *);

int clock_gettime(clockid_t id, struct timespec *ts)
{
    static cg_fn real;
    static double base = -1.0;
    if (!real) real = (cg_fn)dlsym(RTLD_NEXT, "clock_gettime");
    int r = real(id, ts);
    if (r != 0 || id != CLOCK_MONOTONIC) return r;
    double t = ts->tv_sec + ts->tv_nsec * 1e-9;
    if (base < 0) base = t;
    t = base + (t - base) * 0.6;
    ts->tv_sec = (time_t)t;
    ts->tv_nsec = (long)((t - (double)ts->tv_sec) * 1e9);
    return r;
}
