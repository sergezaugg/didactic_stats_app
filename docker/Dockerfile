#------------------------
# Applied Stats Playground — Dockerfile
# Author: Serge Zaugg
# Purpose: Build Docker image of the R Shiny application
#------------------------

FROM rocker/shiny:4.6.2

WORKDIR /srv/shiny-server

# Install Linux system dependencies
RUN apt-get update && apt-get install -y --no-install-recommends \
    libwebp-dev \
    libwebpdemux2 \
    libwebpmux3 \
    libuv1 \
    libcurl4-openssl-dev \
    && rm -rf /var/lib/apt/lists/*

# Remove default Shiny examples
RUN rm -rf /srv/shiny-server/*

# Install renv
RUN R --vanilla -e "install.packages('renv', repos='https://cloud.r-project.org')"

# Avoid symlinks to root user's renv cache
ENV RENV_CONFIG_CACHE_SYMLINKS=FALSE

# Copy lockfile first for Docker layer caching
COPY renv.lock /srv/shiny-server/

# Restore R packages
RUN R -e "renv::restore(library = .libPaths(), prompt = FALSE)"

# Copy application
COPY . /srv/shiny-server/

# Set ownership
RUN chown -R shiny:shiny /srv/shiny-server

EXPOSE 3838

# rocker/shiny ships a non-root 'shiny' user — run as it
USER shiny 

# command to execute when a container starts
CMD ["/usr/bin/shiny-server"]

