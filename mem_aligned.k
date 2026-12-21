namespace mem_aligned;

import std;
import .internal.mem_aligned_core;

struct AlignedPage {
    cap:           i64 = 64,
    cursor:        i64 = 0,
    padding_total: i64 = 0,
    allocs:        i64 = 0,
}

struct AlignedBlock {
    ok:      bool = false,
    rc:      i64  = 0,
    offset:  i64  = 0,
    size:    i64  = 0,
    padding: i64  = 0,
}

inline fn aligned_diagnostic(rc: i64) -> const u8[:] {
    if rc == 0 { return "ok"; }
    if rc == 1 { return "invalid size or non-power-of-two alignment"; }
    return "aligned page exhausted";
}

inline fn alloc_aligned(p: AlignedPage&, size: i64, align: i64) -> AlignedBlock {
    if p.cap <= 0 || p.cursor < 0 || p.cursor > p.cap || size <= 0 {
        return AlignedBlock { ok: false, rc: 1, .. };
    }
    if align <= 0 || (align & (align - 1)) != 0 || align > 256 {
        return AlignedBlock { ok: false, rc: 1, .. };
    }
    let start = mem_aligned_core::align_up(p.cursor, align);
    if start > p.cap || size > p.cap - start {
        return AlignedBlock { ok: false, rc: 2, .. };
    }
    let pad_bytes = start - p.cursor;
    p.cursor = start + size;
    p.padding_total += pad_bytes;
    p.allocs += 1;
    return AlignedBlock { ok: true, rc: 0, offset: start, size: size, padding: pad_bytes };
}
