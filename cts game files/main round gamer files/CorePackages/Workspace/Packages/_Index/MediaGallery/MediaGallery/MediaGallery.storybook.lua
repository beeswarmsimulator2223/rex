-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.MediaGallery.MediaGallery["MediaGallery.storybook"]
-- Decompile time: 4.29 ms

local MediaGallery = script:FindFirstAncestor("MediaGallery")
local Parent = MediaGallery.Parent
local React = require(Parent.React)
local ReactRoblox = require(Parent.ReactRoblox)
local Rodux = require(Parent.Dev.Rodux)
local RoactRodux = require(Parent.Dev.RoactRodux)
local RoactNavigation = require(Parent.Dev.RoactNavigation)
local UIBlox = require(Parent.UIBlox)

UIBlox.init(require(Parent.Dev.RobloxAppUIBloxConfig))

local AppStyleProvider = UIBlox.App.Style.AppStyleProvider
local Foundation = require(Parent.Foundation)
local FoundationProvider = Foundation.FoundationProvider
local ColorMode = Foundation.Enums.ColorMode
local Device = Foundation.Enums.Device
local u44 = {Light = ColorMode.Light, Dark = ColorMode.Dark}
local new = Rodux.Store.new
local v1 = {
    ScreenSize = Vector2.new(1920, 1080),
    TopBar = {topBarHeight = 0},
    GlobalGuiInset = {bottom = 0, left = 0, right = 0, top = 0},
}
local u58 = new(
    function(a1) -- Line: 23
        return a1
    end,
    v1,
    {}
)
local u59 = {}

function u59.isFocused() -- Line: 32
    return true
end

function u59.addListener(a1, a2, a3) -- Line: 35
    return {
        remove = function() -- Line: 36
        end,
    }
end

return {
    name = MediaGallery.Name,
    roact = React,
    reactRoblox = ReactRoblox,
    mapStory = function(a1)
        -- Line: 40
        -- upvalues: React (val), RoactRodux (val), u58 (val), RoactNavigation (val), u59 (val)
        -- upvalues: FoundationProvider (val), u44 (val), Device (val), AppStyleProvider (val)
        return function(a1_2)
            -- Line: 41
            -- upvalues: React (upval), RoactRodux (upval), u58 (upval), RoactNavigation (upval), u59 (upval)
            -- upvalues: FoundationProvider (upval), u44 (upval), Device (upval), AppStyleProvider (upval), a1 (val)
            local createElement = React.createElement
            local v1 = {
                BackgroundTransparency = 1,
                AutomaticSize = Enum.AutomaticSize.Y,
                Size = UDim2.fromScale(1, 0),
            }
            local v2 = {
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
            local StoreProvider = RoactRodux.StoreProvider
            local v3 = {}
            local createElement_4 = React.createElement
            local Provider = RoactNavigation.Context.Provider
            local v4 = {}
            local createElement_5 = React.createElement
            local v5 = {
                colorMode = u44[a1_2.theme],
                device = Device[a1_2.platform],
                preferences = a1_2.settings,
            }
            local settings = a1_2.settings and a1_2.settings.scale
            v5.scale = settings
            local v6 = {
                StyleProvider = React.createElement(
                    AppStyleProvider,
                    {style = {themeName = "Dark", fontName = "Gotham"}},
                    {Child = React.createElement(a1, a1_2)}
                ),
            }
            v4.FoundationContext = createElement_5(FoundationProvider, v5, v6)
            v3.NavigationContext = createElement_4(
                Provider,
                {value = u59},
                v4
            )
            v2.StoreProvider = createElement_3(
                StoreProvider,
                {store = u58},
                v3
            )

            return createElement("Frame", v1, v2)
        end
    end,
    storyRoots = {MediaGallery},
}