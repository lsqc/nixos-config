{ pkgs, ... }:

{
  security.pki = {
    certificateFiles = [ "${pkgs.dn42-cacert}/etc/ssl/certs/dn42-ca.crt" ];
  };
}
