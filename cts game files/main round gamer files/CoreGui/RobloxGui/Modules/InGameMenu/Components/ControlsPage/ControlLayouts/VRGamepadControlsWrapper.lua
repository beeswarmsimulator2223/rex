-- Script path: game:GetService("CoreGui").RobloxGui.Modules.InGameMenu.Components.ControlsPage.ControlLayouts.VRGamepadControlsWrapper
-- Decompile time: 2.33 ms

local CoreGui = game:GetService("CoreGui")
local CorePackages = game:GetService("CorePackages")
local LocalizationService = game:GetService("LocalizationService")
local Modules = (CoreGui:WaitForChild("RobloxGui")).Modules
local VRGamepadControls = script.Parent.VRGamepadControls
local HelpPage = require(CorePackages.Workspace.Packages.HelpPage)
local Foundation = require(CorePackages.Packages.Foundation)
local FoundationProvider = Foundation.FoundationProvider
local LocalizationProvider = require(CorePackages.Workspace.Packages.Localization).LocalizationProvider
local React = require(CorePackages.Packages.React)
local u51 = require(CorePackages.Workspace.Packages.InExperienceLocales).Localization.new(LocalizationService.RobloxLocaleId)
local ControlLayoutContainer = require(script.Parent.Parent.ControlLayoutContainer)
local HelpReactView = HelpPage.HelpReactView
local FFlagHelpPageMountVR = HelpPage.Flags.FFlagHelpPageMountVR
local Utils = nil

if FFlagHelpPageMountVR then
    Utils = require(Modules.Settings.Integrations).Utils
end

if FFlagHelpPageMountVR then
    return (React.memo(function()
        -- Line: 30
        -- upvalues: React (val), ControlLayoutContainer (val), LocalizationProvider (val), u51 (val)
        -- upvalues: FoundationProvider (val), Foundation (val), Utils (ref), HelpReactView (val)
        return React.createElement(
            ControlLayoutContainer,
            {titleText = "CoreScripts.InGameMenu.Controls.VrControllerTitle"},
            {
                Inner = React.createElement(
                    LocalizationProvider,
                    {localization = u51},
                    {
                        FoundationProvider = React.createElement(
                            FoundationProvider,
                            {
                                colorMode = Foundation.Enums.ColorMode.Dark,
                                device = Utils.getDeviceType(),
                            },
                            {HelpReactView = React.createElement(HelpReactView)}
                        ),
                    }
                ),
            }
        )
    end))
end

return (require(VRGamepadControls))