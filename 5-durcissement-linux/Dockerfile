# Un serveur volontairement mal configuré, pour s'entraîner à l'auditer
FROM ubuntu:24.04
RUN apt-get update -qq && DEBIAN_FRONTEND=noninteractive apt-get install -y -qq \
      openssh-server lynis libpam-pwquality procps iproute2 && mkdir -p /run/sshd
COPY affaiblir.sh verifier.sh durcir.sh /labo/
RUN bash /labo/affaiblir.sh
WORKDIR /labo
CMD ["sleep", "infinity"]
