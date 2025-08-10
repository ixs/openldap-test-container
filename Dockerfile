FROM alpine

ARG OPENLDAP_VERSION=2.6.10

RUN apk add --no-cache \
#	openldap \
#	openldap-back-perl \
#	openldap-back-sock \
#	openldap-clients \
	unixodbc-dev \
	perl-net-server \
	supervisor \
	bash \
	gcc \
	autoconf \
	automake \
	build-base \
	openssl-dev \
	perl-dev \
	perl-data-dump \
	libtool \
	m4 \
	groff

RUN cd /tmp/ && \
	wget https://www.openldap.org/software/download/OpenLDAP/openldap-release/openldap-${OPENLDAP_VERSION}.tgz && \
	tar xvfz openldap-${OPENLDAP_VERSION}.tgz

RUN cd /tmp/openldap-${OPENLDAP_VERSION} && \
	./configure \
		--enable-crypt \
		--enable-slapd \
		--enable-perl \
		--enable-sock && \
	make && \
	make install



COPY supervisord.conf /etc/supervisord.conf
COPY slapd-sock.conf /etc/openldap/slapd.conf
#COPY slapd-perl.conf /etc/openldap/slapd.conf
COPY searchexample.pl /usr/local/sbin/searchexample.pl
COPY SampleLDAP.pm /tmp/SampleLDAP.pm

CMD ["/usr/bin/supervisord", "-c", "/etc/supervisord.conf"]
EXPOSE 389


LABEL maintainer="Andreas Thienemann <andreas@bawue.net>"
LABEL org.opencontainers.image.description="OpenLDAP testing container"
