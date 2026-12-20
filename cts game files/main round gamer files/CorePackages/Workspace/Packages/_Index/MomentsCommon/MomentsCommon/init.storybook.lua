-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.MomentsCommon.MomentsCommon["init.storybook"]
-- Decompile time: 0.98 ms

local MomentsCommon = script:FindFirstAncestor("MomentsCommon")
local Parent = MomentsCommon.Parent
local Foundation = require(Parent.Foundation)
local React = require(Parent.React)
local ReactRoblox = require(Parent.Dev.ReactRoblox)
local u16 = {
    Default = Foundation.Enums.ColorMode.Dark,
    Light = Foundation.Enums.ColorMode.Light,
    Dark = Foundation.Enums.ColorMode.Dark,
}

return {
    name = MomentsCommon.Name,
    roact = React,
    reactRoblox = ReactRoblox,
    storyRoot = MomentsCommon,
    mapStory = function(a1) -- Line: 19; upvalues: u16 (val), React (val), Foundation (val)
        return function(a1_2) -- Line: 20; upvalues: u16 (upval), React (upval), Foundation (upval), a1 (val)
            return React.createElement(
                Foundation.FoundationProvider,
                {colorMode = a1_2 and u16[a1_2.theme] or u16.Default},
                {Child = React.createElement(a1, a1_2)}
            )
        end
    end,
}