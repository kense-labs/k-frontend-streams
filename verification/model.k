import std;
import frontend_streams from "..";

fn law(index: i64, expected: bool, actual: bool, post: bool) {
    print(index, " ", if expected { 1 } else { 0 }, " ", if actual { 1 } else { 0 }, " ", if post { 1 } else { 0 });
}

fn main() {
    var idx: i64 = 0;
    for can in 0..2 {
        for lk in 0..2 {
            for rem_i in 0..3 {
                for cs_i in 0..3 {
                    let rem = rem_i * 15;
                    let cs = cs_i * 10;
                    var rs = frontend_streams::ReadableStream { remaining: rem, cancelled: can == 1, locked: lk == 1 };
                    let exp = can == 0 && lk == 1 && cs > 0;
                    let r = frontend_streams::read_stream(rs, cs);
                    let take = if rem < cs { rem } else { cs };
                    let post = if exp {
                        r.rc == 0 && r.bytes_read == take && rs.remaining == rem - take && r.done == (rs.remaining == 0)
                    } else {
                        r.rc > 0 && rs.remaining == rem
                    };
                    law(idx, exp, r.ok, post);
                    idx += 1;
                }
            }
        }
    }
}
