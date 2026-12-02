build:
    bash build.sh

serve:
    python3 -m http.server 8000 --bind 127.0.0.1 --directory dist

watch:
    git ls-files --cached --others -- ':!dist/' ':!.github/' ':!.gitignore' | entr -n bash copy.sh
