# Outputs

# HLS Output
if
  hls_outputs(profiles) != []
then
%include "outputs/hls.liq"
  mk_hls_output(hls_outputs(profiles), radio_prod)
end

# Icecast Output
if
  icecast_outputs(profiles) != []
then
%include "outputs/icecast.liq"
  mk_icecast_outputs(icecast_outputs(profiles), radio_prod)
end
