debug := '''
if [ -n "$DEBUG" ]; then
  set -x
fi
'''

[private]
default:
    @just --list

[doc("Sync the development environment.")]
[group("Dev")]
sync:
    #!/usr/bin/env bash
    {{ debug }}
    cd {{ justfile_directory() }}
    uv sync --all-extras --all-groups

[doc("Lint the project with `ansible-lint`.")]
[group("Dev")]
lint:
    #!/usr/bin/env bash
    {{ debug }}
    source .venv/bin/activate
    ansible-lint

[doc("Update the Ansible collections.")]
[group("Utils")]
coll-up:
    #!/usr/bin/env bash
    {{ debug }}
    cd {{ justfile_directory() }}
    source .venv/bin/activate
    ansible-galaxy collection install --upgrade --requirements-file requirements.yml

[doc("Update the Python dependencies.")]
[group("Utils")]
deps-up:
    #!/usr/bin/env bash
    {{ debug }}
    cd {{ justfile_directory() }}
    source .venv/bin/activate
    uv sync --all-extras --all-groups --upgrade --resolution=highest --reinstall --refresh
