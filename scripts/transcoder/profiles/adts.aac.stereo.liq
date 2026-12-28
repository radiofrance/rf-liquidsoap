let profiles.adts.aac.stereo =
  {
    lofi =
      %ffmpeg(
        format = "adts",
        %audio(
          codec = "aac",
          channels = 2,
          b = "32k",
          samplerate = 48000,
          profile = "aac_low"
        )
      ),
    midfi =
      %ffmpeg(
        format = "adts",
        %audio(
          codec = "aac",
          channels = 2,
          b = "96k",
          samplerate = 48000,
          profile = "aac_low"
        )
      ),
    hifi =
      %ffmpeg(
        format = "adts",
        %audio(
          codec = "aac",
          channels = 2,
          b = "192k",
          samplerate = 48000,
          profile = "aac_low"
        )
      ),
    insane =
      %ffmpeg(
        format = "adts",
        %audio(
          codec = "aac",
          channels = 2,
          b = "320k",
          samplerate = 48000,
          profile = "aac_low"
        )
      )
  }
