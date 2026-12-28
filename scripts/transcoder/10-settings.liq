# General settings
settings.log.level.set(liquidsoap_log_level)
settings.log.stdout.set(true)

# Disable SRT logs
settings.srt.log.set(false)

# Prevent multiline logs
settings.console.colorize.set("never")

# Harbor HTTP server settings
settings.harbor.bind_addrs.set(["0.0.0.0"])
settings.harbor.max_connections.set(10)
settings.harbor.timeout.set(5.)
settings.harbor.verbose.set(false)

# Audio settings
settings.frame.audio.samplerate.set(48000)

# channels of the stream (audio_channels of the radio config, 2 or 6): the
# default of the sources liquidsoap builds while streaming, which must match
# the stream or a 5.1 radio dies on a stereo source
settings.frame.audio.channels.set(audio_channels)
settings.audio.converter.samplerate.libsamplerate.quality.set("fast")

# Prometheus server settings, disabled when prometheus_server_port is null
if
  null.defined(prometheus_server_port)
then
  settings.prometheus.server.set(true)
  settings.prometheus.server.port.set(null.get(prometheus_server_port))
end

# Here we defined the default preferred live source of the switch "live" as the first input
# we need to do that here so we can define update_source_metrics callback
preferred_live_source = ref(list.nth(input_list, 0).name)

# Queues
settings.scheduler.generic_queues := 4
settings.scheduler.fast_queues := 1
