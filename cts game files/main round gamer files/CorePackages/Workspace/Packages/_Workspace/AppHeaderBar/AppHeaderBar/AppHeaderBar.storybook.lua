-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AppHeaderBar.AppHeaderBar["AppHeaderBar.storybook"]
-- Decompile time: 4.59 ms

local AppHeaderBar = script:FindFirstAncestor("AppHeaderBar")
local Parent = AppHeaderBar.Parent
local RoactCompat = require(Parent.Dev.RoactCompat)
local React = require(Parent.React)
local RobloxAppUIBloxConfig = require(Parent.Dev.RobloxAppUIBloxConfig)
local UIBlox = require(Parent.UIBlox)

UIBlox.init(RobloxAppUIBloxConfig)

local ColorMode = require(Parent.Foundation).Enums.ColorMode
local AppStyleProvider = UIBlox.App.Style.AppStyleProvider
local Constants = UIBlox.App.Style.Constants
local Light = ColorMode.Light
local Dark = ColorMode.Dark
local Gotham = Constants.FontName.Gotham

RoactCompat.setGlobalConfig({elementTracing = true})

local u41 = {Default = {themeName = Light, fontName = Gotham}}
u41.Light = {themeName = Light, fontName = Gotham}
u41.Dark = {themeName = Dark, fontName = Gotham}
local u45 = {Console = Constants.DeviceType.Console, Desktop = Constants.DeviceType.Desktop}

return {
    name = "AppHeaderBar",
    storyRoots = {AppHeaderBar},
    roact = RoactCompat,
    mapStory = function(a1) -- Line: 48; upvalues: u41 (val), React (val), AppStyleProvider (val), u45 (val)
        return function(a1_2)
            -- Line: 49
            -- upvalues: u41 (upval), React (upval), AppStyleProvider (upval), u45 (upval), a1 (val)
            local v1 = u41[a1_2.theme]
            return React.createElement(
                AppStyleProvider,
                {
                    style = {
                        themeName = v1.themeName,
                        fontName = v1.fontName,
                        deviceType = u45[a1_2.platform],
                        settings = a1_2.settings,
                    },
                },
                {Child = React.createElement(a1, a1_2)}
            )
        end
    end,
}