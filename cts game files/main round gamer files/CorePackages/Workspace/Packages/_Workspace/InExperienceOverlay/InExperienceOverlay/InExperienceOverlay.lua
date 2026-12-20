-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.InExperienceOverlay.InExperienceOverlay.InExperienceOverlay
-- Decompile time: 5.51 ms

local CoreGui = game:GetService("CoreGui")
local LocalizationService = game:GetService("LocalizationService")
local Parent = script:FindFirstAncestor("InExperienceOverlay").Parent
local CoreGuiCommon = require(Parent.CoreGuiCommon)
local Foundation = require(Parent.Foundation)
local Localization = require(Parent.InExperienceLocales).Localization
local Localization_2 = require(Parent.Localization)
local React = require(Parent.React)
local ReactRoblox = require(Parent.ReactRoblox)
local Songbird = require(Parent.Songbird)
local Components = CoreGuiCommon.Components
local View = Foundation.View
local FFlagEnableUISelector = CoreGuiCommon.Flags.FFlagEnableUISelector

return function()
    -- Line: 24
    -- upvalues: CoreGui (val), React (val), Foundation (val), Localization_2 (val), Localization (val)
    -- upvalues: LocalizationService (val), View (val), Components (val), FFlagEnableUISelector (val), Songbird (val)
    -- upvalues: ReactRoblox (val)
    local ScreenGui = Instance.new("ScreenGui")
    ScreenGui.Name = "InExperienceOverlay"
    ScreenGui.DisplayOrder = 6
    ScreenGui.IgnoreGuiInset = true
    ScreenGui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
    ScreenGui.ClipToDeviceSafeArea = false
    ScreenGui.ScreenInsets = Enum.ScreenInsets.None
    ScreenGui.SafeAreaCompatibility = Enum.SafeAreaCompatibility.None
    ScreenGui.Parent = CoreGui
    local v1 = React.createElement(
        Foundation.FoundationProvider,
        {colorMode = Foundation.Enums.ColorMode.Dark},
        {
            LocalizationProvider = React.createElement(
                Localization_2.LocalizationProvider,
                {localization = Localization.new(LocalizationService.RobloxLocaleId)},
                {
                    Popups = React.createElement(
                        View,
                        {tag = "size-full"},
                        {
                            HeadsetDisconnectDialog = React.createElement(Components.HeadsetDisconnectDialog),
                            HurtOverlay = React.createElement(Components.HurtOverlay),
                            InExperienceUiSelector = if not FFlagEnableUISelector then
                                nil
                            else
                                React.createElement(Components.InExperienceUiSelector),
                        }
                    ),
                    Binders = React.createElement(
                        React.Fragment,
                        {},
                        {
                            SongbirdDebugAudio = React.createElement(Songbird.DebugAudioEmitters),
                        }
                    ),
                }
            ),
        }
    )
    local v2 = ReactRoblox.createRoot(ScreenGui)

    v2:render(v1)

    return v2
end