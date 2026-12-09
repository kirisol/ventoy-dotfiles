[windows]
set shell := ["cmd", "/c"]

alias f := format

@default:
    just --list

[group("dev")]
@format *args:
    treefmt {{ args }} -- {{ justfile_dir() }}

tools-path := justfile_dir() + "/tools"

@iso *args:
    nu {{ tools-path }}/iso/main.nu {{ args }} --path {{ justfile_dir() }}/_ISO

windows-packages-path := tools-path + "/windows/packages"

[windows]
@windows-packages-install *args:
    nu {{ windows-packages-path }}/install.nu --scoop-lists-path {{ windows-packages-path }}/lists/scoop --winget-lists-path {{ windows-packages-path }}/lists/winget {{ args }}
