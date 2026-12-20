-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.AvatarExperienceCatalog.AvatarExperienceCatalog["AvatarExperienceCatalog.storybook"]
-- Decompile time: 5.26 ms

local Parent = script:FindFirstAncestor("AvatarExperienceCatalog").Parent
local React = require(Parent.React)
local Foundation = require(Parent.Foundation)
local FoundationProvider = Foundation.FoundationProvider
local ColorMode = Foundation.Enums.ColorMode
local Device = Foundation.Enums.Device
local Rodux = require(Parent.Rodux)
local RoactRodux = require(Parent.RoactRodux)
local LocalizationProvider = require(Parent.Localization).LocalizationProvider
local AppStyleProvider = require(Parent.UIBlox).App.Style.AppStyleProvider
local DesignTokenProvider = require(Parent.Dev.Style).DesignTokenProvider
local ReactRoblox = require(Parent.Dev.ReactRoblox)
local Localization = require(Parent.Dev.AppLocales).Localization
local AppStyleProvider_2 = (require(Parent.Dev.Style)).AppStyleProvider

local function createStore() -- Line: 19; upvalues: Rodux (val)
    return Rodux.Store.new(
        Rodux.createReducer(
            {},
            {}
        )
    )
end

local u53 = {Light = ColorMode.Light, Dark = ColorMode.Dark}
local u56 = {Console = Device.Console, Desktop = Device.Desktop}
local u59 = {
    Default = {themeName = "Dark", fontName = "Gotham"},
    Light = {themeName = "Light", fontName = "Gotham"},
    Dark = {themeName = "Dark", fontName = "Gotham"},
}

return {
    name = "AvatarExperienceCatalog",
    roact = React,
    reactRoblox = ReactRoblox,
    mapStory = function(a1)
        -- Line: 48
        -- upvalues: u53 (val), React (val), LocalizationProvider (val), Localization (val), AppStyleProvider (val)
        -- upvalues: u59 (val), AppStyleProvider_2 (val), RoactRodux (val), createStore (val), DesignTokenProvider (val)
        -- upvalues: FoundationProvider (val), u56 (val)
        return function(a1_2)
            -- Line: 49
            -- upvalues: u53 (upval), React (upval), LocalizationProvider (upval), Localization (upval)
            -- upvalues: AppStyleProvider (upval), u59 (upval), AppStyleProvider_2 (upval), RoactRodux (upval)
            -- upvalues: createStore (upval), DesignTokenProvider (upval), FoundationProvider (upval), u56 (upval)
            -- upvalues: a1 (val)
            local v1 = u53[a1_2.theme]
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
            local v4 = {localization = Localization.new("en-us")}
            local v5 = {}
            local createElement_4 = React.createElement
            local v6 = {}
            local Default = a1_2 and u59[a1_2.theme] or u59.Default
            v6.style = Default
            local v7 = {}
            local createElement_5 = React.createElement
            local v8 = {}
            local Default_2 = a1_2 and u59[a1_2.theme] or u59.Default
            v8.style = Default_2
            local v9 = {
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
                                        device = u56[a1_2.platform],
                                        preferences = a1_2.settings,
                                    },
                                    {Child = React.createElement(a1, a1_2)}
                                ),
                            }
                        ),
                    }
                ),
            }
            v7.StyleProvider = createElement_5(AppStyleProvider_2, v8, v9)
            v5.AppStyleProvider = createElement_4(AppStyleProvider, v6, v7)
            v3.LocalizationProvider = createElement_3(LocalizationProvider, v4, v5)

            return createElement("Frame", v2, v3)
        end
    end,
}