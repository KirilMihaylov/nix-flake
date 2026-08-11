{
  pkgs,
  ...
}:
let
  inherit (pkgs) alacritty;
in
{
  host.terminal = alacritty;
}
