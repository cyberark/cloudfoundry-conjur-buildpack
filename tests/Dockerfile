FROM cloudfoundry/cflinuxfs4

ENV WD_PATH="/cyberark/cloudfoundry-conjur-buildpack" \
    TEST_PATH="/cyberark/cloudfoundry-conjur-buildpack/tests"

WORKDIR "$WD_PATH"

# Install certificate tools
RUN apt-get update && \
    apt-get install -y apt-transport-https \
                       ca-certificates \
                       openssl \
                       ruby-dev

RUN git config --system --add safe.directory "$WD_PATH"

ARG SYS_DOMAIN=""
RUN if [ -n "${SYS_DOMAIN}" ]; then \
      wget -q -O /tmp/cf10.tar.gz "https://cli-updates.${SYS_DOMAIN}/tanzu_cf_cli/cf10-cli-linux-amd64.tar.gz" && \
      tar -xzf /tmp/cf10.tar.gz -C /usr/local/bin && \
      rm /tmp/cf10.tar.gz; \
    fi

# Install ruby dependencies
RUN mkdir -p "$TEST_PATH" && \
    gem install bundler && \
    # This will prevent warnings about installing gems as root
    bundle config --global silence_root_warning 1

COPY Gemfile "$TEST_PATH"

RUN cd "$TEST_PATH" && \
    bundle install
