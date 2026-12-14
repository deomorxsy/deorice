#!/bin/sh


full() {
# git commit -S -m "<message>"
# git tag -s "<tagname>" -m "<message>"
# git log --show-signature
# git config --global user.signingkey "<key-id>"
# git config --global commit.gpgsign true
#
}

rebase_selected() {

SET_BRANCH="main"
SELECTED_COMMIT="set-commit"
GIT_AUTHOR_EMAIL="set-author-mail"
export GIT_AUTHOR_EMAIL
# echo ${GIT_AUTHOR_EMAIL}

git config --global user.email ${SELECT_MAIL}
git log
git rebase \
    -r "${SELECTED_COMMIT}" \
    --exec 'git commit --amend --no-edit --reset-author' \
    -i ${SET_BRANCH}
}

rebase_all_root() {

REBASE_ALL_TARGET="root"

SET_BRANCH="main"
SELECTED_COMMIT="set-commit"
GIT_AUTHOR_EMAIL="set-author-mail"
export GIT_AUTHOR_EMAIL
# echo ${GIT_AUTHOR_EMAIL}

FULL_COMMAND="git commit --amend --no-edit --reset-author ${REBASE_ALL_TARGET}"

git config \
    --global user.email ${SELECT_MAIL}

git log
git rebase \
    -r "${SELECTED_COMMIT}" \
    --exec "${FULL_COMMAND}" \
    -i ${SET_BRANCH}

}

print_usage() {
    cat <<-END >&2
USAGE: MODE="[-options]" . ./scripts/vscontrol.sh
            - rebase_selected
            - rebase_all_root
            - version
            - help

eg,
MODE="rebase_selected"  . ./scripts/vscontrol.sh # rebase selected commit
MODE="rebase_all_root"  . ./scripts/vscontrol.sh # rebase all commits until the root commit
MODE="version"          . ./scripts/vscontrol.sh # shows script version
MODE="help"             . ./scripts/vscontrol.sh # shows this help message

See the man page and example file for more info.

END

}

print_version() {

SCRIPT_VER="|> script: [./scripts/vscontrol.sh]"
FUNCTION_VER="|> function: [print_version]"

 if [ "${VSCONTROL_VERBOSE}" = "1" ]; then
    echo "=============="
    echo "${SCRIPT_VER}"
    echo "${FUNCTION_VER}"
    echo
fi
    echo
    echo "|> Version: veri v1.0.0"
    echo
}

print_error() {

SCRIPT_PE="|> script: [./scripts/vscontrol.sh]"
FUNCTION_PE="|> function: [print_error]"

if [ "${VSCONTROL_VERBOSE}" = "1" ]; then
    echo "=============="
    echo "${SCRIPT_PE}"
    echo "${FUNCTION_PE}"
    echo
fi

echo "|> Invalid option. Exiting now..."
print_usage
}

# Check the argument passed from the command line
if ! [ -z "${VSCONTROL_VERBOSE}" ] && [ "${VSCONTROL_VERBOSE}" = "1" ]; then
    VSCONTROL_VERBOSE="1" && export VSCONTROL_VERBOSE;

    if ! env | grep "VSCONTROL_VERBOSE"; then
        echo "|> [WARNING]: the [VSCONTROL_VERBOSE] pretty-printer variable was not set. Exiting now..."
        return 1
    fi
    echo "|> [PASS]: the [VSCONTROL_VERBOSE] pretty-printer variable was set with success. Proceeding..."
fi

if ! [ -z "${MODE}" ] &&
    [ "${MODE}" = "rebase_selected" ]   ||
    [ "${MODE}" = "rebase_all_root" ]       ||
    [ "${MODE}" = "help" ]              ||
    [ "${MODE}" = "version" ]; then
    case "${MODE}" in
    "rebase_selected") rebase_selected ;;
    "rebase_all_root") rebase_all_root ;;
    *)
        print_error
        print_usage
        ;;
    esac

elif [ "${MODE}" = "help" ]     || [ "${MODE}" = "-h" ] || [ "${MODE}" = "--help" ]; then
    print_usage
elif [ "${MODE}" = "version" ]  || [ "${MODE}" = "-v" ] || [ "${MODE}" = "--version" ]; then
    printf "\n|> Version: vscontrol 1.0.0"
else
    print_error
fi

