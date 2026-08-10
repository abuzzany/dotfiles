use std::process::Command;
use std::path::Path;
use colored::*;

fn main() -> std::io::Result<()> {
    let dotfiles_art = r#"
    _____     _______ ______ _____ _      ______  _____ 
   |  __ \   |__   __|  ____|_   _| |    |  ____|/ ____|
   | |  | | ___ | |  | |__    | | | |    | |__  | (___  
   | |  | |/ _ \| |  |  __|   | | | |    |  __|  \___ \ 
   | |__| | (_) | |  | |     _| |_| |____| |____ ____) |
   |_____/ \___/|_|  |_|    |_____|______|______|_____/ 
       "#;
 
   println!("{}", dotfiles_art.bright_cyan());
   println!("{}", "Welcome to Angel's Buzany dotfiles manager!".bright_green());
   
   let scripts_dir = "./src/scripts";
   let osx_scripts = vec![
       "osx/install_homebrew.sh", 
       "osx/install_brew_packages.sh",
       "osx/install_oh_my_zsh.sh",
       "osx/copy_config_files.sh",
       "osx/terminal_config.sh"
   ];
   let linux_scripts = vec![
       "linux/arch/install_yay.sh",
       "linux/arch/install_yay_packages.sh",
       "linux/arch/install_pacman_packages.sh",
       "linux/arch/config/configure_zsh.sh",
       "linux/arch/config/configure_fzf.sh",
       "linux/arch/config/configure_docker.sh",
       "linux/arch/config/configure_nvim.sh",
   ];
   let os = Command::new("sh").arg("./src/scripts/detect_os.sh").output()?;
   let os_str = String::from_utf8_lossy(&os.stdout);

   println!("{} detected", os_str);
   if os_str.contains("MacOS") {
       for script in osx_scripts {
           execute_script(scripts_dir, script)?;
       }
   } else if os_str.contains("Linux") {
       for script in linux_scripts {
           execute_script(scripts_dir, script)?;
       }
   }

   Ok(())
}

fn execute_script(scripts_dir: &str, script_name: &str) -> std::io::Result<()>  {
    let script_path = Path::new(scripts_dir).join(script_name);
    
    if script_path.exists() {
        println!("{}", format!("Executing {}...", script_name).blue());
    
        // Make sure the script is executable
        Command::new("chmod")
            .arg("+x")
            .arg(&script_path)
            .status()?;

        // Execute the script
        let output = Command::new("sh")
            .arg("-c")
            .arg(&script_path)
            .output()?;

        if output.status.success() {
            println!("{}", format!("{} executed successfully.", script_name).green());
            println!("{}", String::from_utf8_lossy(&output.stdout));
        } else {
            eprintln!("{}", format!("Error executing {}:", script_name).red());
            eprintln!("{}", String::from_utf8_lossy(&output.stderr));
        }
    } else {
        println!("{}", format!("Script {} not found.", script_name).yellow());
    }

    Ok(())
}

