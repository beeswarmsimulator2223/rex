-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.InExperienceCloudPlay.InExperienceCloudPlay.showUnsupportedFeatureSnackbar
-- Decompile time: 2.67 ms

local LocalizationService = game:GetService("LocalizationService")
local InExperienceCloudPlay = script:FindFirstAncestor("InExperienceCloudPlay")
local Parent = InExperienceCloudPlay.Parent
local Foundation = require(Parent.Foundation)
local InExperienceLocales = require(Parent.InExperienceLocales)
local TransientUIOverlay = require(Parent.TransientUIOverlay)
local CloudPlayTelemetry = require(InExperienceCloudPlay.CloudPlayTelemetry)
local getCloudClientService = require(InExperienceCloudPlay.getCloudClientService)
local FFlagLuaAppCloudClientRobloxRealityNameParam = require(InExperienceCloudPlay.Flags.FFlagLuaAppCloudClientRobloxRealityNameParam)
local FStringLuaAppCloudClientRobloxRealityName = require(InExperienceCloudPlay.Flags.FStringLuaAppCloudClientRobloxRealityName)
local u39 = game:DefineFastInt("CloudPlayUnsupportedFeatureSnackbarSeconds", 4)
local u40 = {
    Captures = "Feature.CloudClient.Label.CaptureUnavailableCloudPlay",
    SelfView = "Feature.CloudClient.Label.SelfViewUnavailableCloudPlay",
}
local u41 = {
    Captures = "Feature.CloudClient.Label.CaptureUnavailableRobloxReality",
    SelfView = "Feature.CloudClient.Label.SelfViewUnavailableRobloxReality",
}
local u42 = {
    Captures = "Feature.CloudClient.Label.CaptureUnavailableRobloxRealityV2",
    SelfView = "Feature.CloudClient.Label.SelfViewUnavailableRobloxRealityV2",
}
local u43 = {Captures = "capture", SelfView = "self_view"}

return function(a1)
    -- Line: 39
    -- upvalues: getCloudClientService (val), u41 (val), u40 (val), InExperienceLocales (val), LocalizationService (val)
    -- upvalues: TransientUIOverlay (val), FFlagLuaAppCloudClientRobloxRealityNameParam (val), u42 (val)
    -- upvalues: FStringLuaAppCloudClientRobloxRealityName (val), Foundation (val), u39 (val), CloudPlayTelemetry (val)
    -- upvalues: u43 (val)
    -- types: a1: string
    local v1 = getCloudClientService()
    local v2 = if not v1 then u40 else if not v1.IsRobloxRealityEnvironment then u40 else u41
    local v3 = InExperienceLocales.Localization.new(LocalizationService.RobloxLocaleId)
    local displaySnackbar = TransientUIOverlay.displaySnackbar
    local v4 = {kind = "snackbar"}
    local v5 = if not FFlagLuaAppCloudClientRobloxRealityNameParam or v2 ~= u41 then
        v3:Format(v2[a1])
    else
        v3:Format(
            u42[a1],
            {productName = FStringLuaAppCloudClientRobloxRealityName}
        )
    v4.title = v5
    v4.icon = Foundation.Enums.IconName.TriangleExclamation

    displaySnackbar(v4, u39)
    CloudPlayTelemetry.logUnsupportedFeatureShown(u43[a1])
end