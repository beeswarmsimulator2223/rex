-- Script path: game:GetService("CoreGui").RobloxGui.Modules.Experiment.GetCoreScriptsLayers
-- Decompile time: 3.61 ms

local CorePackages = game:GetService("CorePackages")
local FStringSocialCaptureIXPLayer = require(CorePackages.Workspace.Packages.SharedFlags).FStringSocialCaptureIXPLayer
local FStringSocialCaptureTakenIXPLayer = require(CorePackages.Workspace.Packages.SharedFlags).FStringSocialCaptureTakenIXPLayer

require(script.Parent.Parent.Flags.GetFFlagEnableNewInviteMenuIXP)

local GetFStringLargerRobuxUpsellIxpLayer = require(CorePackages.Workspace.Packages.SharedFlags).GetFStringLargerRobuxUpsellIxpLayer
local GetFStringLuaAppExperienceMenuLayer = require(CorePackages.Workspace.Packages.SharedFlags).GetFStringLuaAppExperienceMenuLayer
local GetFStringLuaAppConsoleExperienceMenuLayer = require(script.Parent.Parent.Flags.GetFStringLuaAppConsoleExperienceMenuLayer)
local GetFFlagReportAnythingAnnotationIXP = require(CorePackages.Workspace.Packages.SharedFlags).GetFFlagReportAnythingAnnotationIXP
local GetFStringReportAnythingAnnotationIXPLayerName = require(CorePackages.Workspace.Packages.SharedFlags).GetFStringReportAnythingAnnotationIXPLayerName
local GetFStringChatTranslationLayerName = require(script.Parent.Parent.Flags.GetFStringChatTranslationLayerName)
local GetFFlagChatTranslationSettingEnabled = require(script.Parent.Parent.Flags.GetFFlagChatTranslationSettingEnabled)
local GetFFlagVoiceUserAgencyEnableIXP = require(script.Parent.Parent.Flags.GetFFlagVoiceUserAgencyEnableIXP)
local GetFStringVoiceUserAgencyIXPLayerName = require(script.Parent.Parent.Flags.GetFStringVoiceUserAgencyIXPLayerName)
local getFStringDesktopToastNotificationLayer = require(CorePackages.Workspace.Packages.SharedFlags).getFStringDesktopToastNotificationLayer
local GetFFlagUXForCameraPerformanceIXPEnabled = require(script.Parent.Parent.Flags.GetFFlagUXForCameraPerformanceIXPEnabled)
local GetFStringUXForCameraPerformanceIXPLayerName = require(script.Parent.Parent.Flags.GetFStringUXForCameraPerformanceIXPLayerName)
local GetFStringVoiceExposureIXPLayerName = require(script.Parent.Parent.Flags.GetFStringVoiceExposureIXPLayerName)
local GetFStringAndroidPhoneVerificationLayer = require(CorePackages.Workspace.Packages.SharedFlags).GetFStringAndroidPhoneVerificationLayer
local GetFStringIOSPhoneVerificationLayer = require(CorePackages.Workspace.Packages.SharedFlags).GetFStringIOSPhoneVerificationLayer
local GetFFlagEnableAppChatInExperience = require(CorePackages.Workspace.Packages.SharedFlags).GetFFlagEnableAppChatInExperience
local getFStringAppChatInExperienceIXPLayer = require(CorePackages.Workspace.Packages.SharedFlags).getFStringAppChatInExperienceIXPLayer
local FStringReportMenuIXPLayer = require(CorePackages.Workspace.Packages.SharedFlags).FStringReportMenuIXPLayer
local FStringReportingIXPLayer = require(CorePackages.Workspace.Packages.SharedFlags).FStringReportingIXPLayer
local FFlagEnableShopExposureLogging = require(CorePackages.Workspace.Packages.InExperienceShop.FFlagEnableShopExposureLogging)
local FStringExperienceShopLayer1 = require(CorePackages.Workspace.Packages.InExperienceShop.FStringExperienceShopLayer1)
local FStringExperienceShopLayer2 = require(CorePackages.Workspace.Packages.InExperienceShop.FStringExperienceShopLayer2)

