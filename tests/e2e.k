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
    assert(frontend_streams::streams_diagnostic(0) == "ok");
    assert(frontend_streams::streams_diagnostic(1) == "stream_cancelled");
    assert(frontend_streams::streams_diagnostic(2) == "stream_reader_not_locked");
    assert(frontend_streams::streams_diagnostic(3) == "invalid_read_chunk_size");
    assert(frontend_streams::streams_diagnostic(99) == "unknown_error");
    var cov_s_1 = frontend_streams::ReadableStream { remaining: 30, cancelled: false, locked: false };
    let cov_r_1 = frontend_streams::read_stream(cov_s_1, 20);
    assert(!cov_r_1.ok && cov_r_1.rc == 2);
    var cov_sp_2 = frontend_streams::ReadableStream { remaining: 30, cancelled: false, locked: true };
    let cov_r_2 = frontend_streams::read_stream(cov_sp_2, 0);
    assert(!cov_r_2.ok && cov_r_2.rc == 3);
    var cov_empty = frontend_streams::ReadableStream { remaining: 0, cancelled: false, locked: true };
    let cov_eof = frontend_streams::read_stream(cov_empty, 10);
    assert(cov_eof.ok && cov_eof.bytes_read == 0 && cov_eof.done);
    print("E2E OK");
}
