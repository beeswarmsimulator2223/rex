-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.ServerTriggeredModals.ServerTriggeredModals.SduiV2.getHomepagePromptsClientAttributes
-- Decompile time: 10.13 ms

local AppStorageService = game:GetService("AppStorageService")
local ServerTriggeredModals = script:FindFirstAncestor("ServerTriggeredModals")
local Parent = ServerTriggeredModals.Parent
local SharedFlags = require(Parent.SharedFlags)
local FFlagEdpGameLeavePromptsHandlerEnabled = SharedFlags.FFlagEdpGameLeavePromptsHandlerEnabled
local FFlagSplitPaneEducationalTour = SharedFlags.FFlagSplitPaneEducationalTour
local FFlagPlusUpsellSheetHomePrompt = require(ServerTriggeredModals.Flags.FFlagPlusUpsellSheetHomePrompt)
local FFlagTTOnboardingSheet = require(Parent.RobloxSubscriptionPurchaseApp).Flags.FFlagTTOnboardingSheet
local FFlagAppThemeChristmas2026 = require(Parent.SharedFlags.FFlagAppThemeChristmas2026)
local FFlagAppThemeChristmas2026ForAll = require(Parent.SharedFlags.FFlagAppThemeChristmas2026ForAll)
local FFlagUIScaleDiscoveryEducation = SharedFlags.FFlagUIScaleDiscoveryEducation
local Promise = require(Parent.Promise)
local NotificationsUpsell = require(Parent.NotificationsUpsell)
local React = require(Parent.React)
local RobloxAppEnums = require(Parent.RobloxAppEnums)
local useSelector = require(Parent.RoactUtils).Hooks.RoactRodux.useSelector
local useLocalUserId = require(Parent.RobloxAppHooks).useLocalUserId
local getAppFeaturePolicies = require(Parent.UniversalAppPolicy).getAppFeaturePolicies
local PromptsEntryPoint = require(script.Parent.PromptsEntryPoint)
local AppPage = RobloxAppEnums.AppPage
local u71 = game:DefineFastInt("PushNotificationsUpsellPromptsClientAttributesTimeoutMs", 1000)
local u72 = nil
local u73 = 0

local function homePageSessionOrdinalFor(a1) -- Line: 50; upvalues: u72 (ref), u73 (ref); types: a1: number?
    if a1 ~= nil and a1 ~= u72 then
        u72 = a1
        u73 = u73 + 1
    end

    return u73
end

local function readStoredNumber(a1) -- Line: 59; upvalues: AppStorageService (val); types: a1: string
    local success, err = pcall(AppStorageService.GetItem, AppStorageService, a1)

    if not success then
        return false, -1
    end

    return true, tonumber(err) or 0
end

local function getUIScaleSavedHundredths() -- Line: 70; upvalues: Parent (val), SharedFlags (val)
    if require(Parent.AppCommonLib).isTenFootInterface()
        and SharedFlags.FFlagUnifyConsoleSettingsPage
        and SharedFlags.FFlagUIScaleEngineOptions then
        local v1 = require(Parent.Responsive).UIScaleOptions.get(game:GetService("GuiService"))

        if v1 == nil then
            return nil
        end

        return (tostring(v1.savedHundredths))
    end

    return nil
end

local function getExistingHomepageClientAttributes()
    -- Line: 88
    -- upvalues: FFlagSplitPaneEducationalTour (val), Parent (val), FFlagPlusUpsellSheetHomePrompt (val)
    -- upvalues: FFlagTTOnboardingSheet (val), getAppFeaturePolicies (val), FFlagUIScaleDiscoveryEducation (val)
    -- upvalues: getUIScaleSavedHundredths (val), AppStorageService (val), FFlagAppThemeChristmas2026 (val)
    -- upvalues: FFlagAppThemeChristmas2026ForAll (val)
    local v1 = {}

    if FFlagSplitPaneEducationalTour and require(Parent.SplitPane).isSplitPaneTourSupported() then
        v1.isSplitPaneTourSupported = "true"
    end

    if FFlagPlusUpsellSheetHomePrompt
        and FFlagTTOnboardingSheet
        and not getAppFeaturePolicies().getDisableBlackbirdEntrypoints() then
        v1.isPlusUpsellSheetPromptSupported = "true"
    end

    if FFlagUIScaleDiscoveryEducation then
        local v2 = getUIScaleSavedHundredths()

        if v2 ~= nil then
            v1.uiScaleSavedHundredths = v2
        end
    end

    local success, err = pcall(AppStorageService.GetItem, AppStorageService, "KidsAccountHasResetToDefaultTheme")

    if success and typeof(err) == "string" and err ~= "" then
        v1.KidsAccountHasResetToDefaultTheme = err
    end

    v1.applicablePlusThemes = if not FFlagAppThemeChristmas2026 then "" else "Christmas2026"
    v1.applicableDeviceThemes = if not FFlagAppThemeChristmas2026 then
        ""
    else
        if not FFlagAppThemeChristmas2026ForAll then "" else "Christmas2026"

    return v1
end

