namespace mem_aligned_core;

import std;

inline fn align_up(offset: i64, align: i64) -> i64 {
    return ((offset + align - 1) / align) * align;
}
