namespace ipc_xpc;

import std;
import .internal.ipc_xpc_core;

struct XpcConn {
    invalidated: bool = false,
    peer_alive:  bool = true,
    seq:         i64  = 0,
}

struct XpcReply {
    ok:        bool = false,
    rc:        i64  = 0,
    reply_seq: i64  = 0,
}

inline fn xpc_diagnostic(rc: i64) -> const u8[:] {
    if rc == 0 { return "ok"; }
    if rc == 1 { return "XPC connection invalidated or peer terminated"; }
    return "XPC dictionary key count out of bounds";
}

inline fn send_request(c: XpcConn&, dict_keys: i64) -> XpcReply {
    if c.invalidated || !c.peer_alive {
        c.invalidated = true;
        return XpcReply { ok: false, rc: 1, reply_seq: 0 };
    }
    if !ipc_xpc_core::keys_within(dict_keys) {
        return XpcReply { ok: false, rc: 2, reply_seq: 0 };
    }
    c.seq += 1;
    return XpcReply { ok: true, rc: 0, reply_seq: c.seq };
}
