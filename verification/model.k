import std;
import ipc_xpc from "..";

fn law(index: i64, expected: bool, actual: bool, post: bool) {
    print(index, " ", if expected { 1 } else { 0 }, " ", if actual { 1 } else { 0 }, " ", if post { 1 } else { 0 });
}

fn main() {
    var idx: i64 = 0;
    let ks = [0, 1, 8, 16, 17];
    for inv in 0..2 {
        for peer in 0..2 {
            for ki in 0..5 {
                let dk = ks[ki];
                var c = ipc_xpc::XpcConn { invalidated: inv == 1, peer_alive: peer == 1, seq: 0 };
                let exp = inv == 0 && peer == 1 && dk >= 1 && dk <= 16;
                let r = ipc_xpc::send_request(c, dk);
                let post = if exp { r.rc == 0 && r.reply_seq == 1 && c.seq == 1 } else { r.rc > 0 && c.seq == 0 };
                law(idx, exp, r.ok, post);
                idx += 1;
            }
        }
    }
}
