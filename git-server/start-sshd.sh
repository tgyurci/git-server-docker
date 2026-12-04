#!/bin/sh

set -eu

: "${SSHD_CONFIG_DIR:="/etc/ssh"}"
: "${SSHD_HOST_KEY_ALGOS:="rsa ecdsa ed25519"}"
: "${SSHD_HOST_KEY_COMMENT:=""}"
: "${SSHD_HOST_AGENT_SOCK:=""}"

for algo in $SSHD_HOST_KEY_ALGOS; do
	host_key_file="${SSHD_CONFIG_DIR}/ssh_host_${algo}_key"

	[ -f "$host_key_file" ] || {
		echo "Generating host key: $host_key_file"
		ssh-keygen -q -f "$host_key_file" -t "$algo" ${SSHD_HOST_KEY_COMMENT:+-C "${SSHD_HOST_KEY_COMMENT}"} -N ''
		ssh-keygen -l -f "$host_key_file"
	}
done

if [ -n "$SSHD_HOST_AGENT_SOCK" ]; then
	/usr/bin/ssh-agent -a "$SSHD_HOST_AGENT_SOCK" /usr/sbin/sshd -D -e ${SSHD_OPTS:-}
fi

/usr/sbin/sshd -D -e ${SSHD_OPTS:-}
