namespace frontend_streams;

import std;
import .internal.frontend_streams_core;

struct ReadableStream {
    remaining: i64  = 64,
    cancelled: bool = false,
    locked:    bool = true,
}

struct ReadChunk {
    ok:         bool = false,
    rc:         i64  = 0,
    bytes_read: i64  = 0,
    done:       bool = false,
}

inline fn streams_diagnostic(rc: i64) -> const u8[:] {
    if rc == 0 { return "ok"; }
    if rc == 1 { return "stream_cancelled"; }
    if rc == 2 { return "stream_reader_not_locked"; }
    if rc == 3 { return "invalid_read_chunk_size"; }
    return "unknown_error";
}

inline fn read_stream(st: ReadableStream&, chunk_size: i64) -> ReadChunk {
    if st.cancelled {
        return ReadChunk { ok: false, rc: 1, .. };
    }
    if !st.locked {
        return ReadChunk { ok: false, rc: 2, .. };
    }
    if chunk_size <= 0 || st.remaining < 0 {
        return ReadChunk { ok: false, rc: 3, .. };
    }
    if st.remaining == 0 {
        return ReadChunk { ok: true, rc: 0, bytes_read: 0, done: true };
    }
    let take = frontend_streams_core::min_i64(st.remaining, chunk_size);
    st.remaining -= take;
    return ReadChunk { ok: true, rc: 0, bytes_read: take, done: st.remaining == 0 };
}
