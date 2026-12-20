-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.TextChannelWindow.TextChannelWindow["init.storybook"]
-- Decompile time: 3.79 ms

local TextChannelWindow = script:FindFirstAncestor("TextChannelWindow")
local Parent = TextChannelWindow.Parent
local React = require(Parent.React)
local ReactRoblox = require(Parent.ReactRoblox)
local FoundationProvider = (require(Parent.Foundation)).FoundationProvider

return {
    name = TextChannelWindow.Name,
    roact = React,
    reactRoblox = ReactRoblox,
    storyRoots = {TextChannelWindow},
    mapStory = function(a1) -- Line: 17; upvalues: React (val), FoundationProvider (val)
        return function(a1_2) -- Line: 18; upvalues: React (upval), FoundationProvider (upval), a1 (val)
            return React.createElement(
                FoundationProvider,
                {colorMode = a1_2 and a1_2.theme, device = a1_2 and a1_2.platform},
                React.createElement(a1, a1_2)
            )
        end
    end,
}