import std;
import mem_aligned from "..";

fn main() {
    var p = mem_aligned::AlignedPage { cap: 64, .. };
    let b1 = mem_aligned::alloc_aligned(p, 5, 1);
    assert(b1.ok && b1.offset == 0 && b1.padding == 0);
    let b2 = mem_aligned::alloc_aligned(p, 16, 8);
    assert(b2.ok && b2.offset == 8 && b2.padding == 3 && p.cursor == 24);

    let bad = mem_aligned::alloc_aligned(p, 8, 6);
    assert(!bad.ok && bad.rc == 1);
    assert(mem_aligned::aligned_diagnostic(bad.rc) == "invalid size or non-power-of-two alignment");

    var p2 = mem_aligned::AlignedPage { cap: 16, .. };
    let oom = mem_aligned::alloc_aligned(p2, 20, 4);
    assert(!oom.ok && oom.rc == 2);
    assert(mem_aligned::aligned_diagnostic(99) == "aligned page exhausted");
    let e1 = mem_aligned::alloc_aligned(p, 0, 4);
    assert(!e1.ok && e1.rc == 1);
    print("E2E OK");
}
