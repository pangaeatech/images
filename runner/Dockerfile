FROM dhi.io/debian-base:trixie-debian13-dev@sha256:f90fd43cdf3dd94840b4dc3a2a39fd2a08578e40e7895535e2e20a1275ba6013

# renovate: datasource=npm depName=@playwright/test versioning=semver
ENV PLAYWRIGHT_VERSION=1.65

ENV NPM_CONFIG_CACHE=/tmp/.npm

# Install dependencies
RUN apt-get update && apt-get install -y --no-install-recommends \
        ca-certificates \
        build-essential \
        jq=1.8.2-1+deb13u0+dhi1 \
        curl=8.14.1-2+deb13u7+dhi4 \
        pandoc=3.1.11.1+ds-2 \
        zip=3.0-15+deb13u1+dhi1 \
        unzip=6.0-29+deb13u1+dhi1 \
        gh=2.46.0-3 \
        doxygen=1.9.8+ds-2.1 \
        nodejs-26=26.15.0-0 \
        npm-12=12.2.2-1 \
        git=1:2.47.3-0+deb13u1+dhi3 \
        git-lfs=3.8.1-9 \
        python3-pip=26.3-0 \
        python3-venv=3.13.5-1+deb13u0+dhi0 \
        python3-dev=3.13.5-1+deb13u0+dhi0 \
        python3-poetry=2.1.2+dfsg-1+deb13u1

# Install .NET SDK
RUN touch /etc/shells
RUN curl -fsSL -o packages-microsoft-prod.deb https://packages.microsoft.com/config/debian/13/packages-microsoft-prod.deb \
    && dpkg -i packages-microsoft-prod.deb \
    && rm packages-microsoft-prod.deb
RUN apt-get update && apt-get install -y --no-install-recommends \
        dotnet-sdk-10.0=10.0.404-1 \
        powershell=7.6.9-1.deb

# Install Playwright
ENV PLAYWRIGHT_BROWSERS_PATH=/ms-playwright
RUN npm install -g @playwright/test@${PLAYWRIGHT_VERSION} --allow-scripts @playwright/cli
RUN playwright install --with-deps

# Install Git LFS
RUN git lfs install

# Delete apt cache to reduce image size
RUN rm -Rf /var/lib/apt/lists/*

# Fixing npm cache permissions for non-root user
RUN npm cache clean --force
RUN chown -R 1001:1001 "/tmp/.npm"

# Create work directory
RUN mkdir -p /work && chown 1001:1001 /work
WORKDIR /work

# Always use bash as the shell, even when /bin/sh is requested
RUN ln -sf /bin/bash /bin/sh
SHELL ["/bin/bash", "-c"]

# Switch to GitHub Actions user
USER 1001:1001

CMD ["/bin/bash"]
