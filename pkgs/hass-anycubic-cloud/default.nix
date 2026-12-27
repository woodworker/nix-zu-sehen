{ lib, fetchFromGitHub, buildHomeAssistantComponent, home-assistant }:

buildHomeAssistantComponent rec {
  owner = "ljschmitt";
  domain = "anycubic_ha_integration";
  version = "0.5.6";

  src = fetchFromGitHub {
    owner = "ljschmitt";
    repo = "hass-anycubic_cloud_v3";
    rev = "v${version}";
    sha256 = "sha256-t5NLVK/WScKaVrPtu8jko5bJK6gCe0KiKA9Va8YNUIA=";
  };

  dependencies = with home-assistant.python3Packages; [
    paho-mqtt
  ];

  meta = with lib; {
    changelog = "https://github.com/ljschmitt/hass-anycubic_cloud_v3/releases/tag/v${version}";
    description = "Anycubic Cloud integration for Home Assistant";
    homepage = "https://github.com/ljschmitt/hass-anycubic_cloud_v3";
    license = licenses.gpl3Only;
    maintainers = [
      { name = "Martin Holzhauer"; email = "martin@holzhauer.eu"; }
    ];
  };
}
