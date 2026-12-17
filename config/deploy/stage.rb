# frozen_string_literal: true

server 'preservation-robots1-stage.stanford.edu', user: 'pres', roles: %w[web app db worker]
server 'preservation-robots2-stage.stanford.edu', user: 'pres', roles: %w[web app db worker]

set :deploy_environment, 'production'
set :default_env, robot_environment: fetch(:deploy_environment)
