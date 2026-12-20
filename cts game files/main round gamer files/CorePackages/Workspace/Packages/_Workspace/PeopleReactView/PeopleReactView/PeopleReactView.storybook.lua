-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.PeopleReactView.PeopleReactView["PeopleReactView.storybook"]
-- Decompile time: 4.23 ms

local PeopleReactView = script:FindFirstAncestor("PeopleReactView")
local Parent = PeopleReactView.Parent
local Foundation = require(Parent.Foundation)
local React = require(Parent.React)
local ReactRoblox = require(Parent.ReactRoblox)
local Signal = (require(Parent.AppCommonLib)).Signal
local LocalizationProvider = require(Parent.Localization).LocalizationProvider
local FoundationProvider = Foundation.FoundationProvider
local useStyleSheet = Foundation.Hooks.useStyleSheet
local u26 = {Default = "Desktop", Desktop = "Desktop", Console = "Console"}
local u27 = {
    ["Feature.SettingsHub.Action.Block"] = "Block",
    ["Feature.SettingsHub.Action.Unblock"] = "Unblock",
    ["Feature.SettingsHub.Label.Mute"] = "Mute",
    ["Feature.SettingsHub.Label.Unmute"] = "Unmute",
    ["CoreScripts.InGameMenu.QuickActions.Report"] = "Report",
    ["CoreScripts.InGameMenu.GameSettings.Volume"] = "Volume",
    ["Feature.SettingsHub.Label.VoiceChat"] = "Voice chat",
    ["CoreScripts.InGameMenu.VoiceChatVolumeLower"] = "Voice chat volume",
    ["Feature.SettingsHub.Prompt.BuyWhatTheyreWearing"] = "Buy what they’re wearing\t",
    ["Feature.SettingsHub.Description.SelectAvatarToCheckoutItems"] = "Select an avatar to check out their items.",
    ["Feature.SettingsHub.Description.SelectUsernameToViewProfile"] = "View profiles by selecting a username.",
    ["Feature.SettingsHub.Action.Ok"] = "Ok",
}
local u40 = {}

function u40.Format(a1, a2) -- Line: 40; upvalues: u27 (val); types: a2: string
    return u27[a2] or a2
end

u40.changed = Signal.new()

function u40.GetLocale() -- Line: 44
    return "en-us"
end

local function StyleLinkPortal(a1)
    -- Line: 49
    -- upvalues: useStyleSheet (val), ReactRoblox (val), React (val)
    -- types: a1: table
    return ReactRoblox.createPortal(
        React.createElement(
            "StyleLink",
            {StyleSheet = useStyleSheet()}
        ),
        a1.overlay
    )
end

return {
    name = PeopleReactView.Name,
    storyRoot = PeopleReactView,
    roact = React,
    reactRoblox = ReactRoblox,
    mapStory = function(a1)
        -- Line: 60
        -- upvalues: React (val), LocalizationProvider (val), u40 (val), FoundationProvider (val), Foundation (val)
        -- upvalues: u26 (val), StyleLinkPortal (val)
        return function(a1_2)
            -- Line: 61
            -- upvalues: React (upval), LocalizationProvider (upval), u40 (upval), FoundationProvider (upval)
            -- upvalues: Foundation (upval), u26 (upval), a1 (val), StyleLinkPortal (upval)
            local u6 = React.useRef(Instance.new("Frame"))

            if u6.current.Parent ~= a1_2.focus then
                u6.current.Parent = a1_2.focus
            end

            React.useLayoutEffect(
                function() -- Line: 67; upvalues: u6 (val)
                    u6.current.Size = UDim2.fromScale(1, 1)
                    u6.current.BackgroundTransparency = 1
                end,
                {}
            )

            local createElement = React.createElement
            local v1 = LocalizationProvider
            local v2 = {}
            local createElement_2 = React.createElement
            local v3 = {colorMode = Foundation.Enums.ColorMode.Dark}
            v3.device = a1_2 and u26[a1_2.platform] or "Desktop"
            v3.overlayGui = u6.current
            local v4 = {
                Child = React.createElement(a1, a1_2),
                StyleLink = React.createElement(
                    StyleLinkPortal,
                    {overlay = u6.current}
                ),
            }
            v2.FoundationProvider = createElement_2(FoundationProvider, v3, v4)

            return createElement(
                v1,
                {localization = u40},
                v2
            )
        end
    end,
}