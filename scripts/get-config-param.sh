#!/usr/bin/env bash
# Start build of given image and follows the output.
# After build finishes, we verify status is "Complete".

set -euo pipefail

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
ODS_CORE_DIR="$(cd "${SCRIPT_DIR}/.." && pwd)"
ODS_CONFIGURATION_DIR="${ODS_CORE_DIR}/../ods-configuration"
ODS_CORE_ENV_ENCRYPTED="${ODS_CONFIGURATION_DIR}/ods-core.env.enc"
TAILOR_PRIVATE_KEY="${TAILOR_PRIVATE_KEY:-${ODS_CONFIGURATION_DIR}/private.key}"

if [[ ! -f "${ODS_CORE_ENV_ENCRYPTED}" ]]; then
    echo "Encrypted configuration could not be located at ${ODS_CORE_ENV_ENCRYPTED}." >&2
    exit 1
fi

if [[ ! -f "${TAILOR_PRIVATE_KEY}" ]]; then
    echo "Tailor private key could not be located at ${TAILOR_PRIVATE_KEY}." >&2
    exit 1
fi

PARAM_NAME="${1:-}"

if [[ -z "${PARAM_NAME}" ]]; then
    echo "No param name given. Usage: $0 <PARAM-NAME>" >&2
    exit 1
fi

ODS_CORE_ENV_DECRYPTED="$(mktemp)"
trap 'rm -f -- "${ODS_CORE_ENV_DECRYPTED}"' EXIT

if ! tailor --private-key "${TAILOR_PRIVATE_KEY}" secrets reveal "${ODS_CORE_ENV_ENCRYPTED}" \
    | sed -E '/^[[:space:]]*#/d;/^[[:space:]]*$/d;s/^([A-Za-z_][A-Za-z0-9_]*)\.B64=(.*)$/\1=\2/' \
    > "${ODS_CORE_ENV_DECRYPTED}"; then
    echo "Could not decrypt ${ODS_CORE_ENV_ENCRYPTED} with Tailor. Check TAILOR_PRIVATE_KEY." >&2
    exit 1
fi

awk -F= -v param="${PARAM_NAME}" '$1 == param { print substr($0, length($1) + 2); found = 1 } END { if (!found) exit 1 }' \
    "${ODS_CORE_ENV_DECRYPTED}" || {
        echo "No param ${PARAM_NAME} found." >&2
        exit 1
    }
