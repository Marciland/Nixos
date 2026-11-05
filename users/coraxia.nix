{ pkgs, ... }:

{
  users.users.coraxia = {
    isNormalUser = true;
    description = "Melanie Witoschek";
  };

  home-manager.users.coraxia = {
    home.stateVersion = "25.11";

    dconf.settings = {
      "org/gnome/gnome-session" = {
        logout-prompt = false;
      };

      "org/gnome/shell" = {
        favorite-apps = [
          "firefox.desktop"
          "steam.desktop"
          "discord.desktop"
          "spotify.desktop"
        ];
      };

      "org/gnome/mutter" = {
        dynamic-workspaces = false;
      };

      "org/gnome/desktop/wm/preferences" = {
        num-workspaces = 1;
      };

      "org/gnome/desktop/interface" = {
        enable-hot-corners = false;
        color-scheme = "prefer-dark";
      };

      "org/gnome/settings-daemon/plugins/power" = {
        power-button-action = "interactive";
        sleep-inactive-ac-type = "nothing";
        idle-dim = false;
      };
    };

    home.packages = with pkgs; [
      #
    ];
  };
}
