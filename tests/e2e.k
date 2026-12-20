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
    print("E2E OK");
}
