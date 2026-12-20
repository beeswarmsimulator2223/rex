-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.ServerTriggeredModals.ServerTriggeredModals.SduiV2.isPinShortcutAvailable
-- Decompile time: 0.53 ms

local Parent = (script:FindFirstAncestor("ServerTriggeredModals")).Parent
local SduiCapabilities = require(Parent.SduiSharedUtilities).SduiCapabilities

return function() -- Line: 8; upvalues: SduiCapabilities (val)
    return SduiCapabilities.isEnabled("CAPABILITY_SUPPORTS_PIN_SHORTCUT_ACTION")
end