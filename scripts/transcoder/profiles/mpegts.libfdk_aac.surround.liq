let profiles.mpegts.libfdk_aac.surround =
  {
    hifi =
      %ffmpeg(
        format = "mpegts",
        interleaved = false,
        %audio(
          codec = "libfdk_aac",
          channels = 6,
          b = "192k",
          samplerate = 48000,
          afterburner = 1,
          profile = "aac_he"
        )
      ),
    insane =
      %ffmpeg(
        format = "mpegts",
        interleaved = false,
        %audio(
          codec = "libfdk_aac",
          channels = 6,
          b = "512k",
          samplerate = 48000,
          afterburner = 1,
          profile = "aac_low"
        )
      )
  }
