# frozen_string_literal: true

# This configuration file will be evaluated by Puma. The top-level methods that
# are invoked here are part of Puma's configuration DSL. For more information
# about methods provided by the DSL, see https://puma.io/puma/Puma/DSL.html.

# Puma starts a configurable number of processes (workers) and each process
# serves each request in a thread from an internal thread pool.
#
# You can control the number of workers using ENV["WEB_CONCURRENCY"]. You
# should only set this value when you want to run 2 or more workers. The
# default is already 1. You can set it to `auto` to automatically start a worker
# for each available processor.
#
# The ideal number of threads per worker depends both on how much time the
# application spends waiting for IO operations and on how much you wish to
# prioritize throughput over latency.
#
# As a rule of thumb, increasing the number of threads will increase how much
# traffic a given process can handle (throughput), but due to CRuby's
# Global VM Lock (GVL) it has diminishing returns and will degrade the
# response time (latency) of the application.
#
# The default is set to 3 threads as it's deemed a decent compromise between
# throughput and latency for the average Rails application.
#
# Any libraries that use a connection pool or another resource pool should
# be configured to provide at least as many connections as the number of
# threads. This includes Active Record's `pool` parameter in `database.yml`.
#
rails_env = ENV.fetch('RAILS_ENV') { 'development' }
threads_count = ENV.fetch('RAILS_MAX_THREADS') { 3 }
app_dir = File.expand_path('..', __dir__)

threads threads_count, threads_count
max_io_threads threads_count

workers ENV.fetch('WEB_CONCURRENCY') { 2 }

environment rails_env

cluster do
  # Specifies the `worker_timeout` threshold that Puma will use to wait before
  # terminating a worker in development environments. Only needs to be set in cluster mode
  worker_timeout rails_env == 'development' ? 3600 : 60

  wait_for_less_busy_worker

  preload_app!

  before_fork do
    ActiveRecord::Base.connection_pool.disconnect! if defined?(ActiveRecord)
  end

  before_worker_boot do
    ActiveRecord::Base.establish_connection if defined?(ActiveRecord)
  end
end

if %w(staging production).member?(rails_env)
  bind "unix://#{app_dir}/tmp/sockets/bpldc_auth_puma.sock"
  stdout_redirect("#{app_dir}/log/puma.stdout.log", "#{app_dir}/log/puma.stderr.log", true)
  pidfile "#{app_dir}/tmp/pids/bpldc_puma_server.pid"
  state_path "#{app_dir}/tmp/pids/bpldc_puma_server.state"
else
  port ENV.fetch('PORT') { 3000 }
  stdout_redirect('/dev/stdout', '/dev/stderr')
  pidfile "#{app_dir}/tmp/pids/server.pid"
  state_path "#{app_dir}/tmp/pids/server.state"
  plugin :tmp_restart
end
