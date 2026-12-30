let profiles.adts.aac.surround =
  {
    hifi =
      %ffmpeg(
        format = "adts",
        %audio(
          codec = "aac",
          channels = 6,
          b = "192k",
          samplerate = 48000,
          profile = "aac_he"
        )
      ),
    insane =
      %ffmpeg(
        format = "adts",
        %audio(
          codec = "aac",
          channels = 6,
          b = "512k",
          samplerate = 48000,
          profile = "aac_low"
        )
      )
  }
