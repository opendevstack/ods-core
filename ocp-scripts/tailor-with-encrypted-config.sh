#!/usr/bin/env bash

set -euo pipefail

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
ODS_CONFIGURATION_DIR="${ODS_CONFIGURATION_DIR:-${SCRIPT_DIR}/../../ods-configuration}"
ODS_CORE_ENV_ENCRYPTED="${ODS_CORE_ENV_ENCRYPTED:-${ODS_CONFIGURATION_DIR}/ods-core.env.enc}"
TAILOR_PRIVATE_KEY="${TAILOR_PRIVATE_KEY:-${ODS_CONFIGURATION_DIR}/private.key}"
TAILOR_COMMAND="${TAILOR:-tailor}"

if [[ ! -f "${ODS_CORE_ENV_ENCRYPTED}" ]]; then
  echo "Encrypted configuration not found: ${ODS_CORE_ENV_ENCRYPTED}" >&2
  exit 1
fi
if [[ ! -f "${TAILOR_PRIVATE_KEY}" ]]; then
  echo "Tailor private key not found: ${TAILOR_PRIVATE_KEY}" >&2
  exit 1
fi

tmp_dir="$(mktemp -d "${TMPDIR:-/tmp}/tailor-encrypted-config.XXXXXX")"
chmod 700 "${tmp_dir}"
cleanup() {
  rm -rf -- "${tmp_dir}"
}
trap cleanup EXIT
trap 'exit 130' INT
trap 'exit 143' TERM

plaintext_param_file="${tmp_dir}/ods-core.env"
"${TAILOR_COMMAND}" secrets reveal \
  --private-key "${TAILOR_PRIVATE_KEY}" \
  "${ODS_CORE_ENV_ENCRYPTED}" > "${plaintext_param_file}"
sed -i 's/\.B64=/=/' "${plaintext_param_file}"
chmod 600 "${plaintext_param_file}"

command_index=-1
for index in "$@"; do
  case "${index}" in
    apply|diff|export)
      command_index="$((command_index + 1))"
      break
      ;;
    *)
      command_index="$((command_index + 1))"
      ;;
  esac
done

if [[ "${command_index}" -lt 0 ]]; then
  echo "Tailor command must be one of: apply, diff, export" >&2
  exit 2
fi

tailor_args=("$@")
"${TAILOR_COMMAND}" \
  "${tailor_args[@]:0:command_index + 1}" \
  --param-file "${plaintext_param_file}" \
  "${tailor_args[@]:command_index + 1}"