return function()
    -- Line: 44
    -- upvalues: getFStringDesktopToastNotificationLayer (val), FStringReportMenuIXPLayer (val)
    -- upvalues: FStringReportingIXPLayer (val), FStringSocialCaptureIXPLayer (val)
    -- upvalues: FStringSocialCaptureTakenIXPLayer (val), GetFStringLuaAppExperienceMenuLayer (val)
    -- upvalues: GetFStringLuaAppConsoleExperienceMenuLayer (val), GetFStringLargerRobuxUpsellIxpLayer (val)
    -- upvalues: GetFFlagReportAnythingAnnotationIXP (val), GetFStringReportAnythingAnnotationIXPLayerName (val)
    -- upvalues: GetFFlagChatTranslationSettingEnabled (val), GetFStringChatTranslationLayerName (val)
    -- upvalues: GetFFlagVoiceUserAgencyEnableIXP (val), GetFStringVoiceUserAgencyIXPLayerName (val)
    -- upvalues: GetFFlagUXForCameraPerformanceIXPEnabled (val), GetFStringUXForCameraPerformanceIXPLayerName (val)
    -- upvalues: GetFStringVoiceExposureIXPLayerName (val), GetFStringAndroidPhoneVerificationLayer (val)
    -- upvalues: GetFStringIOSPhoneVerificationLayer (val), GetFFlagEnableAppChatInExperience (val)
    -- upvalues: getFStringAppChatInExperienceIXPLayer (val), FFlagEnableShopExposureLogging (val)
    -- upvalues: FStringExperienceShopLayer1 (val), FStringExperienceShopLayer2 (val)
    local v1 = {
        "AbuseReports",
        getFStringDesktopToastNotificationLayer(),
        FStringReportMenuIXPLayer,
        FStringReportingIXPLayer,
        FStringSocialCaptureIXPLayer,
        FStringSocialCaptureTakenIXPLayer,
    }
    table.insert(v1, (GetFStringLuaAppExperienceMenuLayer()))
    table.insert(v1, (GetFStringLuaAppConsoleExperienceMenuLayer()))

    if GetFStringLargerRobuxUpsellIxpLayer() then
        table.insert(v1, (GetFStringLargerRobuxUpsellIxpLayer()))
    end

    if GetFFlagReportAnythingAnnotationIXP() then
        table.insert(v1, (GetFStringReportAnythingAnnotationIXPLayerName()))
    end

    if GetFFlagChatTranslationSettingEnabled() and #GetFStringChatTranslationLayerName() > 0 then
        table.insert(v1, (GetFStringChatTranslationLayerName()))
    end

    if GetFFlagVoiceUserAgencyEnableIXP() then
        table.insert(v1, (GetFStringVoiceUserAgencyIXPLayerName()))
    end

    if GetFFlagUXForCameraPerformanceIXPEnabled() then
        table.insert(v1, (GetFStringUXForCameraPerformanceIXPLayerName()))
    end

    table.insert(v1, (GetFStringVoiceExposureIXPLayerName()))

    if GetFStringAndroidPhoneVerificationLayer() then
        table.insert(v1, (GetFStringAndroidPhoneVerificationLayer()))
    end

    if GetFStringIOSPhoneVerificationLayer() then
        table.insert(v1, (GetFStringIOSPhoneVerificationLayer()))
    end

    if GetFFlagEnableAppChatInExperience() then
        table.insert(v1, (getFStringAppChatInExperienceIXPLayer()))
    end

    if FFlagEnableShopExposureLogging then
        table.insert(v1, FStringExperienceShopLayer1)
        table.insert(v1, FStringExperienceShopLayer2)
    end

    return v1
end