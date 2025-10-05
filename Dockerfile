FROM ruby:3.3

WORKDIR /service

# System deps for building native extensions (e.g. nokogiri)
RUN apt-get update -y \
	&& apt-get install -y --no-install-recommends build-essential git \
	&& rm -rf /var/lib/apt/lists/*

# App source: use root Gemfile* (current project layout) so bundle can run
COPY Gemfile* /service/
# Copy app code if present; this will be overridden by the bind mount at runtime
COPY service/ /service/

# Pin bundler to match the lockfile and install gems; if the lock is stale, fall back to update
RUN gem install bundler -v 2.6.2 \
	&& (bundle _2.6.2_ install || bundle _2.6.2_ update)

EXPOSE 3000

CMD ["rails", "server", "-b", "0.0.0.0"]
