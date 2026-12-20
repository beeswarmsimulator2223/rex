-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.AvatarExperienceGifting.AvatarExperienceGifting["AvatarExperienceGifting.storybook"]
-- Decompile time: 2.06 ms

local AvatarExperienceGifting = script:FindFirstAncestor("AvatarExperienceGifting")
local Parent = AvatarExperienceGifting.Parent
local React = require(Parent.React)
local Foundation = require(Parent.Foundation)
local ReactRoblox = require(Parent.Dev.ReactRoblox)
local FoundationProvider = Foundation.FoundationProvider
local Theme = Foundation.Enums.Theme
local Device = Foundation.Enums.Device
local useStyleSheet = Foundation.Hooks.useStyleSheet
local u23 = {Default = Theme.Dark, Light = Theme.Light, Dark = Theme.Dark}
local u27 = {Default = Device.Desktop, Desktop = Device.Desktop, Console = Device.Console}

local function StyleLinkPortal(a1)
    -- Line: 29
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
    name = AvatarExperienceGifting.Name,
    roact = React,
    reactRoblox = ReactRoblox,
    mapStory = function(a1)
        -- Line: 39
        -- upvalues: React (val), FoundationProvider (val), u23 (val), u27 (val), StyleLinkPortal (val)
        return function(a1_2)
            -- Line: 40
            -- upvalues: React (upval), FoundationProvider (upval), u23 (upval), u27 (upval), a1 (val)
            -- upvalues: StyleLinkPortal (upval)
            local u6 = React.useRef(Instance.new("Frame"))

            if u6.current.Parent ~= a1_2.focus then
                u6.current.Parent = a1_2.focus
            end

            React.useLayoutEffect(
                function() -- Line: 46; upvalues: u6 (val)
                    u6.current.Name = "AvatarExperienceGiftingOverlay"
                    u6.current.Size = UDim2.fromScale(1, 1)
                    u6.current.BackgroundTransparency = 1
                end,
                {}
            )

            local createElement = React.createElement
            local v1 = FoundationProvider
            local v2 = {}
            local Default = a1_2 and u23[a1_2.theme] or u23.Default
            v2.theme = Default
            local Default_2 = a1_2 and u27[a1_2.platform] or u27.Default
            v2.device = Default_2
            v2.preferences = a1_2 and a1_2.settings
            v2.overlayGui = u6.current

            return createElement(
                v1,
                v2,
                {
                    Story = React.createElement(a1, a1_2),
                    StyleLink = React.createElement(
                        StyleLinkPortal,
                        {overlay = u6.current}
                    ),
                }
            )
        end
    end,
    storyRoots = {AvatarExperienceGifting},
}