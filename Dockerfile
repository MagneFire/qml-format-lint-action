FROM python:3.14-slim-trixie

RUN apt-get update \
    && apt-get install -y --no-install-recommends qt6-declarative-dev-tools \
    && rm -rf /var/lib/apt/lists/*

COPY run-qmlformat.py /run-qmlformat.py

ENTRYPOINT ["/run-qmlformat.py"]
