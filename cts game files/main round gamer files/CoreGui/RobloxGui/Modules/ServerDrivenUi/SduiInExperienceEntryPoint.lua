-- Script path: game:GetService("CoreGui").RobloxGui.Modules.ServerDrivenUi.SduiInExperienceEntryPoint
-- Decompile time: 4.58 ms

local CorePackages = game:GetService("CorePackages")
local LocalizationService = game:GetService("LocalizationService")
local React = require(CorePackages.Packages.React)
local Foundation = require(CorePackages.Packages.Foundation)
local isTenFootInterface = require(CorePackages.Workspace.Packages.AppCommonLib).isTenFootInterface
local Localization = require(CorePackages.Workspace.Packages.InExperienceLocales).Localization
local LocalizationProvider = require(CorePackages.Workspace.Packages.Localization).LocalizationProvider
local SduiFeatureEntryPoint = require(CorePackages.Workspace.Packages.SduiSharedUtilities).SduiFeatureEntryPoint
local UniversalAppPolicy = require(CorePackages.Workspace.Packages.UniversalAppPolicy)
local SduiInExperienceHost = require(script.Parent.SduiInExperienceHost)
local u52 = nil

local function getLocalization() -- Line: 42; upvalues: u52 (ref), Localization (val), LocalizationService (val)
    if u52 == nil then
        u52 = Localization.new(LocalizationService.RobloxLocaleId)
    end

    return u52
end

local function getDefaultDevice() -- Line: 50; upvalues: isTenFootInterface (val), Foundation (val)
    if isTenFootInterface() then
        return Foundation.Enums.Device.Console
    end

    return Foundation.Enums.Device.Desktop
end

local function wrapProvider(a1, a2, a3) -- Line: 54; upvalues: React (val); types: a2: table
    return React.createElement(
        a1,
        a2,
        {Child = a3}
    )
end

return (React.memo(
    (React.forwardRef(function(a1, a2)
        -- Line: 63
        -- upvalues: React (val), SduiFeatureEntryPoint (val), UniversalAppPolicy (val), SduiInExperienceHost (val)
        -- upvalues: LocalizationProvider (val), u52 (ref), Localization (val), LocalizationService (val)
        -- upvalues: Foundation (val), isTenFootInterface (val)
        -- types: a1: table
        local v1 = React.createElement(
            SduiFeatureEntryPoint,
            {
                configKey = a1.configKey,
                identifier = a1.identifier,
                appPage = a1.surfaceKey,
                routeName = a1.routeName,
                additionalAnalyticsData = a1.additionalAnalyticsData,
                loadTimer = a1.loadTimer,
                onRetry = a1.onRetry,
                errorSlot = a1.errorSlot,
                loadingSlot = a1.loadingSlot,
                shouldDisplayLoading = a1.shouldDisplayLoading,
                shouldDisplayError = a1.shouldDisplayError,
                onAbsoluteSizeChange = a1.onAbsoluteSizeChange,
                extraLocalProps = a1.extraLocalProps,
                LayoutOrder = a1.LayoutOrder,
                Size = a1.Size,
                AutomaticSize = a1.AutomaticSize,
                Position = a1.Position,
                ref = a2,
            }
        )

        if not a1.disableAppPolicyProvider then
            v1 = React.createElement(
                UniversalAppPolicy.RoactAppPolicy.Provider,
                {policy = {UniversalAppPolicy.AppFeaturePolicies}},
                {Child = v1}
            )
        end

        local v2 = {surfaceKey = a1.surfaceKey}
        v1 = React.createElement(
            SduiInExperienceHost,
            v2,
            {Child = v1}
        )

        if not a1.disableLocalizationProvider then
            v2 = {}

            if u52 == nil then
                u52 = Localization.new(LocalizationService.RobloxLocaleId)
            end

            v2.localization = u52
            v1 = React.createElement(
                LocalizationProvider,
                v2,
                {Child = v1}
            )
        end

        if not a1.disableFoundationProvider then
            local FoundationProvider = Foundation.FoundationProvider
            v2 = {}
            local colorMode = a1.colorMode or Foundation.Enums.ColorMode.Dark
            v2.colorMode = colorMode
            local device = a1.device
                or (if not isTenFootInterface() then
                    Foundation.Enums.Device.Desktop
                else
                    Foundation.Enums.Device.Console)
            v2.device = device
            v1 = React.createElement(
                FoundationProvider,
                v2,
                {Child = v1}
            )
        end

        return v1
    end))
))