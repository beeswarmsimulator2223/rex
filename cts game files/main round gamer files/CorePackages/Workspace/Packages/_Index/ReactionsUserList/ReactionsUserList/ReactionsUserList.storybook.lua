-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.ReactionsUserList.ReactionsUserList["ReactionsUserList.storybook"]
-- Decompile time: 5.37 ms

local ReactionsUserList = script:FindFirstAncestor("ReactionsUserList")
local Parent = ReactionsUserList.Parent
local Foundation = require(Parent.Foundation)
local React = require(Parent.React)
local Localization = require(Parent.Dev.Localization)
local ReactRoblox = require(Parent.Dev.ReactRoblox)
local RoactNavigation = require(Parent.Dev.RoactNavigation)
local RoactRodux = require(Parent.Dev.RoactRodux)
local RobloxAppLocales = require(Parent.Dev.RobloxAppLocales)
local Rodux = require(Parent.Dev.Rodux)
local ColorMode = Foundation.Enums.ColorMode
local Device = Foundation.Enums.Device
local FoundationProvider = Foundation.FoundationProvider
local LocalizationProvider = Localization.LocalizationProvider
local useStyleSheet = Foundation.Hooks.useStyleSheet

local function StyleLinkPortal(a1)
    -- Line: 20
    -- upvalues: useStyleSheet (val), ReactRoblox (val), React (val)
    -- types: a1: table
    return ReactRoblox.createPortal(
        React.createElement(
            "StyleLink",
            {StyleSheet = useStyleSheet()}
        ),
        a1.overlay
    )
end

local function createStore() -- Line: 31; upvalues: Rodux (val)
    return Rodux.Store.new(
        function(a1) -- Line: 32
            return a1
        end,
        {
            ScreenSize = Vector2.new(600, 600),
            TopBar = {topBarHeight = 0},
            GlobalGuiInset = {left = 0, top = 0, right = 0, bottom = 0},
        },
        {Rodux.thunkMiddleware}
    )
end

local u46 = {state = {routeName = "appPage"}}

function u46.isFocused() -- Line: 43
    return true
end

function u46.addListener() -- Line: 46
    return {
        remove = function() -- Line: 47
        end,
    }
end

function u46.getParam(a1, a2) -- Line: 49
    return a2
end

function u46.navigate() -- Line: 52
end

local u55 = RobloxAppLocales.Localization.new("en-us")

return {
    name = ReactionsUserList.Name,
    roact = React,
    reactRoblox = ReactRoblox,
    mapStory = function(a1)
        -- Line: 61
        -- upvalues: React (val), FoundationProvider (val), ColorMode (val), Device (val), StyleLinkPortal (val)
        -- upvalues: LocalizationProvider (val), u55 (val), RoactRodux (val), createStore (val), RoactNavigation (val)
        -- upvalues: u46 (val)
        return function(a1_2)
            -- Line: 62
            -- upvalues: React (upval), FoundationProvider (upval), ColorMode (upval), Device (upval)
            -- upvalues: StyleLinkPortal (upval), LocalizationProvider (upval), u55 (upval), RoactRodux (upval)
            -- upvalues: createStore (upval), RoactNavigation (upval), u46 (upval), a1 (val)
            local v1 = React.useRef(nil)

            if v1.current == nil then
                local Frame = Instance.new("Frame")
                Frame.Name = "FoundationOverlay"
                Frame.Size = UDim2.fromScale(1, 1)
                Frame.BackgroundTransparency = 1
                Frame.ZIndex = 1000
                v1.current = Frame
            end

            local current = v1.current

            if current.Parent ~= a1_2.focus then
                current.Parent = a1_2.focus
            end

            local v2 = {current}
            React.useEffect(
                function() -- Line: 78; upvalues: current (val)
                    return function() -- Line: 79; upvalues: current (upval)
                        current:Destroy()
                    end
                end,
                v2
            )

            local createElement = React.createElement
            local v3 = FoundationProvider
            v2 = {}
            local Dark = ColorMode[a1_2.theme] or ColorMode.Dark
            v2.colorMode = Dark
            local Desktop = Device[a1_2.platform] or Device.Desktop
            v2.device = Desktop
            v2.overlayGui = current
            local v4 = {
                StyleLink = React.createElement(
                    StyleLinkPortal,
                    {overlay = current}
                ),
            }
            local createElement_3 = React.createElement
            local v5 = LocalizationProvider
            local v6 = {}
            local createElement_4 = React.createElement
            local StoreProvider = RoactRodux.StoreProvider
            local v7 = {store = createStore()}
            local v8 = {}
            local createElement_5 = React.createElement
            local Provider = RoactNavigation.Provider
            local v9 = {Story = React.createElement(a1, a1_2)}
            v8.Navigation = createElement_5(
                Provider,
                {value = u46},
                v9
            )
            v6.Store = createElement_4(StoreProvider, v7, v8)
            v4.Localization = createElement_3(
                v5,
                {localization = u55},
                v6
            )

            return createElement(v3, v2, v4)
        end
    end,
    storyRoots = {ReactionsUserList},
}