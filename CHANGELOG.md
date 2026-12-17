# CHANGELOG.md

## [3.0.0](https://github.com/radiofrance/rf-liquidsoap/compare/v2.13.0...v3.0.0) (2026-12-17)


### ⚠ BREAKING CHANGES

* **streamer:** a streamer config defines replaygain_enabled and replaygain_target_lufs.
* **transcoder:** a radio config of the transcoder defines audio_channels.

### Features

* **streamer:** apply the replaygain tags of the files ([ee2babf](https://github.com/radiofrance/rf-liquidsoap/commit/ee2babf147274a8211eb50ed4bd201100e99cd94))
* **transcoder:** alert when liquidsoap stops answering scrapes ([2d64def](https://github.com/radiofrance/rf-liquidsoap/commit/2d64def5f94e23db1b8b7bbeb1b5861b431173f3))
* **transcoder:** export the ticks of the main clock ([a91bf81](https://github.com/radiofrance/rf-liquidsoap/commit/a91bf8124c9aca03c9a1ef8d901712377198c511))


### Bug Fixes

* **ci:** parse the breaking change marker in commitlint ([2bada02](https://github.com/radiofrance/rf-liquidsoap/commit/2bada02f76dab6ce0f3c8a34b35f03a64df9bdea))
* **streamer:** read the playlist as m3u ([28794c1](https://github.com/radiofrance/rf-liquidsoap/commit/28794c11e13bd8c0a6479f6eb75be951049624f3))
* **transcoder:** restore the default non-blocking queues ([8afe20c](https://github.com/radiofrance/rf-liquidsoap/commit/8afe20cd62878b1d4c3d8166441d722dd7711c6d))
* **transcoder:** set the default channels from the radio config ([6cfb9d6](https://github.com/radiofrance/rf-liquidsoap/commit/6cfb9d67549894ff2fee0c40b42eaf395d5c507c))

## [2.13.0](https://github.com/radiofrance/rf-liquidsoap/compare/v2.12.0...v2.13.0) (2026-10-22)


### Features

* **ci:** add sha256 checksum in each release ([28b4c16](https://github.com/radiofrance/rf-liquidsoap/commit/28b4c165cf977529cf4b98f0ae0d2dc1aec461d1))

## [2.12.0](https://github.com/radiofrance/rf-liquidsoap/compare/v2.11.0...v2.12.0) (2026-10-22)


### Features

* **renovate:** import common configuration elements from our main template ([14d880a](https://github.com/radiofrance/rf-liquidsoap/commit/14d880a6dcd16f1b1d148b7774510ff3f1261bb5))
* **transcoder:** add http/icecast relay input ([15db241](https://github.com/radiofrance/rf-liquidsoap/commit/15db24115b36c79fb39c1af22753f0518e332f40))
* **transcoder:** add icecast input (harbor input) ([a14bdee](https://github.com/radiofrance/rf-liquidsoap/commit/a14bdee5084c9f8796a2b14606032188e74ba93f))

## [2.11.0](https://github.com/radiofrance/rf-liquidsoap/compare/v2.10.0...v2.11.0) (2026-10-12)


### Features

* **CI:** add new commitlint job ([e34c8a4](https://github.com/radiofrance/rf-liquidsoap/commit/e34c8a44aedeeb29c45d2d062ea276307aa3032d))
* **CI:** add new commitlint job ([7a9e795](https://github.com/radiofrance/rf-liquidsoap/commit/7a9e795b3ed2692ec66355a8368cbf83be7e81cf))
* **CI:** add PR pre-release artifacts ([dd5ac6b](https://github.com/radiofrance/rf-liquidsoap/commit/dd5ac6b6b75dd3c330340d970c03d0da742dc1b8))
* **CI:** add PR pre-release artifacts ([abc88a4](https://github.com/radiofrance/rf-liquidsoap/commit/abc88a47dc3426d571ac50bb453c3d33e51efc76))
* **CI:** add yamllint ([f333753](https://github.com/radiofrance/rf-liquidsoap/commit/f33375393668cddc1e8f9c5c1bb87d344524bd49))
* **CI:** add yamllint ([a45b51f](https://github.com/radiofrance/rf-liquidsoap/commit/a45b51fc724dc4974a418aa882cd2c6f1d75711d))
* **CI:** improve the release workflow ([951266f](https://github.com/radiofrance/rf-liquidsoap/commit/951266f68eed21074957be7ce82ef25c1fa34a11))
* **ci:** use npm ci instead of manual dependencies management in github action ([ce3506f](https://github.com/radiofrance/rf-liquidsoap/commit/ce3506f18dbd3b79fdeafd065ebb223fd694196c))
* **ci:** use npm commands to run validation scripts in github action ([ed9ed01](https://github.com/radiofrance/rf-liquidsoap/commit/ed9ed0183380f6fa70cb7fc605351ebb76aff8d7))


### Bug Fixes

* **ci:** ignore formatting errors in generated CHANGELOG.md file ([bd7d377](https://github.com/radiofrance/rf-liquidsoap/commit/bd7d377e53ac6e15cdc5681c12138a4d9203f59c))
* **surround:** make mystreamersurround 6-channel output ([9e721a1](https://github.com/radiofrance/rf-liquidsoap/commit/9e721a1beb452465d0715aa03e803f4677e6a526))
* use liquidsoap-prettier v1.8.3 to format files ([f753e28](https://github.com/radiofrance/rf-liquidsoap/commit/f753e281bdb25bcae8b23716946e032b3b86f355))
* use liquidsoap-prettier v1.8.3 to format files ([a88556c](https://github.com/radiofrance/rf-liquidsoap/commit/a88556ce775d978fc40305c332924a54bd8fb533))

### [2.10.0](https://www.github.com/radiofrance/rf-liquidsoap/compare/v2.0.9...v2.10.0) (2026-02-17)

- chore(deps): update actions/checkout action to v5
- test: add commitlintrc
- feat(transcoder): remove non-existent channel_layout setting for 5.1
- chore(liquidsoap): bump liquidsoap version to stable v2.4.2
- feat(Makefile): add liquidsoap-prettier in makefile

### [2.0.9](https://www.github.com/radiofrance/rf-liquidsoap/compare/v2.0.6...v2.0.9) (2025-09-30)

- bump(config): migrate config renovate.json
- chore(deps): pin savonet/liquidsoap docker tag to a546c25
- Change ffmpeg image
- Add dashboard with cpu usage per thread
- clean: reindent docker-compose
- Assign named clocks
- fix: remove a typo in the Makefile
- Drop use of latency metrics
- Use only one queue
- fix(settings): keep one fast queue to protect clocked threads
- Set interleaved to false
- feat(liquidsoap): upgrade liquidsoap to fix segfaults and memleaks
- Cleanup top-level variable overrides
- Use docker-compose image for tests
- Updates for 2.4.x APIs

### [2.0.6](https://www.github.com/radiofrance/rf-liquidsoap/compare/v2.0.2...v2.0.6) (2025-05-27)

- bump(config): migrate renovate config
- chore(deps): pin savonet/liquidsoap docker tag to a546c25
- Change ffmpeg image
- Add dashboard with cpu usage per thread
- Assign named clocks
- Drop use of latency metrics
- Use only one queue
- fix(settings): keep one fast queue to protect clocked threads
- Set interleaved to false
- feat(liquidsoap): upgrade liquidsoap to fix segfaults and memleaks

### [2.0.2](https://www.github.com/radiofrance/rf-liquidsoap/compare/v2.0.1...v2.0.2) (2024-03-12)

Features:

- upgrade liquidsoap to v2.2.4. Includes a memory leak fix on srt sources

Breaking changes:

- rename fdkaac profile to libfkd_aac to match real codec names

Bugfix :

- replace `aac_he` profile with `aac_low` for default aac codec since he_aac
  isn't supported
- fix fdkaac profiles names to match real codec names

### [2.0.1](https://www.github.com/radiofrance/rf-liquidsoap/compare/v2.0.0...v2.0.1) (2024-01-08)

Features:

- upgrade liquidsoap to v2.2.3

## 2.0.0 (2023-11-06)

Features:

- split scripts for different liquidsoap usages, transcoder (to produce a radio
  stream) and streamer (to send audio to a transcoder with SRT, and serve
  playlists or network sources - WIP).
- add surround profiles for 5.1 streaming.
- add insane AAC quality profile (aac/fdk_aac lc 320kbps).
- support disabling HLS or Icecast outputs completely (removing all qualities).
- remove test file and use example configs by default for tests.
- upgrade liquidsoap to v2.2.2
- add new srtcaller containers in docker-compose.yml, one to stream local files
  with ffmpeg, another one to stream a local playlist with liquidsoap and a m3u
  file.

Breaking changes:

- some variables have been renamed in the configuration file.
- a new function must be declared in the configuration file to select a channel
  layout (stereo or surround).
- scripts paths have changed, be careful if you use the scripts folder directly.
