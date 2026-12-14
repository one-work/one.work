FROM ccr.ccs.tencentyun.com/kamal/ruby:4.1-rc-bookworm AS base

# Rails App 所在位置
WORKDIR /rails
ENV RAILS_ENV='production' BUNDLE_PATH='/usr/local/bundle'

FROM base AS build
#RUN sed -i 's#https\?://dl-cdn.alpinelinux.org/alpine#https://mirrors.ustc.edu.cn/alpine#g' /etc/apk/repositories
RUN apt-get update
RUN apt-get install -y --no-install-recommends build-essential libpq-dev libyaml-dev libffi-dev git

# 安装 Ruby 依赖
COPY Gemfile Gemfile.lock ./
COPY vendor/package engine
#RUN bundle config mirror.https://rubygems.org https://mirrors.ustc.edu.cn/rubygems/
RUN bundle config set --local path ${BUNDLE_PATH}
RUN bundle config set --local without development
RUN bundle install && rm -rf ~/.bundle/ ${BUNDLE_PATH}/ruby/*/cache ${BUNDLE_PATH}/ruby/*/bundler/gems/*/.git

COPY . .

FROM base
#RUN sed -i 's#https\?://dl-cdn.alpinelinux.org/alpine#https://mirrors.ustc.edu.cn/alpine#g' /etc/apk/repositories
RUN apt-get update
RUN apt-get install -y --no-install-recommends curl libgit2-1.5 libpoppler-glib8 libvips42 tzdata libpq-dev bash postgresql-client git openssh-client
RUN git config --global protocol.file.allow always
RUN git config --global init.defaultBranch main
RUN mkdir -p /home/user

COPY --from=build /usr/local/bundle /usr/local/bundle
COPY --from=build /rails /rails
RUN bundle config set --global path ${BUNDLE_PATH}
RUN bundle config set --global without development
COPY --from=ccr.ccs.tencentyun.com/ags-image/envd:v0.5.14 --chmod=755 /usr/bin/envd /usr/bin/envd

RUN chmod +x deploy/entrypoint_rails.sh

EXPOSE 3000
ENTRYPOINT []

CMD ["deploy/entrypoint_rails.sh"]
