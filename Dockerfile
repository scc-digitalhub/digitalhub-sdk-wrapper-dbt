# SPDX-FileCopyrightText: © 2025 DSLab - Fondazione Bruno Kessler
#
# SPDX-License-Identifier: Apache-2.0
FROM python:3.12

# Repo info
LABEL org.opencontainers.image.source=https://github.com/scc-digitalhub/digitalhub-sdk-wrapper-dbt

# Set working dir
WORKDIR /app/

# Install runtime and requirements
RUN python -m pip install "digitalhub-installer[localdbt]>=0.16.1b4, <0.17"

# Copy wrapper and set entry point
COPY wrapper.py /app/

# Add nonroot group and user
RUN useradd -r -m -u 8877 nonroot && \
    chown -R nonroot /app
USER 8877

ENTRYPOINT ["python", "wrapper.py"]
