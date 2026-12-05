# Nushell Environment Config File
#
# version = "0.96.1"

def create_left_prompt [] {
    let dir = match (do { $env.PWD | path relative-to $nu.home-path }) {
        null => $env.PWD
        '' => '~'
        $relative_pwd => ([~ $relative_pwd] | path join)
    }

    let path_color = (if (is-admin) { ansi red_bold } else { ansi green_bold })
    let separator_color = (if (is-admin) { ansi light_red_bold } else { ansi light_green_bold })
    let path_segment = $"($path_color)($dir)"

    $path_segment | str replace --all (char path_sep) $"($separator_color)(char path_sep)($path_color)"
}

def create_right_prompt [] {
    # create a right prompt in magenta with green separators and am/pm underlined
    let time_segment = ([
        (ansi reset)
        (ansi magenta)
        (date now | format date '%x %X') # try to respect user's locale
    ] | str join | str replace --regex --all "([/:])" $"(ansi green)${1}(ansi magenta)" |
        str replace --regex --all "([AP]M)" $"(ansi magenta_underline)${1}")

    let last_exit_code = if ($env.LAST_EXIT_CODE != 0) {([
        (ansi rb)
        ($env.LAST_EXIT_CODE)
    ] | str join)
    } else { "" }

    ([$last_exit_code, (char space), $time_segment] | str join)
}

# Use nushell functions to define your right and left prompt
$env.PROMPT_COMMAND = {|| create_left_prompt }
# FIXME: This default is not implemented in rust code as of 2023-09-08.
$env.PROMPT_COMMAND_RIGHT = {|| create_right_prompt }

# The prompt indicators are environmental variables that represent
# the state of the prompt
$env.PROMPT_INDICATOR = {|| "> " }
$env.PROMPT_INDICATOR_VI_INSERT = {|| ": " }
$env.PROMPT_INDICATOR_VI_NORMAL = {|| "> " }
$env.PROMPT_MULTILINE_INDICATOR = {|| "::: " }

# If you want previously entered commands to have a different prompt from the usual one,
# you can uncomment one or more of the following lines.
# This can be useful if you have a 2-line prompt and it's taking up a lot of space
# because every command entered takes up 2 lines instead of 1. You can then uncomment
# the line below so that previously entered commands show with a single `🚀`.
# $env.TRANSIENT_PROMPT_COMMAND = {|| "🚀 " }
# $env.TRANSIENT_PROMPT_INDICATOR = {|| "" }
# $env.TRANSIENT_PROMPT_INDICATOR_VI_INSERT = {|| "" }
# $env.TRANSIENT_PROMPT_INDICATOR_VI_NORMAL = {|| "" }
# $env.TRANSIENT_PROMPT_MULTILINE_INDICATOR = {|| "" }
# $env.TRANSIENT_PROMPT_COMMAND_RIGHT = {|| "" }

# Specifies how environment variables are:
# - converted from a string to a value on Nushell startup (from_string)
# - converted from a value back to a string when running external commands (to_string)
# Note: The conversions happen *after* config.nu is loaded
$env.ENV_CONVERSIONS = {
    "PATH": {
        from_string: { |s| $s | split row (char esep) | path expand --no-symlink }
        to_string: { |v| $v | path expand --no-symlink | str join (char esep) }
    }
    "Path": {
        from_string: { |s| $s | split row (char esep) | path expand --no-symlink }
        to_string: { |v| $v | path expand --no-symlink | str join (char esep) }
    }
}

# Directories to search for scripts when calling source or use
# The default for this is $nu.default-config-dir/scripts
$env.NU_LIB_DIRS = [
    ($nu.default-config-dir | path join 'scripts') # add <nushell-config-dir>/scripts
    ($nu.data-dir | path join 'completions') # default home for nushell completions
]

