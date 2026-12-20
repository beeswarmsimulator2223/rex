-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AvatarExperienceCommon.AvatarExperienceCommon["AvatarExperienceCommon.storybook"]
-- Decompile time: 5.61 ms

local Parent = script:FindFirstAncestor("AvatarExperienceCommon").Parent
local UIBlox = require(Parent.UIBlox)

UIBlox.init(require(Parent.Dev.RobloxAppUIBloxConfig))

local React = require(Parent.React)
local Foundation = require(Parent.Foundation)
local FoundationProvider = Foundation.FoundationProvider
local ColorMode = Foundation.Enums.ColorMode
local Device = Foundation.Enums.Device
local Rodux = require(Parent.Rodux)
local DesignTokenProvider = require(Parent.Style).DesignTokenProvider
local RoactRodux = require(Parent.RoactRodux)
local AppStyleProvider = require(Parent.Style).AppStyleProvider
local AppStyleProvider_2 = UIBlox.App.Style.AppStyleProvider
local ReactRoblox = require(Parent.ReactRoblox)

local function createStore() -- Line: 18; upvalues: Rodux (val)
    return Rodux.Store.new(
        Rodux.createReducer(
            {},
            {}
        )
    )
end

local u47 = {Light = ColorMode.Light, Dark = ColorMode.Dark}
local u50 = {Console = Device.Console, Desktop = Device.Desktop}
local u53 = {
    Default = {themeName = "Dark", fontName = "Gotham"},
    Light = {themeName = "Light", fontName = "Gotham"},
    Dark = {themeName = "Dark", fontName = "Gotham"},
}

return {
    name = "AvatarExperienceCommon",
    roact = React,
    reactRoblox = ReactRoblox,
    mapStory = function(a1)
        -- Line: 47
        -- upvalues: u47 (val), React (val), AppStyleProvider_2 (val), u53 (val), AppStyleProvider (val)
        -- upvalues: RoactRodux (val), createStore (val), DesignTokenProvider (val), FoundationProvider (val), u50 (val)
        return function(a1_2)
            -- Line: 48
            -- upvalues: u47 (upval), React (upval), AppStyleProvider_2 (upval), u53 (upval), AppStyleProvider (upval)
            -- upvalues: RoactRodux (upval), createStore (upval), DesignTokenProvider (upval)
            -- upvalues: FoundationProvider (upval), u50 (upval), a1 (val)
            local v1 = u47[a1_2.theme]
            local createElement = React.createElement
            local v2 = {
                BackgroundTransparency = 1,
                AutomaticSize = Enum.AutomaticSize.Y,
                Size = UDim2.fromScale(1, 0),
            }
            local v3 = {
                UIPadding = React.createElement(
                    "UIPadding",
                    {
                        PaddingTop = UDim.new(0, 10),
                        PaddingBottom = UDim.new(0, 10),
                        PaddingLeft = UDim.new(0, 10),
                        PaddingRight = UDim.new(0, 10),
                    }
                ),
            }
            local createElement_3 = React.createElement
            local v4 = {}
            local Default = a1_2 and u53[a1_2.theme] or u53.Default
            v4.style = Default
            local v5 = {}
            local createElement_4 = React.createElement
            local v6 = {}
            local Default_2 = a1_2 and u53[a1_2.theme] or u53.Default
            v6.style = Default_2
            local v7 = {
                StoreProvider = React.createElement(
                    RoactRodux.StoreProvider,
                    {store = createStore()},
                    {
                        DesignTokenProvider = React.createElement(
                            DesignTokenProvider,
                            {tokenMappers = {}},
                            {
                                FoundationProvider = React.createElement(
                                    FoundationProvider,
                                    {
                                        colorMode = v1,
                                        device = u50[a1_2.platform],
                                        preferences = a1_2.settings,
                                    },
                                    {Child = React.createElement(a1, a1_2)}
                                ),
                            }
                        ),
                    }
                ),
            }
            v5.StyleProvider = createElement_4(AppStyleProvider, v6, v7)
            v3.AppStyleProvider = createElement_3(AppStyleProvider_2, v4, v5)

            return createElement("Frame", v2, v3)
        end
    end,
}