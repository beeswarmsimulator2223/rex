-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.AmpV2Wizard.AmpV2Wizard["AmpV2Wizard.storybook"]
-- Decompile time: 3.76 ms

local Parent = script:FindFirstAncestor("AmpV2Wizard").Parent
local Foundation = require(Parent.Foundation)
local React = require(Parent.React)
local ReactRoblox = require(Parent.ReactRoblox)
local UIBlox = require(Parent.UIBlox)

UIBlox.init(require(Parent.Dev.RobloxAppUIBloxConfig))

local AppStyleProvider = UIBlox.App.Style.AppStyleProvider
local RoactAppPolicy = require(Parent.UniversalAppPolicy).RoactAppPolicy
local AppFeaturePolicies = require(Parent.UniversalAppPolicy).AppFeaturePolicies
local Rodux = require(Parent.Dev.Rodux)
local RoactRodux = require(Parent.Dev.RoactRodux)
local LocalizationProvider = require(Parent.Localization).LocalizationProvider
local Localization = (require(Parent.Dev.AppLocales)).Localization
local FoundationProvider = Foundation.FoundationProvider
local new = Rodux.Store.new
local v1 = {ScreenSize = Vector2.new(390, 844)}
local v2 = {Rodux.thunkMiddleware}
local u63 = new(
    function() -- Line: 39
        return {ScreenSize = Vector2.new(390, 844)}
    end,
    v1,
    v2
)
local u66 = Localization.new("en-us")
local u67 = {
    Default = Foundation.Enums.ColorMode.Dark,
    Light = Foundation.Enums.ColorMode.Light,
    Dark = Foundation.Enums.ColorMode.Dark,
}
local u77 = {
    Default = "Desktop",
    Desktop = "Desktop",
    Tablet = "Tablet",
    Phone = "Phone",
    Console = "Console",
}

return {
    name = script.Parent.Name,
    roact = React,
    reactRoblox = ReactRoblox,
    mapStory = function(a1)
        -- Line: 59
        -- upvalues: React (val), RoactAppPolicy (val), AppFeaturePolicies (val), RoactRodux (val), u63 (val)
        -- upvalues: LocalizationProvider (val), u66 (val), FoundationProvider (val), u67 (val), u77 (val)
        -- upvalues: AppStyleProvider (val)
        return function(a1_2)
            -- Line: 60
            -- upvalues: React (upval), RoactAppPolicy (upval), AppFeaturePolicies (upval), RoactRodux (upval)
            -- upvalues: u63 (upval), LocalizationProvider (upval), u66 (upval), FoundationProvider (upval), u67 (upval)
            -- upvalues: u77 (upval), AppStyleProvider (upval), a1 (val)
            local createElement = React.createElement
            local Provider = RoactAppPolicy.Provider
            local v1 = {policy = {AppFeaturePolicies}}
            v1.policyData = {hasWebViewSupportForFAE = true}
            local v2 = {}
            local createElement_2 = React.createElement
            local StoreProvider = RoactRodux.StoreProvider
            local v3 = {}
            local createElement_3 = React.createElement
            local v4 = {}
            local createElement_4 = React.createElement
            local v5 = {}
            local Default = a1_2 and u67[a1_2.theme] or u67.Default
            v5.colorMode = Default
            v5.device = a1_2 and u77[a1_2.platform] or "Desktop"
            local v6 = {}
            local createElement_5 = React.createElement
            local v7 = {}
            local v8 = {fontName = "Gotham"}
            local Default_2 = a1_2 and u67[a1_2.theme] or u67.Default
            v8.themeName = Default_2
            v7.style = v8
            v8 = {Story = React.createElement(a1, a1_2)}
            v6.AppStyle = createElement_5(AppStyleProvider, v7, v8)
            v4.Foundation = createElement_4(FoundationProvider, v5, v6)
            v3.Localization = createElement_3(
                LocalizationProvider,
                {localization = u66},
                v4
            )
            v2.Store = createElement_2(
                StoreProvider,
                {store = u63},
                v3
            )

            return createElement(Provider, v1, v2)
        end
    end,
    storyRoots = {script.Parent},
}