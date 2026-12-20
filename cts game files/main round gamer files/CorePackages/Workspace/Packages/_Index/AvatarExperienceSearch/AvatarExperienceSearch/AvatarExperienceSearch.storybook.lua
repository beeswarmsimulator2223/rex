-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.AvatarExperienceSearch.AvatarExperienceSearch["AvatarExperienceSearch.storybook"]
-- Decompile time: 2.45 ms

local AvatarExperienceSearch = script:FindFirstAncestor("AvatarExperienceSearch")
local Parent = AvatarExperienceSearch.Parent
local React = require(Parent.React)
local ReactRoblox = require(Parent.ReactRoblox)
local UIBlox = require(Parent.UIBlox)
local DesignTokenProvider = require(Parent.Style).DesignTokenProvider
local LocalizationProvider = require(Parent.Localization).LocalizationProvider
local Localization = require(Parent.AppLocales).Localization
local RoactRodux = require(Parent.RoactRodux)
local Rodux = require(Parent.Rodux)
local Foundation = require(Parent.Foundation)
local FoundationProvider = Foundation.FoundationProvider
local ColorMode = Foundation.Enums.ColorMode
local Device = Foundation.Enums.Device

UIBlox.init(require(Parent.Dev.RobloxAppUIBloxConfig))

local AppStyleProvider = UIBlox.App.Style.AppStyleProvider

local function createStore() -- Line: 22; upvalues: Rodux (val)
    return Rodux.Store.new(
        Rodux.createReducer(
            {},
            {}
        ),
        nil,
        {(Rodux.makeThunkMiddleware({}))}
    )
end

local u51 = {Light = ColorMode.Light, Dark = ColorMode.Dark}
local u54 = {Console = Device.Console, Desktop = Device.Desktop}
local u57 = {
    Default = {themeName = "Dark", fontName = "Gotham"},
    Light = {themeName = "Light", fontName = "Gotham"},
    Dark = {themeName = "Dark", fontName = "Gotham"},
}

return {
    name = "AvatarExperienceSearch",
    storyRoot = AvatarExperienceSearch,
    roact = React,
    reactRoblox = ReactRoblox,
    mapStory = function(a1)
        -- Line: 59
        -- upvalues: u51 (val), React (val), LocalizationProvider (val), Localization (val), AppStyleProvider (val)
        -- upvalues: u57 (val), RoactRodux (val), createStore (val), DesignTokenProvider (val), FoundationProvider (val)
        -- upvalues: u54 (val)
        return function(a1_2)
            -- Line: 60
            -- upvalues: u51 (upval), React (upval), LocalizationProvider (upval), Localization (upval)
            -- upvalues: AppStyleProvider (upval), u57 (upval), RoactRodux (upval), createStore (upval)
            -- upvalues: DesignTokenProvider (upval), FoundationProvider (upval), u54 (upval), a1 (val)
            local v1 = u51[a1_2.theme]
            local createElement = React.createElement
            local v2 = LocalizationProvider
            local v3 = {localization = Localization.new("en-us")}
            local v4 = {}
            local createElement_2 = React.createElement
            local v5 = {}
            local Default = a1_2 and u57[a1_2.theme] or u57.Default
            v5.style = Default
            local v6 = {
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
                                        device = u54[a1_2.platform],
                                        preferences = a1_2.settings,
                                    },
                                    {Child = React.createElement(a1, a1_2)}
                                ),
                            }
                        ),
                    }
                ),
            }
            v4.AppStyleProvider = createElement_2(AppStyleProvider, v5, v6)

            return createElement(v2, v3, v4)
        end
    end,
}