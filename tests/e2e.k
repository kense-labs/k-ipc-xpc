import std;
import ipc_xpc from "..";

fn main() {
    var c = ipc_xpc::XpcConn { .. };
    let r = ipc_xpc::send_request(c, 4);
    assert(r.ok && r.reply_seq == 1);

    c.peer_alive = false;
    let dead = ipc_xpc::send_request(c, 4);
    assert(!dead.ok && dead.rc == 1 && c.invalidated);
    assert(ipc_xpc::xpc_diagnostic(dead.rc) == "XPC connection invalidated or peer terminated");
    assert(ipc_xpc::xpc_diagnostic(99) == "XPC dictionary key count out of bounds");
    var c2 = ipc_xpc::XpcConn { .. };
    let e2 = ipc_xpc::send_request(c2, -1);
    assert(!e2.ok && e2.rc == 2);
    print("E2E OK");
}
