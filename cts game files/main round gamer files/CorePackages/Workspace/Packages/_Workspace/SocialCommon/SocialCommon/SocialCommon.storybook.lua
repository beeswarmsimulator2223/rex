-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.SocialCommon.SocialCommon["SocialCommon.storybook"]
-- Decompile time: 9.08 ms

local SocialCommon = script:FindFirstAncestor("SocialCommon")
local Parent = SocialCommon.Parent
local React = require(Parent.React)
local ReactRoblox = require(Parent.Dev.ReactRoblox)
local RoactRodux = require(Parent.RoactRodux)
local Rodux = require(Parent.Rodux)
local Foundation = require(Parent.Foundation)
local Localization = require(Parent.Localization)
local UnitTestHelpers = require(Parent.Dev.UnitTestHelpers)
local SocialTestHelpers = require(Parent.Dev.SocialTestHelpers)
local FoundationProvider = Foundation.FoundationProvider
local LocalizationProvider = Localization.LocalizationProvider
local LocalizationRoactContext = Localization.LocalizationRoactContext
local createStyleProvider = UnitTestHelpers.createStyleProvider
local mockLocale = SocialTestHelpers.StoryHelpers.mockLocale
local new = Rodux.Store.new
local v1 = {ScreenSize = Vector2.new(390, 844)}
local v2 = {Rodux.thunkMiddleware}
local u49 = new(
    function(a1) -- Line: 19
        return a1
    end,
    v1,
    v2
)

local function withTolerantLocalization(a1)
    -- Line: 25
    -- upvalues: React (val), LocalizationRoactContext (val), LocalizationProvider (val)
    return function(a1_2)
        -- Line: 26
        -- upvalues: React (upval), LocalizationRoactContext (upval), LocalizationProvider (upval), a1 (val)
        local u4 = React.useContext(LocalizationRoactContext)
        return React.createElement(
            LocalizationProvider,
            {
                localization = React.useMemo(
                    function() -- Line: 29; upvalues: u4 (val)
                        return (setmetatable(
                            {
                                Format = function(a1, a2, a3) -- Line: 31; upvalues: u4 (upval)
                                    local success, err = pcall(function()
                                        -- Line: 32
                                        -- upvalues: u4 (upval), a2 (val), a3 (val)
                                        return u4:Format(a2, a3)
                                    end)

                                    if success then
                                        return err
                                    end

                                    return (("«%*»"):format(a2))
                                end,
                            },
                            {__index = u4}
                        ))
                    end,
                    {u4}
                ),
            },
            {Story = React.createElement(a1, a1_2)}
        )
    end
end

return {
    name = "SocialCommon",
    storyRoots = {SocialCommon},
    roact = React,
    reactRoblox = ReactRoblox,
    mapStory = function(a1)
        -- Line: 48
        -- upvalues: React (val), LocalizationRoactContext (val), LocalizationProvider (val), FoundationProvider (val)
        -- upvalues: RoactRodux (val), u49 (val), createStyleProvider (val), mockLocale (val)
        local function u1(a1_2)
            -- Line: 26
            -- upvalues: React (upval), LocalizationRoactContext (upval), LocalizationProvider (upval), a1 (val)
            local u4 = React.useContext(LocalizationRoactContext)
            return React.createElement(
                LocalizationProvider,
                {
                    localization = React.useMemo(
                        function() -- Line: 29; upvalues: u4 (val)
                            return (setmetatable(
                                {
                                    Format = function(a1, a2, a3) -- Line: 31; upvalues: u4 (upval)
                                        local success, err = pcall(function()
                                            -- Line: 32
                                            -- upvalues: u4 (upval), a2 (val), a3 (val)
                                            return u4:Format(a2, a3)
                                        end)

                                        if success then
                                            return err
                                        end

                                        return (("«%*»"):format(a2))
                                    end,
                                },
                                {__index = u4}
                            ))
                        end,
                        {u4}
                    ),
                },
                {Story = React.createElement(a1, a1_2)}
            )
        end

        return function(a1)
            -- Line: 51
            -- upvalues: React (upval), FoundationProvider (upval), RoactRodux (upval), u49 (upval)
            -- upvalues: createStyleProvider (upval), mockLocale (upval), u1 (val)
            local createElement = React.createElement
            local v1 = FoundationProvider
            local v2 = {
                device = "Phone",
                colorMode = if not a1 then "Dark" else if a1.theme ~= "Light" then "Dark" else "Light",
            }
            local v3 = {}
            local createElement_2 = React.createElement
            local StoreProvider = RoactRodux.StoreProvider
            local v4 = {Style = createStyleProvider({Localization = mockLocale(u1, a1)})}
            v3.Store = createElement_2(
                StoreProvider,
                {store = u49},
                v4
            )

            return createElement(v1, v2, v3)
        end
    end,
}