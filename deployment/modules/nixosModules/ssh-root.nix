{ ... }: {
  flake.nixosModules.ssh-root = { ... }: {
    services.openssh = {
      enable = true;
      settings.PasswordAuthentication = false;
    };

    users.users.root.openssh.authorizedKeys.keys = [
      "ssh-ed25519 AAAAC3NzaC1lZDI1NTE5AAAAIMgObllVrCRrRqDr4aYEowxJ+g8bGBn4YY9ePwwKi9BZ" # Bootstrap key
    ];
  };
}
