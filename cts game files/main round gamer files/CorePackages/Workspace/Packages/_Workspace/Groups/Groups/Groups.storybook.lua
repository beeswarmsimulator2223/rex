-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.Groups.Groups["Groups.storybook"]
-- Decompile time: 4.17 ms

local Groups = script:FindFirstAncestor("Groups")
local Parent = Groups.Parent
local React = require(Parent.React)
local ReactRoblox = require(Parent.Dev.ReactRoblox)
local UIBlox = require(Parent.UIBlox)
local Rodux = require(Parent.Dev.Rodux)
local RoactRodux = require(Parent.Dev.RoactRodux)
local DesignTokenProvider = require(Parent.Style).DesignTokenProvider
local LocalizationProvider = require(Parent.Localization).LocalizationProvider
local FoundationProvider = require(Parent.Foundation).FoundationProvider
local Signal = (require(Parent.AppCommonLib)).Signal

UIBlox.init(require(Parent.Dev.RobloxAppUIBloxConfig))

local AppStyleProvider = UIBlox.App.Style.AppStyleProvider

local function createStore() -- Line: 27; upvalues: Rodux (val)
    return Rodux.Store.new(
        Rodux.createReducer(
            {},
            {}
        ),
        nil,
        {Rodux.thunkMiddleware}
    )
end

local u50 = {
    Default = {themeName = "Dark", fontName = "Gotham"},
    Light = {themeName = "Light", fontName = "Gotham"},
    Dark = {themeName = "Dark", fontName = "Gotham"},
}
local u54 = {}

function u54.Format(a1, a2) -- Line: 48; types: a2: string
    return a2
end

function u54.GetLocale() -- Line: 51
    return "en-us"
end

u54.changed = Signal.new()

return {
    name = Groups and Groups.Name or "Groups",
    storyRoot = Groups,
    roact = React,
    reactRoblox = ReactRoblox,
    mapStory = function(a1)
        -- Line: 62
        -- upvalues: u50 (val), React (val), LocalizationProvider (val), u54 (val), FoundationProvider (val)
        -- upvalues: AppStyleProvider (val), RoactRodux (val), createStore (val), DesignTokenProvider (val)
        return function(a1_2)
            -- Line: 63
            -- upvalues: u50 (upval), React (upval), LocalizationProvider (upval), u54 (upval)
            -- upvalues: FoundationProvider (upval), AppStyleProvider (upval), RoactRodux (upval), createStore (upval)
            -- upvalues: DesignTokenProvider (upval), a1 (val)
            local Default = a1_2 and u50[a1_2.theme] or u50.Default
            return React.createElement(
                LocalizationProvider,
                {localization = u54},
                {
                    FoundationProvider = React.createElement(
                        FoundationProvider,
                        {device = "Desktop", colorMode = Default.themeName},
                        {
                            AppStyleProvider = React.createElement(
                                AppStyleProvider,
                                {style = Default},
                                {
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
                            ),
                        }
                    ),
                }
            )
        end
    end,
}