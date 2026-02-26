FROM debian:sid

# RUN apt-get update -qq && apt-get upgrade -qq && apt-get install -qq bubblewrap build-essential libgmp-dev libsodium-dev pkg-config m4 libssl-dev libsqlite3-dev wget ca-certificates zip unzip libncurses-dev zlib1g-dev libgd-securityimage-perl cracklib-runtime git jq npm rsync 
RUN apt-get update -qq && apt-get upgrade -qq && apt-get install -qq bubblewrap build-essential libgmp-dev libsodium-dev pkg-config m4 libssl-dev libsqlite3-dev wget ca-certificates zip unzip libncurses-dev zlib1g-dev libgd-securityimage-perl cracklib-runtime git jq npm rsync 
RUN useradd --create-home belenios 
COPY belenios/opam-bootstrap.sh /home/belenios
COPY belenios/vendor/opam-overlay /home/belenios/vendor/opam-overlay
USER belenios
# COPY belenios /home/belenios
WORKDIR /home/belenios

# RUN contrib/debian/install-deps.sh 

USER belenios
RUN BELENIOS_OPAM_INIT_ARGS=--disable-sandboxing ./opam-bootstrap.sh 


