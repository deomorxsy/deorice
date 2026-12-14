#!/bin/sh

contanki() {
ANKI_OCI_IMG="kuklinistvan/anki-sync-server:latest"
mkdir -p "$HOME"/contanki

podman run -it \
       -p 27701:27701 \
       --name anki-container \
       --rm -it \
       -v "$HOME"/contanki \
       docker://"$ANKI_OCI_IMG"
}

runner() {

RUNNER_PORT_SCHEMA_1="3000:3000"
RUNNER_PORT_SCHEMA_2="8765:8765"
RUNNER_URI_ADDRESS="docker://mikescherbakov/anki-desktop-docker:lates "

podman run -it \
    -p "${RUNNER_PORT_SCHEMA_1}" \
    -p "${RUNNER_PORT_SCHEMA_2}" \
    "${RUNNER_URI_ADDRESS}"

}

int() {

ADD_PORT_SCHEMA_1="3000:3000"
ADD_PORT_SCHEMA_2="8765:8765"
ADD_URI_ADDRESS="docker://mikescherbakov/anki-desktop-docker:latest"

podman run -it \
    -p "${ADD_PORT_SCHEMA_1}" \
    -p "${ADD_PORT_SCHEMA_2}" \
    "${ADD_URI_ADDRESS}"

}

persist() {
    ANKI_PERSIST_OCI_IMAGE=""
    LOCAL_SOURCE_PERSISTENT_DIR="../contentBlog/drafts/natlan"
    PERSIST_DIR_NIHONGO="${LOCAL_SOURCE_PERSISTENT_DIR}/nihongo"
    PORTS_PERSIST="27701:27701"
    TARGET_SOURCE_INSIDE_CONTAINER="/app/data"

    if ! [ -d "${LOCAL_SOURCE_PERSISTENT_DIR}" ]; then
        echo "|> [ERROR]: could not find [LOCAL_SOURCE_PERSISTENT_DIR=${LOCAL_SOURCE_PERSISTENT_DIR}]. Exiting now..."
        return 1
    fi
        echo "|> [PASS]: successfully found [LOCAL_SOURCE_PERSISTENT_DIR=${LOCAL_SOURCE_PERSISTENT_DIR}]. Proceeding..."

    podman run -it \
       --mount type=bind,source="${LOCAL_SOURCE_PERSISTENT_DIR}",target="${TARGET_SOURCE_INSIDE_CONTAINER}" \
       -p "${PORTS_PERSIST}" \
       --name anki-container \
       --rm \
       "${ANKI_PERSIST_OCI_IMAGE}"
}

print_usage() {
    cat <<-END >&2
USAGE: MODE="[-options]" . ./scripts/anki-runner.sh
            - core-anki
            - nihongo-anki
            - english-anki
            - dutch-anki
            - mandarin-anki
            - cantonese-anki
            - version-anki
            - help-anki
            - clean-anki

eg,
MODE="all-anki"          . ./scripts/anki-runner.sh # build all verifier functions at once
MODE="nihongo-anki"      . ./scripts/anki-runner.sh # run the [nihongo] builder function
MODE="english-anki"      . ./scripts/anki-runner.sh # run the [english] builder function
MODE="dutch-anki"        . ./scripts/anki-runner.sh # run the [dutch] builder function
MODE="mandarin-anki"     . ./scripts/anki-runner.sh # run the [mandarin] builder function
MODE="cantonese-anki"    . ./scripts/anki-runner.sh # runs the [cantonese] builder function
MODE="help-anki"         . ./scripts/anki-runner.sh # shows this program version
MODE="help-anki"         . ./scripts/anki-runner.sh # shows this help message
MODE="clean-anki"        . ./scripts/anki-runner.sh # clean intermediate compiler files

See the man page and example file for more info.

END

}

print_version() {

SCRIPT_VER="|> script: [./scripts/anki-runner.sh]"
FUNCTION_VER="|> function: [print_version]"

 if [ "${ANKI_RUNNER_VERBOSE}" = "1"]; then
    echo "=============="
    echo "${SCRIPT_VER}"
    echo "${FUNCTION_VER}"
    echo
fi
    echo
    echo "|> Version: anki-runner v1.0.0"
    echo
}

print_error() {

SCRIPT_PE="|> script: [./scripts/anki-runner.sh]"
FUNCTION_PE="|> function: [print_error]"

if [ "${ANKI_RUNNER_VERBOSE}" = "1" ]; then
    echo "=============="
    echo "${SCRIPT_PE}"
    echo "${FUNCTION_PE}"
    echo
fi

echo "|> Invalid option. Exiting now..."
print_usage
}

# Check the argument passed from the command line
if ! [ -z "${ANKI_RUNNER_VERBOSE}" ] && [ "${ANKI_RUNNER_VERBOSE}" = "1" ]; then
    ANKI_RUNNER_VERBOSE="1" && export ANKI_RUNNER_VERBOSE;

    if ! env | grep "ANKI_RUNNER_VERBOSE"; then
        echo "|> [WARNING]: the [ANKI_RUNNER_VERBOSE] pretty-printer variable was not set. Exiting now..."
        return 1
    fi
    echo "|> [PASS]: the [ANKI_RUNNER_VERBOSE] pretty-printer variable was set with success. Proceeding..."
fi

if ! [ -z "${MODE}" ] &&
    [ "${MODE}" = "nihongo-anki" ]	 	||
    [ "${MODE}" = "english-anki" ]	 	||
    [ "${MODE}" = "dutch-anki" ]	 	||
    [ "${MODE}" = "mandarin-anki" ]	 	||
    [ "${MODE}" = "cantonese-anki" ] 	||
    [ "${MODE}" = "version-anki" ]	 	||
    [ "${MODE}" = "clean-anki" ]	 	||
    [ "${MODE}" = "help-anki" ]			||
    [ "${MODE}" = "version-anki" ]; then
    case "${MODE}" in
    "all") all ;;
    "nihongo-anki") nihongo_anki ;;
    "english-anki") english_anki ;;
    "dutch-anki") dutch_anki ;;
    "mandarin-anki" ) mandarin_anki ;;
    "cantonese-anki") cantonese_anki ;;
    "version-anki") version_anki ;;
    "clean-anki") clean_anki ;;
    "help-anki") help_anki ;;
    "version-anki" ) ;version_anki ;;
    *)
        print_error
        print_usage
        ;;
    esac

elif [ "${MODE}" = "help" ]     || [ "${MODE}" = "-h" ] || [ "${MODE}" = "--help" ]; then
    print_usage
elif [ "${MODE}" = "version" ]  || [ "${MODE}" = "-v" ] || [ "${MODE}" = "--version" ]; then
    printf "\n|> Version: anki-runner 1.0.0"
else
    print_error
fi

