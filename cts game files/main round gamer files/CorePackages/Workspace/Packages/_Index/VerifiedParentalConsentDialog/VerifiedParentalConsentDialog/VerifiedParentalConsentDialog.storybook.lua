-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.VerifiedParentalConsentDialog.VerifiedParentalConsentDialog["VerifiedParentalConsentDialog.storybook"]
-- Decompile time: 4.63 ms

local VerifiedParentalConsentDialog = script:FindFirstAncestor("VerifiedParentalConsentDialog")
local Parent = VerifiedParentalConsentDialog.Parent
local React = require(Parent.React)
local ReactRoblox = require(Parent.ReactRoblox)
local UIBlox = require(Parent.UIBlox)
local DesignTokenProvider = require(Parent.Style).DesignTokenProvider
local LocalizationProvider = require(Parent.Localization).LocalizationProvider
local Localization = require(Parent.RobloxAppLocales).Localization
local RoactRodux = require(Parent.RoactRodux)
local Rodux = require(Parent.Rodux)

UIBlox.init(require(Parent.Dev.RobloxAppUIBloxConfig))

local AppStyleProvider = UIBlox.App.Style.AppStyleProvider

local function createStore() -- Line: 16; upvalues: Rodux (val)
    return Rodux.Store.new(
        Rodux.createReducer(
            {},
            {}
        ),
        nil,
        {(Rodux.makeThunkMiddleware({}))}
    )
end

local u43 = {
    Default = {themeName = "Dark", fontName = "Gotham"},
    Light = {themeName = "Light", fontName = "Gotham"},
    Dark = {themeName = "Dark", fontName = "Gotham"},
}

return {
    name = "VerifiedParentalConsentDialog",
    storyRoot = VerifiedParentalConsentDialog,
    roact = React,
    reactRoblox = ReactRoblox,
    mapStory = function(a1)
        -- Line: 43
        -- upvalues: React (val), LocalizationProvider (val), Localization (val), AppStyleProvider (val), u43 (val)
        -- upvalues: RoactRodux (val), createStore (val), DesignTokenProvider (val)
        return function(a1_2)
            -- Line: 44
            -- upvalues: React (upval), LocalizationProvider (upval), Localization (upval), AppStyleProvider (upval)
            -- upvalues: u43 (upval), RoactRodux (upval), createStore (upval), DesignTokenProvider (upval), a1 (val)
            local createElement = React.createElement
            local v1 = LocalizationProvider
            local v2 = {localization = Localization.new("en-us")}
            local v3 = {}
            local createElement_2 = React.createElement
            local v4 = {}
            local Default = a1_2 and u43[a1_2.theme] or u43.Default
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