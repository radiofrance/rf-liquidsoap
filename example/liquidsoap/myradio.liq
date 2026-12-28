radio_name = "myradio"

# Radio settings
audio_channels = 2

# HTTP API and prometheus metrics: null instead of a port disables them
harbor_http_port = 7000
prometheus_server_port = 9001
liquidsoap_log_level = 3

# Inputs configuration
# kind is "srt" (default), "harbor" (icecast source client pushing to us, mount
# defaults to the input name, password defaults to "hackme") or "http" (icecast
# relay pulling the stream at url, no port needed)
input_list =
  [
    {name = "voieA_caller1", is_autofallback = true, port = 10000},
    {name = "voieA_caller2", is_autofallback = true, port = 10001},
    {name = "voieB_caller1", is_autofallback = true, port = 10002},
    {name = "voieB_caller2", is_autofallback = true, port = 10003},
    {name = "override_caller1", is_autofallback = false, port = 10004},
    {name = "override_caller2", is_autofallback = false, port = 10005},
    {name = "sat_sat1", is_autofallback = true, port = 10006, kind = "srt"},
    {
      kind = "harbor",
      name = "icecast_input1",
      is_autofallback = false,
      port = 10007,
      password = "hackme"
    },
    {
      kind = "http",
      name = "icecast_relay1",
      is_autofallback = false,
      url = "http://icecast.radiofrance.fr/fipcultes-hifi.aac?id=rf-liquidsoap"
    }
  ]
livesource_state_path = "/state/#{radio_name}.livesourcestate"

# HLS output configuration
hls_segments_directory = "/tmp/#{radio_name}"
hls_segments_enable_todo_files = false
hls_state_path = "/tmp/#{radio_name}.hlsstate"
hls_segments_http_post_enable = false
hls_segments_http_post_origin = "hostname"
hls_segments_http_post_target = "http://segmentforwarder"

# (quality, encoder) of each stream, the encoder is a quality of a profile, see
# scripts/transcoder/profiles/. An empty list disables the HLS output.
hls_outputs =
  fun (profiles) ->
    [
      ("lofi", profiles.mpegts.aac.stereo.lofi),
      ("midfi", profiles.mpegts.aac.stereo.midfi),
      ("hifi", profiles.mpegts.aac.stereo.hifi)
    ]

# ICECAST output configuration
icecast_host = "icecast"
icecast_port = 8000
icecast_password = "secret"

# (mount extension, quality, encoder) of each mount, for example
# myradio-hifi.aac. An empty list disables the icecast output.
icecast_outputs =
  fun (profiles) ->
    [
      ("aac", "lofi", profiles.adts.aac.stereo.lofi),
      ("aac", "midfi", profiles.adts.aac.stereo.midfi),
      ("aac", "hifi", profiles.adts.aac.stereo.hifi),
      ("mp3", "lofi", profiles.mp3.libmp3lame.stereo.lofi),
      ("mp3", "midfi", profiles.mp3.libmp3lame.stereo.midfi)
    ]
