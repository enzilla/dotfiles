-- Learn how to configure Hyprland: https://wiki.hypr.land/Configuring/Start/

-- Omarchy's bootstrap keeps path setup out of this user config.
dofile((os.getenv("OMARCHY_PATH") or "/usr/share/omarchy") .. "/default/hypr/bootstrap.lua")

-- Disable all Omarchy default bindings. Add your own in hypr/bindings.lua.
-- omarchy_default_bindings = false
--
-- Or disable only bindings for Omarchy's preinstalled apps/web apps while
-- keeping core window-manager bindings:
-- omarchy_preinstalled_bindings = false

-- Load Omarchy defaults.
require("default.hypr.omarchy")

-- Put your personal overrides in these files. They're loaded after Omarchy's
-- defaults so package updates can improve the defaults without rewriting your
-- ~/.config/hypr files.
require("hypr.monitors")
require("hypr.input")
require("hypr.bindings")
require("hypr.looknfeel")
require("hypr.autostart")

-- Toggle config flags dynamically.
require("default.hypr.toggles")

-- Add any other personal Hyprland configuration below.
-- o.window("qemu", { workspace = "5" })

-- TailRemote em foco: suspende os atalhos locais, para que cheguem à máquina remota.
-- SUPER + Escape devolve os atalhos locais até a janela perder e recuperar o foco.
hl.define_submap("tailremote", function()
  hl.bind("SUPER + Escape", hl.dsp.submap("reset"))
end)

-- Só age na transição: window.title dispara para qualquer janela e, sem isto,
-- reativaria o submap logo depois do SUPER + Escape.
local tailremote_focused = false

local function update_tailremote()
  local window = hl.get_active_window()
  local focused = window ~= nil and (window.title or ""):find(" · TailRemote", 1, true) ~= nil
  if focused == tailremote_focused then return end
  tailremote_focused = focused

  local current = hl.get_current_submap()
  if focused and current == "" then
    hl.dispatch(hl.dsp.submap("tailremote"))
  elseif not focused and current == "tailremote" then
    hl.dispatch(hl.dsp.submap("reset"))
  end
end

hl.on("window.active", update_tailremote)
hl.on("window.title", update_tailremote)
hl.on("config.reloaded", update_tailremote)
