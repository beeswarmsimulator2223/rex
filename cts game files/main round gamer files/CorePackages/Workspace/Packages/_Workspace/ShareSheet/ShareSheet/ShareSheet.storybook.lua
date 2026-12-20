-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.ShareSheet.ShareSheet["ShareSheet.storybook"]
-- Decompile time: 6.13 ms

local ShareSheet = script:FindFirstAncestor("ShareSheet")
local Parent = ShareSheet.Parent
local LocalizationService = game:GetService("LocalizationService")
local React = require(Parent.React)
local ReactRoblox = require(Parent.ReactRoblox)
local Foundation = require(Parent.Foundation)
local Localization_2 = require(Parent.Localization)
local RobloxAppLocales = require(Parent.RobloxAppLocales)
local LocalizationProvider = Localization_2.LocalizationProvider
local Localization = RobloxAppLocales.Localization
local FoundationProvider = Foundation.FoundationProvider
local ColorMode = Foundation.Enums.ColorMode
local Device = Foundation.Enums.Device
local u33 = {Dark = ColorMode.Dark, Light = ColorMode.Light}
local useStyleSheet = Foundation.Hooks.useStyleSheet

local function StyleLinkPortal(a1)
    -- Line: 26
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
    name = "ShareSheet",
    roact = React,
    reactRoblox = ReactRoblox,
    mapStory = function(a1)
        -- Line: 36
        -- upvalues: React (val), Localization (val), LocalizationService (val), LocalizationProvider (val)
        -- upvalues: FoundationProvider (val), u33 (val), ColorMode (val), Device (val), StyleLinkPortal (val)
        return function(a1_2)
            -- Line: 37
            -- upvalues: React (upval), Localization (upval), LocalizationService (upval), LocalizationProvider (upval)
            -- upvalues: FoundationProvider (upval), u33 (upval), ColorMode (upval), Device (upval), a1 (val)
            -- upvalues: StyleLinkPortal (upval)
            local u6 = React.useRef(Instance.new("Frame"))

            if u6.current.Parent ~= a1_2.focus then
                u6.current.Parent = a1_2.focus
            end

            React.useLayoutEffect(
                function() -- Line: 43; upvalues: u6 (val)
                    u6.current.Size = UDim2.fromScale(1, 1)
                    u6.current.BackgroundTransparency = 1
                end,
                {}
            )

            local v1 = React.useMemo(
                function() -- Line: 48; upvalues: Localization (upval), LocalizationService (upval)
                    return Localization.new(LocalizationService.RobloxLocaleId)
                end,
                {}
            )
            local createElement = React.createElement
            local v2 = LocalizationProvider
            local v3 = {}
            local createElement_2 = React.createElement
            local v4 = {}
            local Dark = u33[a1_2.theme] or ColorMode.Dark
            v4.colorMode = Dark
            local Phone = Device[a1_2.platform] or Device.Phone
            v4.device = Phone
            v4.preferences = a1_2.settings
            local settings = a1_2.settings and a1_2.settings.scale
            v4.scale = settings
            v4.overlayGui = u6.current
            local v5 = {
                Story = React.createElement(a1, a1_2),
                StyleLink = React.createElement(
                    StyleLinkPortal,
                    {overlay = u6.current}
                ),
            }
            v3[1] = createElement_2(FoundationProvider, v4, v5)

            return createElement(
                v2,
                {localization = v1},
                v3
            )
        end
    end,
    storyRoot = ShareSheet,
}