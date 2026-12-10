{ lib, ... }:
let
  diskoConfig = lib.recursiveUpdate (import ../../disko.nix) {
    disko.devices.zpool."zroot".rootFsOptions.normalization = "formD";
  };
in
{
  inherit diskoConfig;
  newConfig = { };

  extraTestScript = ''
    assert_zfs_property("zroot", "normalization", "formD")
    machine.fail("journalctl -b -u disko-zfs.service | grep 'cannot set property'")
  '';
}
