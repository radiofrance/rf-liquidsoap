let profiles.mpegts.aac.surround =
  {
    hifi =
      %ffmpeg(
        format = "mpegts",
        interleaved = false,
        %audio(
          codec = "aac",
          channels = 6,
          b = "192k",
          samplerate = 48000,
          profile = "aac_low"
        )
      ),
    insane =
      %ffmpeg(
        format = "mpegts",
        interleaved = false,
        %audio(
          codec = "aac",
          channels = 6,
          b = "512k",
          samplerate = 48000,
          profile = "aac_low"
        )
      )
  }
