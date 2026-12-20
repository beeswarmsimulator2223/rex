-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.ToastNotification.ToastNotification.renderToastNotification
-- Decompile time: 11.16 ms

local CoreGui = game:GetService("CoreGui")
local LocalizationService = game:GetService("LocalizationService")
local Parent = script.Parent
local Parent_2 = Parent.Parent
local dependencies = require(Parent.dependencies)
local ToastNotificationWrapper = require(Parent.ToastNotificationWrapper)
local React = dependencies.React
local ReactRoblox = dependencies.ReactRoblox

require(Parent.type)

local StyleProviderWithDefaultTheme = require(Parent_2.Style).StyleProviderWithDefaultTheme
local Foundation = require(Parent_2.Foundation)
local FoundationProvider = Foundation.FoundationProvider
local Localization = require(Parent_2.RobloxAppLocales).Localization
local LocalizationProvider = require(Parent_2.Localization).LocalizationProvider
local ReactFocusNavigation = require(Parent_2.ReactFocusNavigation)
local u47 = ReactFocusNavigation.FocusNavigationService.new(ReactFocusNavigation.EngineInterface.CoreGui)
local Provider = (require(Parent_2.FocusNavigationUtils)).FocusNavigableSurfaceRegistry.Provider
local InGameToastNotificationActionEventReceiver = require(script.Parent.InGameToastNotificationActionEventReceiver)
local SecurityAlertEventReceiver = require(script.Parent.receivers.SecurityAlertEventReceiver)
local EngineFeature = game:GetEngineFeature("ClientToastNotificationsEnabled")
local GetFFlagEnableSecurityAlertToastCallback = (require(Parent_2.SharedFlags)).GetFFlagEnableSecurityAlertToastCallback

return function(a1)
    -- Line: 34
    -- upvalues: CoreGui (val), EngineFeature (val), React (val), FoundationProvider (val), Foundation (val)
    -- upvalues: StyleProviderWithDefaultTheme (val), LocalizationProvider (val), Localization (val)
    -- upvalues: LocalizationService (val), ReactFocusNavigation (val), u47 (val), Provider (val)
    -- upvalues: InGameToastNotificationActionEventReceiver (val), GetFFlagEnableSecurityAlertToastCallback (val)
    -- upvalues: SecurityAlertEventReceiver (val), ToastNotificationWrapper (val), ReactRoblox (val)
    -- types: a1: table
    local Folder = Instance.new("Folder")
    Folder.Name = "ToastNotification"
    Folder.Parent = CoreGui
    local v1 = if not EngineFeature then
        React.createElement(
            StyleProviderWithDefaultTheme,
            {withUiModeSupport = false, withDarkTheme = true},
            {
                LocalizationProvider = React.createElement(
                    LocalizationProvider,
                    {
                        localization = Localization.new(LocalizationService.RobloxLocaleId),
                    },
                    {
                        ToastNotificationWrapper = React.createElement(
                            ToastNotificationWrapper,
                            {displayOrder = 13, renderLocation = a1.renderLocation}
                        ),
                        InGameToastNotificationActionEventReceiver = React.createElement(InGameToastNotificationActionEventReceiver),
                    }
                ),
            }
        )
    else
        React.createElement(
            FoundationProvider,
            {colorMode = Foundation.Enums.ColorMode.Dark},
            {
                StyleProvider = React.createElement(
                    StyleProviderWithDefaultTheme,
                    {withUiModeSupport = false, withDarkTheme = true},
                    {
                        LocalizationProvider = React.createElement(
                            LocalizationProvider,
                            {
                                localization = Localization.new(LocalizationService.RobloxLocaleId),
                            },
                            {
                                FocusNavigationProvider = React.createElement(
                                    ReactFocusNavigation.FocusNavigationContext.Provider,
                                    {value = u47},
                                    {
                                        FocusNavigationRegistryProvider = React.createElement(
                                            Provider,
                                            nil,
                                            {
                                                React.createElement(InGameToastNotificationActionEventReceiver),
                                                SecurityAlertEventReceiver = if not GetFFlagEnableSecurityAlertToastCallback() then
                                                    nil
                                                else
                                                    React.createElement(SecurityAlertEventReceiver),
                                                ToastNotificationWrapper = React.createElement(
                                                    ToastNotificationWrapper,
                                                    {displayOrder = 13, renderLocation = a1.renderLocation}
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

    ReactRoblox.createRoot(Folder):render(v1)
end