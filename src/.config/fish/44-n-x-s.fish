function n --description 'alias to nohup'
    if test (count $argv) -eq 0
        echo 'n: missing command' >&2
        return 1
    end
    command nohup $argv &
    disown
end

function x --description 'alias to exec'
    if test (count $argv) -eq 0
        echo 'x: missing command' >&2
        return 1
    end
    exec $argv
end

function s --description 'alias to ssh'
    if test (count $argv) -eq 0
        echo 'ssh: missing command' >&2
        return 1
    end
    ssh $argv
end
