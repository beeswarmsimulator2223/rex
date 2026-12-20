-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.SharedFlags.SharedFlags.GetFFlagNotificationModalSetMenuIsOpen
-- Decompile time: 1.56 ms

local GetFFlagPackagifySettingsShowSignal = require(script.Parent.GetFFlagPackagifySettingsShowSignal)
game:DefineFastFlag("NotificationModalSetMenuIsOpen", false)

return function() -- Line: 5; upvalues: GetFFlagPackagifySettingsShowSignal (val)
    return GetFFlagPackagifySettingsShowSignal() and game:GetFastFlag("NotificationModalSetMenuIsOpen")
end