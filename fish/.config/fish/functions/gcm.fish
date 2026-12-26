function gcm --wraps='git commit -m' --description 'alias gcm=git commit -m'
    if test (count $argv) -eq 0
        echo 'Usage: gcm <commit message>' >&2
        return 2
    end

    git commit -m (string join ' ' -- $argv)
end
