#!/bin/sh

install_deps_arch() {

# core/shadow 4.20.4.arch1-1 (1.2 MiB 3.6 MiB) (Installed)
# |> shadow provides the [libsubid.so.6] shared object.
# extra/podman 6.2.1-1 (25.8 MiB 85.9 MiB) (Installed)
# extra/skopeo 1.25.2-1 (8.2 MiB 26.5 MiB) (Installed)
# extra/buildah 1:1.46.1-1 (10.3 MiB 32.9 MiB) (Installed)
# extra/containers-common 1:0.70.0-2 (121.3 KiB 166.0 KiB) (Installed)

sudo pacman -Sy \
    shadow \
    podman \
    skopeo \
    buildah \
    containers-common

}

install_deps_go() {
    echo
}


core_routine() {

#COPY ["./tests/system/go.sum", "./tests/system/go.mod", "."]
#RUN go mod download


}

print_usage() {
    cat <<-END >&2
USAGE: rootless-oci.sh [-options]
                - install-deps-arch
                - install-deps-go
                - core-routine
                - clean
                - version
                - help
eg,
MDOE="install-deps-arch"    . ./scripts/rootless-oci.sh   # function helper to install Arch Official Repositories (AOR) dependencies
MDOE="install-deps-go"      . ./scripts/rootless-oci.sh   # function helper to install golang dependencies
MDOE="core-routine"         . ./scripts/rootless-oci.sh   # function helper to run the core routine on the containerfile build
MODE="clean"                . ./scripts/rootless-oci.sh   # clean intermediate compiler files
MODE="version"              . ./scripts/rootless-oci.sh   # shows script version
MODE="help"                 . ./scripts/rootless-oci.sh   # shows this help message

See the man page and example file for more info.

END

}

# Check the argument passed from the command line
if ! [ -z "${ROOTLESS_OCI_VERBOSE}" ] && [ "${ROOTLESS_OCI_VERBOSE}" = "1" ]; then
    ROOTLESS_OCI_VERBOSE="1" && export ROOTLESS_OCI_VERBOSE;

    if ! env | grep "ROOTLESS_OCI_VERBOSE"; then
        echo "|> [WARNING]: the [ROOTLESS_OCI_VERBOSE] pretty-printer variable was not set. Exiting now..."
        return 1
    fi
    echo "|> [PASS]: the [ROOTLESS_OCI_VERBOSE] pretty-printer variable was set with success. Proceeding..."
fi




if ! [ -z "${MODE}" ] &&
    [ "${MODE}" = "install-deps-arch" ] ||
    [ "${MODE}" = "install-deps-go" ] ||
    [ "${MODE}" = "core-routine" ] ||
    [ "${MODE}" = "core-routine" ] ||
    [ "${MODE}" = "help" ] ||
    [ "${MODE}" = "version" ]; then
    [ "${MODE}" = "clean" ] ||
    case "${MODE}" in
    "install-deps-arch") install_deps_arch;;
    "install-deps-go") install_deps_go;;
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
    printf "\n|> Version: rootless-oci 1.0.0"
else
    echo "function not found. NOTHING TO BE DONE."
    # echo "[ERROR]: Invalid option. Please specify one of: install-deps, xelatex-pdf, xelatex-version, clean"
    # print_usage
fi

