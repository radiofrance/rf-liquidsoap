# Icecast output

def mk_output(s, file_extension, quality, enc) =
  # Wrap the source in a buffer to avoid blocking the whole
  # streaming thread when icecast is down
  s = buffer(s)

  # Assign a unique id to the new clock
  icecast_id = "icecast_#{quality}#{file_extension}"
  clock(s.clock).id := icecast_id

  output.icecast(
    id=icecast_id,
    fallible=true,
    host=icecast_host,
    port=icecast_port,
    icy_metadata=[],
    send_icy_metadata=false,
    password=icecast_password,
    mount="#{radio_name}-#{quality}#{file_extension}",
    enc,
    s
  )
end

def mk_icecast_outputs(outputs, s) =
  list.iter(
    fun ((extension, quality, enc)) ->
      mk_output(s, ".#{extension}", quality, enc),
    outputs
  )
end
