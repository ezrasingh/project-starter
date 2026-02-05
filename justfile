set dotenv-load

mdbook := require("mdbook")

# default recipe to display help information
default:
    @just --list

# docker-based development
[group('docker')]
mod docker 'contrib/docker'

# start mdbook server
docs:
    mdbook serve contrib/docs

# setup local config files
setup:
    #!/usr/bin/env bash
    setup_direnv() {
        if [[ ! -e .envrc ]]; then
            echo "⚙️ Creating .envrc (direnv)..."
            cat <<EOF > .envrc
    dotenv
    use nix
    EOF
            echo "✅ .envrc created"
        else
            echo "⚙️ Skipping .envrc creation (already exist)..."
        fi
    };

    create_dotenv() {
        echo "⚙️ Creating .env..."
        cat <<EOF > .env
    EOF
        echo "✅ Created .env"
    };

    setup_direnv
    create_dotenv


