-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.CoreScriptsRoactCommon.CoreScriptsRoactCommon.CoreScriptsRootProvider
-- Decompile time: 5.92 ms

local Parent = script.Parent.Parent
local LocalizationService = game:GetService("LocalizationService")
local isTenFootInterface = require(Parent.AppCommonLib).isTenFootInterface
local Localization = if not (game:DefineFastFlag("SwitchCSRootProviderTranslationsPackage", false)) then
    require(Parent.RobloxAppLocales).Localization
else
    require(Parent.InExperienceLocales).Localization
local LocalizationProvider = require(Parent.Localization).LocalizationProvider
local DesignTokenProvider = require(Parent.Style).DesignTokenProvider
local Cryo = require(Parent.Cryo)
local React = require(Parent.React)
local Rodux = require(Parent.Rodux)
local RoactRodux = require(Parent.RoactRodux)
local UIBlox = require(Parent.UIBlox)
local Foundation = require(Parent.Foundation)
local SelectionCursorProvider = UIBlox.App.SelectionImage.SelectionCursorProvider
local RobloxAppEnums = require(Parent.RobloxAppEnums)
local ReactFocusNavigation = require(Parent.ReactFocusNavigation)
local Provider = require(Parent.FocusNavigationUtils).FocusNavigableSurfaceRegistry.Provider
local DeviceType = RobloxAppEnums.DeviceType
local GamepadDisconnectTokenMapper = require(Parent.InputUi).Gamepad.GamepadDisconnectTokenMapper
local FeedbackManagerInjectionContextProvider = require(Parent.InteractionFeedback).FeedbackManagerInjectionContextProvider
local AppInteractionFeedbackProvider = require(Parent.RobloxAppInteractionFeedbackConfig).AppInteractionFeedbackProvider
local u86 = ReactFocusNavigation.FocusNavigationService.new(ReactFocusNavigation.EngineInterface.CoreGui)
local u87 = {themeName = "dark", fontName = "gotham"}
local Console = if not isTenFootInterface() then DeviceType.Desktop else DeviceType.Console
u87.deviceType = Console

return function(a1)
    -- Line: 62
    -- upvalues: Cryo (val), u87 (val), React (val), RoactRodux (val), Rodux (val), UIBlox (val)
    -- upvalues: DesignTokenProvider (val), GamepadDisconnectTokenMapper (val), SelectionCursorProvider (val)
    -- upvalues: LocalizationProvider (val), Localization (ref), LocalizationService (val), ReactFocusNavigation (val)
    -- upvalues: u86 (val), Provider (val), Foundation (val), DeviceType (val), AppInteractionFeedbackProvider (val)
    -- upvalues: FeedbackManagerInjectionContextProvider (val)
    -- types: a1: table
    local v1 = Cryo.Dictionary.join(
        u87,
        a1.styleOverride or {}
    )
    local v2 = React.createElement(
        RoactRodux.StoreProvider,
        {
            store = Rodux.Store.new(
                function(a1) -- Line: 66
                    return a1
                end,
                {},
                {}
            ),
        },
        {
            AppStyleProvider = React.createElement(
                UIBlox.App.Style.AppStyleProvider,
                {style = v1},
                {
                    DesignTokenProvider = React.createElement(
                        DesignTokenProvider,
                        {tokenMappers = {GamepadDisconnect = GamepadDisconnectTokenMapper}},
                        {
                            CursorProvider = React.createElement(
                                SelectionCursorProvider,
                                {},
                                {
                                    LocalizationProvider = React.createElement(
                                        LocalizationProvider,
                                        {
                                            localization = Localization.new(LocalizationService.RobloxLocaleId),
                                        },
                                        {
                                            FocusNavigationProvider = React.createElement(
                                                ReactFocusNavigation.FocusNavigationContext.Provider,
                                                {value = u86},
                                                {FocusNavigationRegistryProvider = React.createElement(Provider, nil, a1.children)}
                                            ),
                                        }
                                    ),
                                }
                            ),
                        }
                    ),
                }
            ),
        }
    )
    local createElement_7 = React.createElement
    local FoundationProvider = Foundation.FoundationProvider
    local v3 = {}
    local Dark = if v1.themeName ~= "dark" then
        Foundation.Enums.ColorMode.Light
    else
        Foundation.Enums.ColorMode.Dark
    v3.colorMode = Dark
    local Console = if v1.deviceType ~= DeviceType.Console then
        Foundation.Enums.Device.Desktop
    else
        Foundation.Enums.Device.Console
    v3.device = Console
    v2 = createElement_7(
        FoundationProvider,
        v3,
        {tree = v2}
    )

    return (React.createElement(
        AppInteractionFeedbackProvider,
        {},
        {
            tree = React.createElement(
                FeedbackManagerInjectionContextProvider,
                nil,
                {tree = v2}
            ),
        }
    ))
end