-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.AvatarExperienceUIKit.AvatarExperienceUIKit["AvatarExperienceUIKit.storybook"]
-- Decompile time: 4.30 ms

local Parent = script:FindFirstAncestor("AvatarExperienceUIKit").Parent
local UIBlox = require(Parent.UIBlox)

UIBlox.init(require(Parent.Dev.RobloxAppUIBloxConfig))

local React = require(Parent.React)
local Foundation = require(Parent.Foundation)
local FoundationProvider = Foundation.FoundationProvider
local ColorMode = Foundation.Enums.ColorMode
local Device = Foundation.Enums.Device
local Rodux = require(Parent.Dev.Rodux)
local DesignTokenProvider = require(Parent.Style).DesignTokenProvider
local RoactRodux = require(Parent.Dev.RoactRodux)
local AppStyleProvider = require(Parent.Style).AppStyleProvider
local AppStyleProvider_2 = UIBlox.App.Style.AppStyleProvider
local ReactRoblox = require(Parent.Dev.ReactRoblox)
local LocalizationProvider = (require(Parent.Localization)).LocalizationProvider

local function createLocalization() -- Line: 19
    return {
        Format = function(a1, a2) -- Line: 21; types: a2: string
            return a2
        end,
        GetLocale = function() -- Line: 24
            return "locale"
        end,
    }
end

local function createStore() -- Line: 30; upvalues: Rodux (val)
    return Rodux.Store.new(
        Rodux.createReducer(
            {},
            {}
        )
    )
end

local u55 = {Light = ColorMode.Light, Dark = ColorMode.Dark}
local u58 = {Console = Device.Console, Desktop = Device.Desktop}
local u61 = {
    Default = {themeName = "Dark", fontName = "Gotham"},
    Light = {themeName = "Light", fontName = "Gotham"},
    Dark = {themeName = "Dark", fontName = "Gotham"},
}

return {
    name = "UIKit",
    group = "AvatarExperience",
    roact = React,
    reactRoblox = ReactRoblox,
    mapStory = function(a1)
        -- Line: 59
        -- upvalues: u55 (val), React (val), RoactRodux (val), createStore (val), FoundationProvider (val), u58 (val)
        -- upvalues: AppStyleProvider_2 (val), u61 (val), AppStyleProvider (val), DesignTokenProvider (val)
        -- upvalues: LocalizationProvider (val), createLocalization (val)
        return function(a1_2)
            -- Line: 60
            -- upvalues: u55 (upval), React (upval), RoactRodux (upval), createStore (upval), FoundationProvider (upval)
            -- upvalues: u58 (upval), a1 (val), AppStyleProvider_2 (upval), u61 (upval), AppStyleProvider (upval)
            -- upvalues: DesignTokenProvider (upval), LocalizationProvider (upval), createLocalization (upval)
            local v1, v2, v3, v4, v5
            local v6 = u55[a1_2.theme]

            if not a1_2.definition.foundationOnly then
                v2 = {}
                local createElement_3 = React.createElement
                v3 = {}
                local Default = a1_2 and u61[a1_2.theme] or u61.Default
                v3.style = Default
                v4 = {}
                local createElement_4 = React.createElement
                v5 = {}
                local Default_2 = a1_2 and u61[a1_2.theme] or u61.Default
                v5.style = Default_2
                v1 = {}
                local createElement_5 = React.createElement
                local StoreProvider_2 = RoactRodux.StoreProvider
                local v7 = {store = createStore()}
                local v8 = {}
                local createElement_6 = React.createElement
                local v9 = {}
                local createElement_7 = React.createElement
                local v10 = {
                    colorMode = v6,
                    device = u58[a1_2.platform],
                    preferences = a1_2.settings,
                }
                local settings_2 = a1_2.settings and a1_2.settings.scale
                v10.scale = settings_2
                local v11 = {Child = React.createElement(a1, a1_2)}
                v9.FoundationProvider = createElement_7(FoundationProvider, v10, v11)
                v8.DesignTokenProvider = createElement_6(
                    DesignTokenProvider,
                    {tokenMappers = {}},
                    v9
                )
                v1.StoreProvider = createElement_5(StoreProvider_2, v7, v8)
                v4.StyleProvider = createElement_4(AppStyleProvider, v5, v1)
                v2.AppStyleProvider = createElement_3(AppStyleProvider_2, v3, v4)
            else
                v2 = {}
                local createElement = React.createElement
                local StoreProvider = RoactRodux.StoreProvider
                v3 = {store = createStore()}
                v4 = {}
                local createElement_2 = React.createElement
                v5 = {
                    colorMode = v6,
                    device = u58[a1_2.platform],
                    preferences = a1_2.settings,
                }
                local settings = a1_2.settings and a1_2.settings.scale
                v5.scale = settings
                v1 = {Child = React.createElement(a1, a1_2)}
                v4.FoundationProvider = createElement_2(FoundationProvider, v5, v1)
                v2.StoreProvider = createElement(StoreProvider, v3, v4)
            end

            return React.createElement(
                "Frame",
                {
                    BackgroundTransparency = 1,
                    AutomaticSize = Enum.AutomaticSize.Y,
                    Size = UDim2.fromScale(1, 0),
                },
                {
                    UIPadding = React.createElement(
                        "UIPadding",
                        {
                            PaddingTop = UDim.new(0, 10),
                            PaddingBottom = UDim.new(0, 10),
                            PaddingLeft = UDim.new(0, 10),
                            PaddingRight = UDim.new(0, 10),
                        }
                    ),
                    LocalizationProvider = React.createElement(
                        LocalizationProvider,
                        {localization = createLocalization()},
                        v2
                    ),
                }
            )
        end
    end,
}