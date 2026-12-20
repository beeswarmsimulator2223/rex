-- Script path: game:GetService("CoreGui").RobloxGui.Modules.Settings.Flags.GetFFlagEnableLeaveGameUpsellEntrypoint
-- Decompile time: 0.52 ms

local CorePackages = game:GetService("CorePackages")
local GetFFlagEnableInExpPhoneVoiceUpsellEntrypoints = require(CorePackages.Workspace.Packages.SharedFlags).GetFFlagEnableInExpPhoneVoiceUpsellEntrypoints

game:DefineFastFlag("EnableLeaveGameUpsellEntrypoint", false)

return function() -- Line: 6; upvalues: GetFFlagEnableInExpPhoneVoiceUpsellEntrypoints (val)
    return GetFFlagEnableInExpPhoneVoiceUpsellEntrypoints()
        and game:GetFastFlag("EnableLeaveGameUpsellEntrypoint")
end