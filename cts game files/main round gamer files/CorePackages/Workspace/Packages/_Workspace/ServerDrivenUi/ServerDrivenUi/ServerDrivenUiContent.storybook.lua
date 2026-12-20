-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.ServerDrivenUi.ServerDrivenUi["ServerDrivenUiContent.storybook"]
-- Decompile time: 4.26 ms

local Parent = script:FindFirstAncestor("ServerDrivenUi").Parent
local React = require(Parent.React)
local Rodux = require(Parent.Rodux)
local Foundation = require(Parent.Foundation)
local FoundationProvider = Foundation.FoundationProvider
local ColorMode = Foundation.Enums.ColorMode
local Device = Foundation.Enums.Device
local ReactRoblox = require(Parent.Dev.ReactRoblox)
local RoactRodux = require(Parent.Dev.RoactRodux)
local u28 = {Light = ColorMode.Light, Dark = ColorMode.Dark}
local new = Rodux.Store.new
local v1 = {
    ScreenSize = Vector2.new(1920, 1080),
    TopBar = {topBarHeight = 10},
    GlobalGuiInset = {bottom = 0, left = 0, right = 0, top = 0},
    GamesProductInfoKey = {},
    PlayabilityStatus = {},
    FetchingStatus = {},
    GameDetails = {},
    Personalization = {GameInfosKey = {}},
    GameIconsKey = {},
    UserGameVotes = {},
    AgeRecommendations = {},
    ShowAgeVerificationOverlay = {},
}
local u52 = new(
    function(a1) -- Line: 17
        return a1
    end,
    v1,
    {}
)

return {
    name = "ServerDrivenUiContent",
    roact = React,
    reactRoblox = ReactRoblox,
    mapStory = function(a1)
        -- Line: 34
        -- upvalues: React (val), RoactRodux (val), u52 (val), FoundationProvider (val), u28 (val), Device (val)
        return function(a1_2)
            -- Line: 35
            -- upvalues: React (upval), RoactRodux (upval), u52 (upval), FoundationProvider (upval), u28 (upval)
            -- upvalues: Device (upval), a1 (val)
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
            local v4 = {
                colorMode = u28[a1_2.theme],
                device = Device[a1_2.platform],
                preferences = a1_2.settings,
            }
            local settings = a1_2.settings and a1_2.settings.scale
            v4.scale = settings
            local v5 = {Child = React.createElement(a1, a1_2)}
            v3.FoundationContext = createElement_4(FoundationProvider, v4, v5)
            v2.StoreProvider = createElement_3(
                StoreProvider,
                {store = u52},
                v3
            )

            return createElement("Frame", v1, v2)
        end
    end,
    storyRoot = script.Parent.Content,
}