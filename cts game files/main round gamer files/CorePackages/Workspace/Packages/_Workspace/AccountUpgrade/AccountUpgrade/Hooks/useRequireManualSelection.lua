-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AccountUpgrade.AccountUpgrade.Hooks.useRequireManualSelection
-- Decompile time: 3.24 ms

local Parent = script:FindFirstAncestor("AccountUpgrade").Parent
local useBrowserTrackerExperiment = require(Parent.RoactAppExperiment).useBrowserTrackerExperiment
local AppBtidLayers = require(Parent.ExperimentLayers).AppBtidLayers
local SharedFlags = require(Parent.SharedFlags)
local resolveBirthdaySelectVariant = (require(Parent.AuthSignup)).Util.resolveBirthdaySelectVariant
local GetFFlagSignUpBirthdayPickerRequireManualSelection = SharedFlags.GetFFlagSignUpBirthdayPickerRequireManualSelection
local GetFIntSignUpBirthdayPickerManualSelectVariantOverride = SharedFlags.GetFIntSignUpBirthdayPickerManualSelectVariantOverride

return function()
    -- Line: 17
    -- upvalues: useBrowserTrackerExperiment (val), AppBtidLayers (val), resolveBirthdaySelectVariant (val)
    -- upvalues: GetFFlagSignUpBirthdayPickerRequireManualSelection (val)
    -- upvalues: GetFIntSignUpBirthdayPickerManualSelectVariantOverride (val)
    return resolveBirthdaySelectVariant(
        GetFFlagSignUpBirthdayPickerRequireManualSelection(),
        GetFIntSignUpBirthdayPickerManualSelectVariantOverride(),
        (useBrowserTrackerExperiment(
            {AppBtidLayers.SignupLayer},
            function(a1) -- Line: 23; upvalues: AppBtidLayers (upval)
                local v1 = a1[AppBtidLayers.SignupLayer] or {}
                return {birthdayManualSelectVariant = v1.birthdayManualSelectVariant}
            end,
            false
        )).birthdayManualSelectVariant
    )
end