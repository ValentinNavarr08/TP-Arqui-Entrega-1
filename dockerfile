FROM postgres:16

# Configurar la zona horaria en el contenedor
ENV TZ=America/Argentina/Buenos_Aires
RUN ln -snf /usr/share/zoneinfo/$TZ /etc/localtime && echo $TZ > /etc/timezone

# Copiar configuración custom de PostgreSQL (si la necesitás)
# Podés crear un archivo postgresql.conf y ajustarlo
# COPY ./postgresql.conf /etc/postgresql/postgresql.conf
# RUN echo "include '/etc/postgresql/postgresql.conf'" >> /usr/share/postgresql/postgresql.conf.sample

# Permite inicializar con scripts .sql o .sh en docker-entrypoint-initdb.d/
# COPY ./init.sql /docker-entrypoint-initdb.d/
