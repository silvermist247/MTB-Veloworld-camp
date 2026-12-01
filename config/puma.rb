# Puma config for Render Web Service deploys.
# Render sets PORT; the app must listen on 0.0.0.0:$PORT.
port = Integer(ENV.fetch("PORT", 10_000))

bind "tcp://0.0.0.0:#{port}"
environment ENV.fetch("RACK_ENV", "production")
threads 1, 5
workers 1
