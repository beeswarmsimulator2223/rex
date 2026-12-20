-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.RobloxSubscriptionPurchaseApp.RobloxSubscriptionPurchaseApp.Stories["RobloxSubscriptionPurchaseApp.storybook"]
-- Decompile time: 5.20 ms

local Parent = script:FindFirstAncestor("RobloxSubscriptionPurchaseApp").Parent
local React = require(Parent.React)
local ReactRoblox = require(Parent.ReactRoblox)
local UIBlox = require(Parent.UIBlox)
local DesignTokenProvider = require(Parent.Style).DesignTokenProvider
local LocalizationProvider = require(Parent.Localization).LocalizationProvider
local Localization = require(Parent.AppLocales).Localization
local RoactRodux = require(Parent.RoactRodux)
local Rodux = require(Parent.Rodux)

pcall(function() -- Line: 13; upvalues: UIBlox (val), Parent (val)
    UIBlox.init(require(Parent.Dev.RobloxAppUIBloxConfig))
end)

local AppStyleProvider = UIBlox.App.Style.AppStyleProvider

local function createStore() -- Line: 18; upvalues: Rodux (val)
    return Rodux.Store.new(
        Rodux.createReducer(
            {},
            {}
        ),
        nil,
        {(Rodux.makeThunkMiddleware({}))}
    )
end

local u40 = {
    Default = {themeName = "Dark", fontName = "Gotham"},
    Light = {themeName = "Light", fontName = "Gotham"},
    Dark = {themeName = "Dark", fontName = "Gotham"},
}

return {
    name = "RobloxSubscriptionPurchaseApp",
    storyRoot = script.Parent.Parent,
    roact = React,
    reactRoblox = ReactRoblox,
    mapStory = function(a1)
        -- Line: 45
        -- upvalues: React (val), LocalizationProvider (val), Localization (val), AppStyleProvider (val), u40 (val)
        -- upvalues: RoactRodux (val), createStore (val), DesignTokenProvider (val)
        return function(a1_2)
            -- Line: 46
            -- upvalues: React (upval), LocalizationProvider (upval), Localization (upval), AppStyleProvider (upval)
            -- upvalues: u40 (upval), RoactRodux (upval), createStore (upval), DesignTokenProvider (upval), a1 (val)
            local createElement = React.createElement
            local v1 = LocalizationProvider
            local v2 = {localization = Localization.new("en-us")}
            local v3 = {}
            local createElement_2 = React.createElement
            local v4 = {}
            local Default = a1_2 and u40[a1_2.theme] or u40.Default
            v4.style = Default
            local v5 = {
                StoreProvider = React.createElement(
                    RoactRodux.StoreProvider,
                    {store = createStore()},
                    {
                        DesignTokenProvider = React.createElement(
                            DesignTokenProvider,
                            {tokenMappers = {}},
                            {Child = React.createElement(a1, a1_2)}
                        ),
                    }
                ),
            }
            v3.AppStyleProvider = createElement_2(AppStyleProvider, v4, v5)

            return createElement(v1, v2, v3)
        end
    end,
}