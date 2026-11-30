#![cfg_attr(not(debug_assertions), windows_subsystem = "windows")]

fn main() {
    chrome_remote_desktop_windows_lib::run()
}
