#!/usr/bin/env bash
set -o errexit

set -o nounset
set -o pipefail
if [[ "${TRACE-0}" == "1" ]]; then
    set -o xtrace
fi

main() {
    rm -rf build; mkdir build
    find ./ -type f -name "*.cho" | sort > files.tmp
    echo "Starting"
    echo "Generating Guitar"
    chordpro --filelist=files.tmp --config=config.json --output build/cancionero-guitarra.pdf --verbose 2> stderr.txt
    echo "Generating Ukulele"
    chordpro --filelist=files.tmp --config=config-ukelele.json --output build/cancionero-ukelele.pdf --verbose 2> stderr.txt
    rm -rf files.tmp
    echo "PDF Generado."
}

main "$@"