{
  flake.nixosModules'.base =
    {
      inputs,
      lib,
      self,
      ...
    }:
    {
      nix =
        let
          inherit (lib)
            attrValues
            concat
            isAttrs
            isString
            mapAttrs
            mkMerge
            pipe
            toList
            ;
        in
        {
          extraOptions = ''
            keep-derivations = true
          '';

          registry =
            pipe
              [
                "__functor"
                "_meta"
                "_patched"
                "self"
              ]
              [
                (removeAttrs inputs)
                (mapAttrs (
                  name: input: {
                    ${if isAttrs input && input ? _type && input._type == "flake" then name else null} = {
                      flake = input;
                    };

                    ${if isString input then name else null} = {
                      exact = true;

                      to = {
                        path = input;

                        type = "path";
                      };
                    };
                  }
                ))
                attrValues
                toList
                (concat [
                  {
                    nixpkgs-git = {
                      from = {
                        id = "nixpkgs-flake";

                        type = "indirect";
                      };

                      to = {
                        owner = "NixOS";

                        ref = "nixpkgs-unstable";

                        repo = "nixpkgs";

                        type = "github";
                      };
                    };

                    system = {
                      flake = self;
                    };
                  }
                ])
                mkMerge
              ];

          settings.experimental-features = [
            "flakes"
            "nix-command"
          ];
        };
    };
}
