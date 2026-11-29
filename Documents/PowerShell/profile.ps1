# CurrentUserAllHosts: shared setup. Also runs for -Command/-File unless -NoProfile.

# Linux/XDG compatible directories
$env:XDG_CONFIG_HOME = "$HOME/.config"
$env:XDG_DATA_HOME = "$HOME/.local/share"
$env:XDG_STATE_HOME = "$HOME/.local/state"
$env:XDG_CACHE_HOME = "$HOME/.cache"
$env:Path = "$HOME\.local\bin;$env:Path"

# Other envs
. "$env:XDG_CONFIG_HOME/pwsh/local.ps1"

# Development tools; Paths
$env:Path = "$HOME/.cargo/bin;$env:Path" # Rust

$env:Path = "$env:Path;$HOME/go/bin" # Go

# Ruby
if (Get-Command ruby -CommandType Application -ErrorAction SilentlyContinue) {
    $gemUserDir = & ruby -r rubygems -e 'puts Gem.user_dir' 2>$null
    if ($LASTEXITCODE -eq 0 -and $gemUserDir) {
        $env:Path = "$gemUserDir/bin;$env:Path"
    }
}

# JAVA_HOME: Windows already has JDK/installer settings

# Interactive tools; Configs
$env:RIO_CONFIG_HOME = Join-Path $env:XDG_CONFIG_HOME 'rio'

