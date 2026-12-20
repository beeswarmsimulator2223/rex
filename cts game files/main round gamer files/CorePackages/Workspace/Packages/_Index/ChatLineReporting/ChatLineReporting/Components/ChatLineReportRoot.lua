-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.ChatLineReporting.ChatLineReporting.Components.ChatLineReportRoot
-- Decompile time: 2.66 ms

local ChatLineReporting = script:FindFirstAncestor("ChatLineReporting")
local Parent = ChatLineReporting.Parent
local CoreGui = game:GetService("CoreGui")
local Provider = (require(Parent.FocusNavigationUtils)).FocusNavigableSurfaceRegistry.Provider
local LocalizationService = game:GetService("LocalizationService")
local Localization = require(Parent.InExperienceLocales).Localization
local LocalizationProvider = require(Parent.Localization).LocalizationProvider
local React = require(Parent.React)
local ReactFocusNavigation = require(Parent.ReactFocusNavigation)
local Roact = require(Parent.Roact)
local StyleProviderWithDefaultTheme = (require(Parent.Style)).StyleProviderWithDefaultTheme
local LayerCollectorProvider = require(Parent.UIBlox).Core.Layout.LayerCollector.LayerCollectorProvider
local ChatLineReportStepHandler = require(ChatLineReporting.Components.ChatLineReportStepHandler)
local FoundationProvider = (require(Parent.Foundation)).FoundationProvider
local u57 = nil
local u58 = nil

local function u59() -- Line: 26; upvalues: u58 (ref), Roact (val), u57 (ref)
    if u58 then
        Roact.unmount(u58)
        u57:teardown()
    end
end

return {
    initialize = function(a1)
        -- Line: 33
        -- upvalues: React (val), LayerCollectorProvider (val), Roact (val), LocalizationProvider (val)
        -- upvalues: Localization (val), LocalizationService (val), FoundationProvider (val)
        -- upvalues: StyleProviderWithDefaultTheme (val), ChatLineReportStepHandler (val), u59 (val), u57 (ref)
        -- upvalues: ReactFocusNavigation (val), u58 (ref), Provider (val), CoreGui (val)
        local v1 = React.createElement(
            "ScreenGui",
            {
                IgnoreGuiInset = true,
                OnTopOfCoreBlur = false,
                ZIndexBehavior = Enum.ZIndexBehavior.Sibling,
            },
            {
                LayerCollector = React.createElement(
                    LayerCollectorProvider,
                    {},
                    {
                        LocalizationProvider = Roact.createElement(
                            LocalizationProvider,
                            {
                                localization = Localization.new(LocalizationService.RobloxLocaleId),
                            },
                            {
                                FoundationProvider = React.createElement(
                                    FoundationProvider,
                                    {colorMode = "Dark"},
                                    {
                                        StyleProvider = React.createElement(
                                            StyleProviderWithDefaultTheme,
                                            {withDarkTheme = true},
                                            {
                                                ChatLineReportStepHandler = React.createElement(
                                                    ChatLineReportStepHandler,
                                                    {unmount = u59, messages = a1}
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
        u57 = ReactFocusNavigation.FocusNavigationService.new(ReactFocusNavigation.EngineInterface.CoreGui)
        local mount = Roact.mount
        local createElement_7 = React.createElement
        local Provider_2 = ReactFocusNavigation.FocusNavigationContext.Provider
        local v2 = {
            FocusNavigationRegistryProvider = React.createElement(
                Provider,
                nil,
                {ChatLineReportRoot = v1}
            ),
        }
        u58 = mount(
            createElement_7(
                Provider_2,
                {value = u57},
                v2
            ),
            CoreGui,
            "ChatLineReportRoot"
        )
    end,
}