#!/bin/sh

# go on alpine
install_deps() {

# WORKDIR /app
# COPY ./requirements.txt .

REQUIREMENTS_PATH="/app/requirements.txt"

if [ -f "/app/requirements.txt" ]

# Install the basic required dependencies to run zulip
apk upgrade --no-cache &&
    apk update && \

(
cat <<HMM
http://dl-cdn.alpinelinux.org/alpine/edge/main
http://dl-cdn.alpinelinux.org/alpine/edge/community
http://dl-cdn.alpinelinux.org/alpine/edge/testing
HMM
) > /etc/apk/repositories && \

apk add --no-cache \
    texlive  \
    icu-data-full  \
    texlive-dvi  \
    texmf-dist-fontsrecommended \
    texlive-xetex


WORKDIR /tests
COPY ./requirements.txt .

ENV USER="myapp"
WORKDIR "/home/${USER}/app"

RUN <<EOF
set -e

addgroup -g 1000 -S "${USER}" && \
adduser -s /bin/sh -u 1000 -G "${USER}" \
    -h "/home/${USER}" -D "${USER}" && \
su "${USER}" && \
pip3 install --user --upgrade pip virtualenv --break-system-packages && \
export PATH=$HOME/.local/bin/:$PATH && \
virtualenv venv && source ./venv/bin/activate && \
python3 -m ensurepip --default-pip && \
pip3 install --no-cache-dir -r ./requirements.txt && \

deactivate

EOF


COPY . .
RUN ls -allhtr
RUN <<EOF
python_tests() {
for dir in /app/*; do
    if [ -d $dir ]; then
    pytest "$dir" >> /app/test_result_"$(basename "$dir")"_.txt 2>&1
    cd - || return
    elif [ -f "$dir" ]; then
        echo "A file $dir was found. Skipping..."
    fi
done
}

su "${USER}" && python_tests

EOF

}


core_routine() {

#COPY ["./tests/system/go.sum", "./tests/system/go.mod", "."]
#RUN go mod download


}

print_usage() {
    cat <<-END >&2
USAGE: zulip-discord.sh [-options]
                - install-deps
                - core-routine
                - clean
                - version
                - help
eg,
MDOE="install-deps"      . ./scripts/zulip-discord.sh   # function helper to install golang dependencies
MDOE="core-routine"         . ./scripts/zulip-discord.sh   # function helper to run the core routine on the containerfile build
MODE="clean"                . ./scripts/zulip-discord.sh   # clean intermediate compiler files
MODE="version"              . ./scripts/zulip-discord.sh   # shows script version
MODE="help"                 . ./scripts/zulip-discord.sh   # shows this help message

See the man page and example file for more info.

END

}

# Check the argument passed from the command line
if ! [ -z "${ZULIP_DISCORD_VERBOSE}" ] && [ "${ZULIP_DISCORD_VERBOSE}" = "1" ]; then
    ZULIP_DISCORD_VERBOSE="1" && export ZULIP_DISCORD_VERBOSE;

    if ! env | grep "ZULIP_DISCORD_VERBOSE"; then
        echo "|> [WARNING]: the [ZULIP_DISCORD_VERBOSE] pretty-printer variable was not set. Exiting now..."
        return 1
    fi
    echo "|> [PASS]: the [ZULIP_DISCORD_VERBOSE] pretty-printer variable was set with success. Proceeding..."
fi




if ! [ -z "${MODE}" ] &&
    [ "${MODE}" = "install-deps" ] ||
    [ "${MODE}" = "core-routine" ] ||
    [ "${MODE}" = "help" ] ||
    [ "${MODE}" = "version" ]; then
    [ "${MODE}" = "clean" ] ||
    case "${MODE}" in
    "install-deps") install_deps;;
    "core-routine") core_routine;;
    "clean") clean ;;
    *)
        echo
        echo "[ERROR]: Invalid option. Please specify one of: install-deps, xelatex-pdf, xelatex-version, clean"
        print_usage
        ;;
    esac

elif [ "${MODE}" = "help" ] || [ "${MODE}" = "-h" ] || [ "${MODE}" = "--help" ]; then
    print_usage
elif [ "${MODE}" = "version" ] || [ "${MODE}" = "-v" ] || [ "${MODE}" = "--version" ]; then
    printf "\n|> Version: zulip-discord 1.0.0"
else
    echo "function not found. NOTHING TO BE DONE."
    # echo "[ERROR]: Invalid option. Please specify one of: install-deps, xelatex-pdf, xelatex-version, clean"
    # print_usage
fi

