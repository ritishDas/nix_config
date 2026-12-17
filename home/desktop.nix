{ ... }:

let
  mkWebApp = name: url: icon: {
    inherit name icon;
    exec = "google-chrome --app=${url}";
    categories = [
      "Network"
      "WebBrowser"
    ];
  };
in
{
  xdg.desktopEntries = {
    element = mkWebApp "Element" "https://app.element.io/" "element";
    open-x = mkWebApp "X" "https://x.com" "X";
    open-github = mkWebApp "GitHub" "https://github.com" "github";
    open-gemini = mkWebApp "Gemini" "https://gemini.google.com/" "youtube";
    open-gpt = mkWebApp "ChatGPT" "https://chatgpt.com/" "youtube";
    whatsapp = mkWebApp "Whatsapp" "https://web.whatsapp.com/" "whatsapp";
    discord = mkWebApp "Discord" "https://discord.com/app" "discord";
    project = {
      name = "Project";
      exec = "/home/ritish/project.sh";
      terminal = false;
      mimeType = [ "application/pdf" ];
    };
  };
}
