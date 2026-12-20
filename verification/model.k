import std;
import mem_aligned from "..";

fn law(index: i64, expected: bool, actual: bool, post: bool) {
    print(index, " ", if expected { 1 } else { 0 }, " ", if actual { 1 } else { 0 }, " ", if post { 1 } else { 0 });
}

fn main() {
    var idx: i64 = 0;
    let aligns = [0, 1, 3, 4, 6, 8];
    let sizes = [0, 4, 12, 24];
    for cur in 0..3 {
        let start_cur = cur * 5;
        for ai in 0..6 {
            let al = aligns[ai];
            for si in 0..4 {
                let sz = sizes[si];
                var p = mem_aligned::AlignedPage { cap: 32, cursor: start_cur, .. };
                let pow2 = al > 0 && (al & (al - 1)) == 0 && al <= 256;
                var exp = false;
                var want_off: i64 = 0;
                if sz > 0 && pow2 {
                    want_off = ((start_cur + al - 1) / al) * al;
                    if want_off + sz <= 32 { exp = true; }
                }
                let r = mem_aligned::alloc_aligned(p, sz, al);
                let post = if exp {
                    r.rc == 0 && r.offset == want_off && r.offset % al == 0 && r.padding == want_off - start_cur && p.cursor == want_off + sz
                } else {
                    r.rc > 0 && p.cursor == start_cur
                };
                law(idx, exp, r.ok, post);
                idx += 1;
            }
        }
    }
}
