-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.IdentityVerification.IdentityVerification.Utils.buildAgeVerificationFeatureRestrictionOverrides
-- Decompile time: 0.66 ms

local LocalizationService = game:GetService("LocalizationService")
local Parent = script:FindFirstAncestor("IdentityVerification").Parent
local Localization = require(Parent.RobloxAppLocales).Localization

require(Parent.UniversalFeatureRestrictions)

return function() -- Line: 24; upvalues: Localization (val), LocalizationService (val)
    local v1 = Localization.new(LocalizationService.RobloxLocaleId)
    return {
        titleOverride = v1:Format("Feature.UniversalFeatureRestrictions.AbuseVector.AgeVerification.DialogTitle.Suspended"),
        bodyOverride = v1:Format("Feature.UniversalFeatureRestrictions.AbuseVector.AgeVerification.DialogBody.Suspended"),
    }
end