-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.BuildExperience.BuildExperience["BuildExperience.storybook"]
-- Decompile time: 5.13 ms

local BuildExperience = script:FindFirstAncestor("BuildExperience")
local Parent = BuildExperience.Parent
local LocalizationService = game:GetService("LocalizationService")
local Foundation = require(Parent.Foundation)
local Localization_2 = require(Parent.Localization)
local React = require(Parent.React)
local ReactRoblox = require(Parent.ReactRoblox)
local RobloxAppLocales = require(Parent.RobloxAppLocales)
local FoundationProvider = Foundation.FoundationProvider
local LocalizationProvider = Localization_2.LocalizationProvider
local Device = Foundation.Enums.Device
local ColorMode = Foundation.Enums.ColorMode
local Localization = RobloxAppLocales.Localization
local useStyleSheet = Foundation.Hooks.useStyleSheet
local u35 = {Light = ColorMode.Light, Dark = ColorMode.Dark}
local u38 = {Console = Device.Console, Desktop = Device.Desktop}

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
    name = BuildExperience.Name,
    roact = React,
    reactRoblox = ReactRoblox,
    mapStory = function(a1)
        -- Line: 39
        -- upvalues: React (val), Localization (val), LocalizationService (val), LocalizationProvider (val)
        -- upvalues: FoundationProvider (val), u35 (val), u38 (val), StyleLinkPortal (val)
        return function(a1_2)
            -- Line: 40
            -- upvalues: React (upval), Localization (upval), LocalizationService (upval), LocalizationProvider (upval)
            -- upvalues: FoundationProvider (upval), u35 (upval), u38 (upval), a1 (val), StyleLinkPortal (upval)
            local u6 = React.useRef(Instance.new("Frame"))

            if u6.current.Parent ~= a1_2.focus then
                u6.current.Parent = a1_2.focus
            end

            React.useLayoutEffect(
                function() -- Line: 46; upvalues: u6 (val)
                    u6.current.Size = UDim2.fromScale(1, 1)
                    u6.current.BackgroundTransparency = 1
                end,
                {}
            )

            return React.createElement(
                LocalizationProvider,
                {
                    localization = React.useMemo(
                        function() -- Line: 51; upvalues: Localization (upval), LocalizationService (upval)
                            return Localization.new(LocalizationService.RobloxLocaleId)
                        end,
                        {}
                    ),
                },
                {
                    FoundationProvider = React.createElement(
                        FoundationProvider,
                        {
                            colorMode = u35[a1_2.theme],
                            device = u38[a1_2.platform],
                            preferences = a1_2.settings,
                            overlayGui = u6.current,
                        },
                        {
                            Story = React.createElement(a1, a1_2),
                            StyleLink = React.createElement(
                                StyleLinkPortal,
                                {overlay = u6.current}
                            ),
                        }
                    ),
                }
            )
        end
    end,
    storyRoots = {BuildExperience},
}