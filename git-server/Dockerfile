FROM alpine:latest

COPY etc/apk/world /etc/apk/

RUN apk update \
	&& apk upgrade

RUN rm -rf -- /etc/apk /lib/apk /usr/share/apk /var/cache/apk  \
		/etc/busybox-paths.d  \
		/etc/inputrc \
		/etc/logrotate.d \
		/etc/network \
		/etc/rsyncd.conf \
		/etc/udhcpc \
		/ush/share/udhcp \
		/var/log /var/cache

RUN mkdir -p -- /tmp /run /var/empty \
	&& chmod 1777 /tmp \
	&& chmod 755 /var/empty

COPY etc/passwd etc/shadow etc/group /etc/
COPY git-shell-commands /git/git-shell-commands/
COPY start-sshd.sh /

EXPOSE 22

ENTRYPOINT [ "/sbin/tini", "--" ]

CMD [ "/start-sshd.sh" ]