return {
    sessionClientAttribute = "homePageSessionOrdinal",
    get = function() -- Line: 122; upvalues: getExistingHomepageClientAttributes (val)
        local v1 = getExistingHomepageClientAttributes()

        if next(v1) == nil then
            return nil
        end

        return v1
    end,
    use = function(a1, a2)
        -- Line: 128
        -- upvalues: PromptsEntryPoint (val), FFlagEdpGameLeavePromptsHandlerEnabled (val), useLocalUserId (val)
        -- upvalues: useSelector (val), AppPage (val), React (val), getExistingHomepageClientAttributes (val)
        -- upvalues: NotificationsUpsell (val), AppStorageService (val), u72 (ref), u73 (ref), Promise (val), u71 (val)
        -- types: a1: string, a2: table?
        local u9 = false

        if a1 == PromptsEntryPoint.HomepageLaunch then
            u9 = not (FFlagEdpGameLeavePromptsHandlerEnabled and a2 ~= nil)
        end

        local v1 = useLocalUserId()
        local u14 = useSelector(function(a1) -- Line: 135
            return a1.LaunchContext
        end)
        local u17 = useSelector(function(a1) -- Line: 138; upvalues: AppPage (upval)
            return a1.Personalization
                and a1.Personalization.PageSessionTimestamp[AppPage.Home]
        end)
        local v2, u22 = React.useState(nil)
        local u26 = tonumber(v1) or 0
        local v3 = {u9, u17, u14, u26}

        React.useEffect(
            function()
                -- Line: 144
                -- upvalues: u9 (val), u14 (val), getExistingHomepageClientAttributes (upval)
                -- upvalues: NotificationsUpsell (upval), AppStorageService (upval), u17 (val), u72 (upval), u73 (upval)
                -- upvalues: u22 (val), u26 (val), Promise (upval), u71 (upval)
                local u30, u34, u45, u49

                if not u9 then
                    return
                end

                local u1 = true
                local u3 = u14 or "Unknown"
                local v1 = getExistingHomepageClientAttributes()
                local u12 = if next(v1) ~= nil then v1 else nil

                if not u12 then
                    u12 = {}
                end

                local PromptShownCount = NotificationsUpsell.NotificationsUpsellConstants.LocalStorageKeys.PromptShownCount
                local SysPromptShownTimestamp = NotificationsUpsell.NotificationsUpsellConstants.LocalStorageKeys.SysPromptShownTimestamp
                local v2 = AppStorageService
                local success, err = pcall(AppStorageService.GetItem, v2, PromptShownCount)

                if success then
                    u30 = true
                    u34 = tonumber(err) or 0
                else
                    u30 = false
                    u34 = -1
                end

                local v3 = AppStorageService
                local success_2, err_2 = pcall(AppStorageService.GetItem, v3, SysPromptShownTimestamp)

                if success_2 then
                    u45 = true
                    u49 = tonumber(err_2) or 0
                else
                    u45 = false
                    u49 = -1
                end

                local v4 = u17

                if v4 ~= nil and v4 ~= u72 then
                    u72 = v4
                    u73 = u73 + 1
                end

                local u54 = u73
                local u55 = false

                local function resolveWithNativeStatus(a1)
                    -- Line: 160
                    -- upvalues: u55 (ref), u12 (val), u3 (val), u17 (upval), u54 (val), u30 (val), u45 (val), u34 (val)
                    -- upvalues: u49 (val), u1 (ref), u22 (upval), u26 (upval)
                    -- types: a1: string
                    if u55 then
                        return
                    end

                    u55 = true
                    u12.nativePushPermissionUpsellStatus = a1
                    u12.launchContext = u3

                    if u17 ~= nil then
                        u12.homePageSessionTimestamp = tostring(u17)
                        u12.homePageSessionOrdinal = tostring(u54)
                    end

                    u12.legacyPushHistoryReadStatus = if not u30 then
                        "ERROR"
                    else
                        if not u45 then "ERROR" else "SUCCESS"
                    u12.legacyPushPromptShownCount = tostring(u34)
                    u12.legacyPushSystemPromptShownTimestamp = tostring(u49)

                    if u1 then
                        u22({
                            attributes = u12,
                            homePageSessionTimestamp = u17,
                            launchContext = u3,
                            userId = u26,
                        })
                    end
                end

                NotificationsUpsell.setupPushNotificationsUpsell.GetPushNotificationPermissionUpsellStatus():andThen(resolveWithNativeStatus)

                ;(Promise.delay(u71 / 1000)):andThen(function() -- Line: 191; upvalues: resolveWithNativeStatus (val)
                    resolveWithNativeStatus("TIMEOUT")
                end)

                return function() -- Line: 195; upvalues: u1 (ref)
                    u1 = false
                end
            end,
            v3
        )

        local attributes = if v2 == nil then
            nil
        else
            if v2.homePageSessionTimestamp ~= u17 then
                nil
            else
                if v2.launchContext ~= (u14 or "Unknown") then
                    nil
                else
                    if v2.userId ~= u26 then nil else v2.attributes

        if u9 then
            return attributes
        end

        return nil
    end,
}