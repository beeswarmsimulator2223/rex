-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AvatarExperienceInspectAndBuy.AvatarExperienceInspectAndBuy["AvatarExperienceInspectAndBuy.storybook"]
-- Decompile time: 8.90 ms

local AvatarExperienceInspectAndBuy = script:FindFirstAncestor("AvatarExperienceInspectAndBuy")
local Parent = AvatarExperienceInspectAndBuy.Parent
local React = require(Parent.React)
local ReactRoblox = require(Parent.Dev.ReactRoblox)
local UIBlox = require(Parent.UIBlox)
local DesignTokenProvider = require(Parent.Style).DesignTokenProvider
local LocalizationProvider = require(Parent.Localization).LocalizationProvider
local RoactRodux = require(Parent.RoactRodux)
local Rodux = require(Parent.Rodux)
local Foundation = require(Parent.Foundation)
local FoundationProvider = Foundation.FoundationProvider
local ColorMode = Foundation.Enums.ColorMode
local Device = Foundation.Enums.Device

UIBlox.init(require(Parent.Dev.RobloxAppUIBloxConfig))

local AppStyleProvider = UIBlox.App.Style.AppStyleProvider

local function createLocalization() -- Line: 23
    return {
        Format = function(a1, a2) -- Line: 25; types: a2: string
            return a2
        end,
        GetLocale = function() -- Line: 28
            return "locale"
        end,
    }
end

local function createStore() -- Line: 34; upvalues: Rodux (val)
    return Rodux.Store.new(
        Rodux.createReducer(
            {},
            {}
        ),
        nil,
        {(Rodux.makeThunkMiddleware({}))}
    )
end

local u49 = {Light = ColorMode.Light, Dark = ColorMode.Dark}
local u52 = {Console = Device.Console, Desktop = Device.Desktop}
local u55 = {
    Default = {themeName = "Dark", fontName = "Gotham"},
    Light = {themeName = "Light", fontName = "Gotham"},
    Dark = {themeName = "Dark", fontName = "Gotham"},
}

return {
    name = "AvatarExperienceInspectAndBuy",
    storyRoot = AvatarExperienceInspectAndBuy,
    roact = React,
    reactRoblox = ReactRoblox,
    mapStory = function(a1)
        -- Line: 71
        -- upvalues: u49 (val), React (val), LocalizationProvider (val), createLocalization (val)
        -- upvalues: AppStyleProvider (val), u55 (val), RoactRodux (val), createStore (val), DesignTokenProvider (val)
        -- upvalues: FoundationProvider (val), u52 (val)
        return function(a1_2)
            -- Line: 72
            -- upvalues: u49 (upval), React (upval), LocalizationProvider (upval), createLocalization (upval)
            -- upvalues: AppStyleProvider (upval), u55 (upval), RoactRodux (upval), createStore (upval)
            -- upvalues: DesignTokenProvider (upval), FoundationProvider (upval), u52 (upval), a1 (val)
            local v1 = u49[a1_2.theme]
            local createElement = React.createElement
            local v2 = LocalizationProvider
            local v3 = {localization = createLocalization()}
            local v4 = {}
            local createElement_2 = React.createElement
            local v5 = {}
            local Default = a1_2 and u55[a1_2.theme] or u55.Default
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
                                        device = u52[a1_2.platform],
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