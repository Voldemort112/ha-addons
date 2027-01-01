FROM python:3.12-slim

ARG ENERGETICS_VERSION=v0.5.1

RUN apt-get update \
    && apt-get install -y --no-install-recommends git curl ca-certificates patch \
    && rm -rf /var/lib/apt/lists/*

RUN git clone --depth 1 --branch "${ENERGETICS_VERSION}" \
        https://github.com/karolyia79/energetics-monitor.git /app \
    && cp /app/data/schema.json /app/schema.json.image

# Supervisor token támogatás: a HA tokent nem tároljuk adatbázisban,
# induláskor a SUPERVISOR_TOKEN környezeti változóból jön.
COPY supervisor.patch /tmp/supervisor.patch
RUN cd /app && patch -p1 --dry-run < /tmp/supervisor.patch \
    && patch -p1 < /tmp/supervisor.patch

# Légcsere-szám mező az Épület alapadatai között (air_change_rate),
# az upstream felületen nincs hozzá szerkesztőmező.
COPY airchange.patch /tmp/airchange.patch
RUN cd /app && patch -p1 --dry-run < /tmp/airchange.patch \
    && patch -p1 < /tmp/airchange.patch

WORKDIR /app
RUN pip install --no-cache-dir -r requirements.txt

COPY run.sh /run.sh
RUN chmod a+x /run.sh

ENV ENERGY_ENABLE_TERMINAL=0 \
    PYTHONUNBUFFERED=1

CMD ["/run.sh"]
