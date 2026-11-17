# SQLite built from source (2026-11-17): the Debian package in python:3.12-slim is 3.46.1, which has the WAL-reset
# corruption race (two connections writing or checkpointing at once, WAL mode; versions 3.7.0 to 3.51.2, fixed in
# 3.51.3). The server runs many processes on one WAL database, so it needs the fixed library. The options are the
# ones of the Debian build (the load test measured it), most important DEFAULT_RECURSIVE_TRIGGERS which the
# database triggers rely on. The build stops when the library is older than 3.51.3.
FROM python:3.12 AS sqlite
ARG SQLITE_URL=https://www.sqlite.org/2026/sqlite-autoconf-3540100.tar.gz
ARG SQLITE_SHA256=926ef8d3eab93fbf6e06011901273eec076b25594a4e1cdadd50c987f4f6d64e
RUN curl -fsSL -o /tmp/sqlite.tgz "$SQLITE_URL" && echo "$SQLITE_SHA256  /tmp/sqlite.tgz" | sha256sum -c -     && tar xzf /tmp/sqlite.tgz -C /tmp && cd /tmp/sqlite-autoconf-*     && ./configure --prefix=/opt/sqlite --disable-static        CFLAGS="-O2 -DSQLITE_ALLOW_ROWID_IN_VIEW -DSQLITE_DEFAULT_RECURSIVE_TRIGGERS -DSQLITE_ENABLE_COLUMN_METADATA        -DSQLITE_ENABLE_DBPAGE_VTAB -DSQLITE_ENABLE_DBSTAT_VTAB -DSQLITE_ENABLE_FTS3 -DSQLITE_ENABLE_FTS3_PARENTHESIS        -DSQLITE_ENABLE_FTS3_TOKENIZER -DSQLITE_ENABLE_FTS4 -DSQLITE_ENABLE_FTS5 -DSQLITE_ENABLE_LOAD_EXTENSION        -DSQLITE_ENABLE_MATH_FUNCTIONS -DSQLITE_ENABLE_PREUPDATE_HOOK -DSQLITE_ENABLE_RTREE -DSQLITE_ENABLE_SESSION        -DSQLITE_ENABLE_STMTVTAB -DSQLITE_ENABLE_UNLOCK_NOTIFY -DSQLITE_ENABLE_UPDATE_DELETE_LIMIT        -DSQLITE_LIKE_DOESNT_MATCH_BLOBS -DSQLITE_MAX_VARIABLE_NUMBER=250000 -DSQLITE_SECURE_DELETE -DSQLITE_SOUNDEX        -DSQLITE_USE_URI -DSQLITE_DIRECT_OVERFLOW_READ -DSQLITE_DEFAULT_PCACHE_INITSZ=20 -DSQLITE_MAX_SCHEMA_RETRY=25        -DSQLITE_DEFAULT_SECTOR_SIZE=4096 -DSQLITE_MAX_MMAP_SIZE=0x7fff0000"     && make -j4 && make install

FROM python:3.12-slim
COPY --from=sqlite /opt/sqlite/lib /opt/sqlite/lib
ENV LD_LIBRARY_PATH=/opt/sqlite/lib
RUN python -c "import sqlite3; assert sqlite3.sqlite_version_info >= (3, 51, 3), sqlite3.sqlite_version; print('SQLite', sqlite3.sqlite_version)"
WORKDIR /app
COPY requirements.txt .
RUN pip install --no-cache-dir -r requirements.txt
COPY main.py auth.py admin.py econ.py names.py gamedata.py world.py countries.py procs.py serve.py reqstats.py ./
COPY systems ./systems
COPY legal ./legal
COPY data ./data
RUN useradd --system --uid 10001 app && mkdir -p /data /logs && chown app /data /logs
USER app
# Trust X-Forwarded-* only from the reverse proxy; override FORWARDED_ALLOW_IPS in .env.
ENV FORWARDED_ALLOW_IPS=127.0.0.1
EXPOSE 8000
CMD ["python", "serve.py"]
