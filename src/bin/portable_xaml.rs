#![windows_subsystem = "windows"]

use std::{
    fs,
    path::PathBuf,
    process::Command,
    time::{SystemTime, UNIX_EPOCH},
};

const APP: &[u8] = include_bytes!(env!("BH_PORTABLE_APP"));
const SUPERVISOR: &[u8] = include_bytes!(env!("BH_PORTABLE_SUPERVISOR"));
const HOST: &[u8] = include_bytes!(env!("BH_PORTABLE_HOST"));
const ADAPTER: &[u8] = include_bytes!(env!("BH_PORTABLE_ADAPTER"));

fn run() -> Result<(), String> {
    let temp = std::env::var_os("TEMP").ok_or("TEMP is unavailable")?;
    let nonce = SystemTime::now().duration_since(UNIX_EPOCH).unwrap_or_default().as_nanos();
    let root = PathBuf::from(temp).join(format!("BatteryHub-Central-{}-{nonce:x}", std::process::id()));
    let run = root.join("candidate/run");
    let host = root.join("candidate/host");
    fs::create_dir_all(&run).map_err(|e| e.to_string())?;
    fs::create_dir_all(&host).map_err(|e| e.to_string())?;
    for (path, bytes) in [
        (run.join("BatteryHub-Experimental.exe"), APP),
        (run.join("BatteryHub-Experimental-Supervisor.exe"), SUPERVISOR),
        (host.join("BatteryHubTaskbarHostTest.exe"), HOST),
        (host.join("BatteryHubExplorerXamlAdapter.dll"), ADAPTER),
    ] {
        if let Err(error) = fs::write(path, bytes) {
            let _ = fs::remove_dir_all(&root);
            return Err(error.to_string());
        }
    }
    let result = Command::new(run.join("BatteryHub-Experimental-Supervisor.exe"))
        .current_dir(&run)
        .status()
        .map_err(|e| e.to_string());
    let _ = fs::remove_dir_all(&root);
    let status = result?;
    if status.success() { Ok(()) } else { Err(format!("BatteryHub exited with {status}")) }
}

fn main() {
    let _ = run();
}
