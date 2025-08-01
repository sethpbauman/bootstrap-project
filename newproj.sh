#!/bin/bash
# newproj.sh - Bootstrap a new project with Git
# Usage:
#   newproj.sh <type> <project-name>
# Types:
#   python - Python project w/ venv
#   bash - Bash project


set -e # Exits if any command fails

# --- Checks to confirm it's been passed a project type and name ---
if [ $# -ne 2 ]; then
    printf "Usage: %s <python|bash> <project-name>\n" "$0"
    exit 1
fi

TYPE="$1"
NAME="$2"

# --- Creates the project directory, if it doesn't exist ---
mkdir -p "$NAME"
cd "$NAME"
git init

# --- Helper to fetch .gitignore templates ---
fetch_gitignore () {
    local template="$1"
    curl -fsSL "https://raw.githubusercontent.com/github/gitignore/main/${template}.gitignore"
}


# --- Sets up the project based on type ---
case "$TYPE" in
    python)

        # Pulls the python .gitignore template and appends VSCode rules
        {
            fetch_gitignore "Python"
            printf "\n# --- VisualStudioCode.gitignore ---"
            fetch_gitignore "Global/VisualStudioCode"
        } > .gitignore
        
        # Creates the starter Python file
        cat <<'PY' > main.py
#!/usr/bin/env python3

def main():
    print("Hello, World!")

if __name__ == "__main__":
    main()
PY
        printf "Python script created"

        # Creates and activates the virtual Python environment
        python -m venv .venv
        printf "Python venv created"
        source .venv/bin/activate
        ;;

    bash)
        # Downloads the VSCode .gitignore template
        fetch_gitignore "Global/VisualStudioCode" > .gitignore

        cat <<'SH' > main.sh
#!/bin/bash
echo "Hello, World!"
SH

        chmod +x main.sh
        printf "Bash script created"
        ;;

    *)
        printf " Unknown project type: %s (use python or bash)\n" "$TYPE"
        exit 1
esac

# --- Initial commit ---
git add .
git commit -m "Initial commit: $TYPE project bootstrap"

printf "Project %s created successfully!\n" "$NAME"