# Directories to search for plugin binaries when calling register
# The default for this is $nu.default-config-dir/plugins
$env.NU_PLUGIN_DIRS = [
    ($nu.default-config-dir | path join 'plugins') # add <nushell-config-dir>/plugins
]
$env.CARGO_HOME = ($env.HOME | path join ".local" "share" "cargo")
$env.RUSTUP_HOME = ($env.HOME | path join ".local" "share" "rustup")
$env.CLAUDE_CONFIG_DIR = ($env.HOME | path join ".config" "claude")
$env.DENO_DIR = ($env.HOME | path join ".cache" "deno")
$env.DENO_INSTALL_ROOT = ($env.HOME | path join ".local" "share" "deno")
$env.GNUPGHOME = ($env.HOME | path join ".local" "share" "gnupg")
$env.GRADLE_USER_HOME = ($env.HOME | path join ".local" "share" "gradle")
$env.MAVEN_OPTS = $"-Dmaven.repo.local=($env.HOME)/.local/share/maven/repository"
$env.MAVEN_ARGS = $"--settings ($env.HOME)/.config/maven/settings.xml"
$env.NPM_CONFIG_USERCONFIG = ($env.HOME | path join ".config" "npm" "npmrc")
$env.GTK2_RC_FILES = ($env.HOME | path join ".config" "gtk-2.0" "gtkrc")
$env.__GL_SHADER_DISK_CACHE_PATH = ($env.HOME | path join ".cache" "nv")
$env.TUF_ROOT = ($env.HOME | path join ".local" "share" "sigstore" "root")
$env.PYTHON_HISTORY = ($env.HOME | path join ".local" "state" "python" "history")
$env.SQLITE_HISTORY = ($env.HOME | path join ".local" "state" "sqlite_history")
$env.HISTFILE = ($env.HOME | path join ".local" "state" "bash" "history")

use std "path add"
path add ($env.CARGO_HOME | path join "bin")
path add ($env.HOME | path join ".local" "bin")
path add "/home/linuxbrew/.linuxbrew/bin"
path add "/home/linuxbrew/.linuxbrew/opt/rustup/bin"
path add ($env.HOME | path join ".local" "share" "go" "bin")
path add ($env.HOME | path join ".cache" ".bun" "bin")
path add ($env.HOME | path join ".local" "share" "deno" "bin")
$env.PATH = ($env.PATH | uniq)

# Command aliases and functions
alias nv = flatpak run io.neovim.nvim
alias codex = with-bws-secrets codex
alias pi = with-bws-secrets pi
def --wrapped wtf [
	...args # Arguments to pass to wtfutil.
] {
	if (which bws | is-empty) {
		print --stderr "wtf: bws was not found in PATH"
		return
	}

	let access_token = ($env | get --optional BWS_AUTH_TOKEN)
	if ($access_token == null) or ($access_token == "") {
		print --stderr "wtf: BWS_AUTH_TOKEN must be set for --access-token"
		return
	}

	let secret = try {
		^bws --access-token $access_token secret get "07d8bc22-32b5-4936-a734-b452003bbcf4" --output json | from json
	} catch { |err|
		print --stderr $"wtf: failed to fetch OWM secret: ($err.msg)"
		null
	}

	if $secret == null {
		return
	}

	let owm_token = ($secret | get --optional value)
	if $owm_token == null {
		print --stderr $"wtf: secret has no value"
		return
	}

	let wtf_args = ($args | each { |arg| $arg | into string })
	$env.WTF_GITHUB_TOKEN = $"(gh auth token)"
	$env.WTF_OWM_API_KEY = $owm_token
	^wtfutil ...$wtf_args
}

$env.GPG_TTY = (tty)
def --env y [...args] {
	let tmp = (mktemp -t "yazi-cwd.XXXXXX")
	yazi ...$args --cwd-file $tmp
	let cwd = (open $tmp)
	if $cwd != "" and $cwd != $env.PWD {
		cd $cwd
	}
	rm -fp $tmp
}

def --wrapped duf [...rest] {
  (^duf --only local
    --only-mp '/boot,/var/home,/var/mnt/data'
    --output mountpoint,size,used,avail,usage,type
    ...$rest)
}

def "from env" []: string -> record {
  lines 
    | split column '#' 
    | get column0
    | where {($in | str length) > 0} 
    | parse "{key}={value}"
    | update value {str trim -c '"'}
    | transpose -r -d
}

$env.CODEX_HOME = ($env.HOME | path join ".config" "codex")
$env.JABBA_HOME = ($env.HOME | path join ".local" "share" "jabba")
# SSH sessions may not have XDG_RUNTIME_DIR, and a forwarded agent must be kept.
let runtime_dir = ($env.XDG_RUNTIME_DIR? | default $"/run/user/(id -u | str trim)")
if ($env.SSH_CONNECTION? | is-empty) or ($env.SSH_AUTH_SOCK? | is-empty) {
    $env.SSH_AUTH_SOCK = ($runtime_dir | path join "gcr" "ssh")
}
$env.GOPATH = ($env.HOME | path join ".local" "share" "go")
$env.PI_CODING_AGENT_DIR = ($env.XDG_CONFIG_HOME? | default ($env.HOME | path join ".config") | path join "pi")

# To load from a custom file you can use:
# source ($nu.default-config-dir | path join 'custom.nu')
/usr/libexec/ublue-motd
