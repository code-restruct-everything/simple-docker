FROM python:3.11-slim

ENV PYTHONDONTWRITEBYTECODE=1 \
    PYTHONUNBUFFERED=1 \
    PIP_NO_CACHE_DIR=1 \
    SHELL=/bin/bash

RUN apt-get update \
    && apt-get install -y --no-install-recommends tini wget curl bash \
    && rm -rf /var/lib/apt/lists/* \
    && pip install --no-cache-dir jupyterlab

RUN useradd -m -s /bin/bash user \
    && mkdir -p /workspace \
    && chown -R user:user /workspace

WORKDIR /home/user
EXPOSE 8080

COPY --chown=user:user start.sh /start.sh
RUN chmod +x /start.sh

USER user

ENTRYPOINT ["/usr/bin/tini", "--"]
CMD ["/start.sh"]
