FROM ruby:3.3
RUN apt-get update && apt-get install -y \
    build-essential \
    libpq-dev \
    nodejs \
    npm \
    postgresql-client
RUN npm install -g yarn
WORKDIR /rails-test
COPY Gemfile Gemfile.lock /rails-test/
RUN bundle install
