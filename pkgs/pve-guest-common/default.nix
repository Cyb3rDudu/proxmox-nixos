{
  lib,
  stdenv,
  fetchgit,
  perl5,
  pve-update-script,
}:

perl5.pkgs.toPerlModule (
  stdenv.mkDerivation rec {
    pname = "pve-guest-common";
    version = "6.0.15";

    src = fetchgit {
      url = "git://git.proxmox.com/git/${pname}.git";
      rev = "17c2695a747051d10641392c3608046046197d13";
      hash = "sha256-upnieeehOJS5i7wvQHc9Jaxz1d05tSwcT7Gx7CQxqkU=";
    };

    sourceRoot = "${src.name}/src";

    makeFlags = [
      "PERL5DIR=$(out)/${perl5.libPrefix}/${perl5.version}"
      "DOCDIR=$(out)/share/doc/${pname}"
    ];

    passthru.updateScript = pve-update-script {
      extraArgs = [
        "--deb-name"
        "libpve-guest-common-perl"
        "--use-git-log"
      ];
    };

    meta = with lib; {
      description = "Proxmox VE guest-related modules";
      homepage = "https://git.proxmox.com/?p=pve-guest-common.git";
      license = with licenses; [ ];
      maintainers = with maintainers; [
        camillemndn
        julienmalka
      ];
      platforms = platforms.linux;
    };
  }
)
