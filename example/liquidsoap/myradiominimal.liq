# Smallest transcoder: a single input and a single icecast mount, without HTTP
# API, prometheus metrics nor HLS
radio_name = "myradiominimal"

# Radio settings
audio_channels = 2
harbor_http_port = null
prometheus_server_port = null
liquidsoap_log_level = 3

# Inputs configuration
input_list = [{name = "voieA_caller1", is_autofallback = true, port = 10020}]
livesource_state_path = "/state/#{radio_name}.livesourcestate"

# HLS output configuration
hls_segments_directory = "/tmp/#{radio_name}"
hls_segments_enable_todo_files = false
hls_state_path = "/tmp/#{radio_name}.hlsstate"
hls_segments_http_post_enable = false
hls_segments_http_post_origin = "hostname"
hls_segments_http_post_target = "http://segmentforwarder"
hls_outputs = fun (_) -> []

# ICECAST output configuration
icecast_host = "icecast"
icecast_port = 8000
icecast_password = "secret"
icecast_outputs =
  fun (profiles) -> [("mp3", "midfi", profiles.mp3.libmp3lame.stereo.midfi)]
