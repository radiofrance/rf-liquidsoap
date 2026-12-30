let profiles.adts.libfdk_aac.surround =
  {
    hifi =
      %ffmpeg(
        format = "adts",
        %audio(
          codec = "libfdk_aac",
          channels = 6,
          b = "192k",
          samplerate = 48000,
          afterburner = 1,
          eld_sbr = 0,
          profile = "aac_he"
        )
      ),
    insane =
      %ffmpeg(
        format = "adts",
        %audio(
          codec = "libfdk_aac",
          channels = 6,
          b = "512k",
          samplerate = 48000,
          afterburner = 1,
          eld_sbr = 0,
          profile = "aac_low"
        )
      )
  }
