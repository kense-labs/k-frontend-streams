import std;
import frontend_streams from "..";

fn main() {
    var rs = frontend_streams::ReadableStream { remaining: 30, cancelled: false, locked: true };
    let c1 = frontend_streams::read_stream(rs, 20);
    let c2 = frontend_streams::read_stream(rs, 20);
    assert(c1.ok && c1.bytes_read == 20 && !c1.done && c2.ok && c2.bytes_read == 10 && c2.done);

    rs.cancelled = true;
    let e = frontend_streams::read_stream(rs, 10);
    assert(!e.ok && e.rc == 1);
    assert(frontend_streams::streams_diagnostic(e.rc) == "stream_cancelled");
    print("E2E OK");
}
