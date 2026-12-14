FROM ruby:3.4

RUN apt-get update && apt-get install -y --no-install-recommends libvips-dev \
    && rm -rf /var/lib/apt/lists/*

COPY ./ /photo-stream 

WORKDIR /photo-stream

RUN ruby -v && bundle install

EXPOSE 4000

ENTRYPOINT bundle exec jekyll serve --host 0.0.0.0
