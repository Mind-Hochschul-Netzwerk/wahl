FROM base_image

COPY --chown=belenios belenios /home/belenios

RUN . /home/belenios/.belenios/env.sh \
    && make build-release-server

COPY --chown=belenios bin    /home/belenios/bin
COPY --chown=belenios config /home/belenios/config

CMD ./bin/run-server.sh
