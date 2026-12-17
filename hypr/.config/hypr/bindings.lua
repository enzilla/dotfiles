-- Keep only your personal keybinding overrides here.
--
-- Na migração 3.8.5 -> 4.0.4 os 23 atalhos do bindings.conf antigo foram
-- conferidos um a um: o Omarchy 4 moveu todos os apps para SUPER+SHIFT+<letra>,
-- liberando SUPER+<letra> para gerenciamento de janela. Optamos por adotar os
-- defaults novos, então nada precisou ser reposto — exceto o abaixo, que o
-- Omarchy 4 não tem.

o.bind("SUPER + CTRL + G", "Google Messages",
  'omarchy-launch-or-focus-webapp "Google Messages" "https://messages.google.com/web/conversations"')

-- Nautilus no lugar do Files (folio) do Omarchy.
o.rebind("SUPER + SHIFT + F", "File manager", o.launch("nautilus --new-window"))
o.rebind("SUPER + ALT + SHIFT + F", "File manager (cwd)", 'uwsm-app -- nautilus --new-window "$(omarchy-cmd-terminal-cwd)"')

-- Navegação estilo vim (as setas continuam valendo).
o.rebind("SUPER + H", "Focus on left window", hl.dsp.focus({ direction = "l" }))
o.rebind("SUPER + J", "Focus on below window", hl.dsp.focus({ direction = "d" }))
o.rebind("SUPER + K", "Focus on above window", hl.dsp.focus({ direction = "u" }))
o.rebind("SUPER + L", "Focus on right window", hl.dsp.focus({ direction = "r" }))
o.rebind("SUPER + SHIFT + H", "Swap window to the left", hl.dsp.window.swap({ direction = "l" }))
o.rebind("SUPER + SHIFT + J", "Swap window down", hl.dsp.window.swap({ direction = "d" }))
o.rebind("SUPER + SHIFT + K", "Swap window up", hl.dsp.window.swap({ direction = "u" }))
o.rebind("SUPER + SHIFT + L", "Swap window to the right", hl.dsp.window.swap({ direction = "r" }))

-- Atalhos do Omarchy que ocupavam J, K e L.
o.rebind("SUPER + SHIFT + V", "Toggle window split", hl.dsp.layout("togglesplit"))
o.rebind("SUPER + SHIFT + R", "Cycle workspace layout", "omarchy-hyprland-workspace-layout-toggle")
hl.unbind("SUPER + ALT + L")
o.rebind("SUPER + SHIFT + ALT + R", "Cycle workspace layout back", "omarchy-hyprland-workspace-layout-toggle back")
o.rebind("SUPER + CTRL + " .. require("default.hypr.keyboard").key("SLASH"), "Keybindings", { menu = "learn.keybindings" })
