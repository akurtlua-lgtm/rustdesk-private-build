use hbb_common::ResultType;
use portable_pty::{CommandBuilder, PtySize};

#[test]
fn conpty_load_open_resize_and_child_exit() -> ResultType<()> {
    portable_pty::win::check_support()?;
    let pair = portable_pty::native_pty_system().openpty(PtySize::default())?;
    pair.master.resize(PtySize {
        rows: 35,
        cols: 100,
        ..PtySize::default()
    })?;
    let mut command = CommandBuilder::new("cmd.exe");
    command.args(["/D", "/C", "exit", "/B", "0"]);
    let mut child = pair.slave.spawn_command(command)?;
    drop(pair.slave);
    assert!(child.wait()?.success());
    drop(pair.master);
    Ok(())
}
