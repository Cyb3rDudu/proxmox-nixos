{
  lib,
  stdenv,
  fetchgit,
  perl5,
  pve-update-script,
}:

let
  perlDeps = with perl5.pkgs; [ IOSocketSSL ];
in

perl5.pkgs.toPerlModule (
  stdenv.mkDerivation rec {
    pname = "pve-apiclient";
    version = "3.4.3";

    src = fetchgit {
      url = "git://git.proxmox.com/git/${pname}.git";
      rev = "c202fe1b9dcdd68b7f1701118d1294f8db69c010";
      hash = "sha256-hhAR5WI9lEh23muCgCHaygp/64uO/MnNbTLW4nTW6kM=";
    };

    sourceRoot = "${src.name}/src";

    makeFlags = [
      "PERL5DIR=$(out)/${perl5.libPrefix}/${perl5.version}"
      "DOCDIR=$(out)/share/doc"
    ];

    propagatedBuildInputs = perlDeps;

    passthru.updateScript = pve-update-script {
      extraArgs = [
        "--deb-name"
        "libpve-apiclient-perl"
      ];
    };

    meta = with lib; {
      description = "Perl API client library";
      homepage = "https://git.proxmox.com/?p=pve-apiclient.git";
      license = licenses.agpl3Plus;
      maintainers = with maintainers; [
        camillemndn
        julienmalka
      ];
      platforms = platforms.linux;
    };
  }
)
