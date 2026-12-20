-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.AppComposition.AppComposition["AppComposition.storybook"]
-- Decompile time: 1.02 ms

local AppComposition = script:FindFirstAncestor("AppComposition")
local Parent = AppComposition.Parent
local React = require(Parent.React)
local Foundation = require(Parent.Foundation)
local ReactRoblox = require(Parent.Dev.ReactRoblox)
local FoundationProvider = Foundation.FoundationProvider

return {
    name = AppComposition.Name,
    roact = React,
    reactRoblox = ReactRoblox,
    mapStory = function(a1) -- Line: 14; upvalues: React (val), FoundationProvider (val)
        return function(a1_2) -- Line: 15; upvalues: React (upval), FoundationProvider (upval), a1 (val)
            return React.createElement(
                FoundationProvider,
                {colorMode = a1_2.theme, device = a1_2.platform},
                React.createElement(a1, a1_2)
            )
        end
    end,
    storyRoots = {AppComposition},
}