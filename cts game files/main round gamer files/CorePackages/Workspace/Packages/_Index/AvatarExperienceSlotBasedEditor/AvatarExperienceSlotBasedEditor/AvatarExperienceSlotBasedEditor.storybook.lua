-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.AvatarExperienceSlotBasedEditor.AvatarExperienceSlotBasedEditor["AvatarExperienceSlotBasedEditor.storybook"]
-- Decompile time: 3.34 ms

local AvatarExperienceSlotBasedEditor = script:FindFirstAncestor("AvatarExperienceSlotBasedEditor")
local Parent = AvatarExperienceSlotBasedEditor.Parent
local React = require(Parent.React)
local ReactRoblox = require(Parent.ReactRoblox)
local UIBlox = require(Parent.UIBlox)
local DesignTokenProvider = require(Parent.Style).DesignTokenProvider
local LocalizationProvider = require(Parent.Localization).LocalizationProvider
local Localization = require(Parent.Dev.AppLocales).Localization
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

local u52 = {Light = ColorMode.Light, Dark = ColorMode.Dark}
local u55 = {Console = Device.Console, Desktop = Device.Desktop}
local u58 = {
    Default = {themeName = "Dark", fontName = "Gotham"},
    Light = {themeName = "Light", fontName = "Gotham"},
    Dark = {themeName = "Dark", fontName = "Gotham"},
}

return {
    name = "AvatarExperienceSlotBasedEditor",
    storyRoot = AvatarExperienceSlotBasedEditor,
    roact = React,
    reactRoblox = ReactRoblox,
    mapStory = function(a1)
        -- Line: 59
        -- upvalues: u52 (val), React (val), LocalizationProvider (val), Localization (val), AppStyleProvider (val)
        -- upvalues: u58 (val), RoactRodux (val), createStore (val), DesignTokenProvider (val), FoundationProvider (val)
        -- upvalues: u55 (val)
        return function(a1_2)
            -- Line: 60
            -- upvalues: u52 (upval), React (upval), LocalizationProvider (upval), Localization (upval)
            -- upvalues: AppStyleProvider (upval), u58 (upval), RoactRodux (upval), createStore (upval)
            -- upvalues: DesignTokenProvider (upval), FoundationProvider (upval), u55 (upval), a1 (val)
            local v1 = u52[a1_2.theme]
            local createElement = React.createElement
            local v2 = LocalizationProvider
            local v3 = {localization = Localization.new("en-us")}
            local v4 = {}
            local createElement_2 = React.createElement
            local v5 = {}
            local Default = a1_2 and u58[a1_2.theme] or u58.Default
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
                                        device = u55[a1_2.platform],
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