# Encoding profiles, one file per profile in profiles/.
#
# A profile is named <container>.<codec>.<channel layout> and defines an encoder
# for each of its qualities (lofi, midfi, hifi, insane). hls_outputs and
# icecast_outputs of the radio config pick them by name, for example
# profiles.mpegts.libfdk_aac.stereo.hifi: a missing profile or quality fails at
# startup, and with liquidsoap -c.
let profiles =
  {
    adts = {aac = (), libfdk_aac = ()},
    mp3 = {libmp3lame = ()},
    mpegts = {aac = (), libfdk_aac = ()}
  }

%include "profiles/adts.aac.stereo.liq"
%include "profiles/adts.aac.surround.liq"
%include "profiles/adts.libfdk_aac.stereo.liq"
%include "profiles/adts.libfdk_aac.surround.liq"
%include "profiles/mp3.libmp3lame.stereo.liq"
%include "profiles/mpegts.aac.stereo.liq"
%include "profiles/mpegts.aac.surround.liq"
%include "profiles/mpegts.libfdk_aac.stereo.liq"
%include "profiles/mpegts.libfdk_aac.surround.liq"
