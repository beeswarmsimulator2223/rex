-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AvatarWorkshop.AvatarWorkshop["AvatarWorkshop.storybook"]
-- Decompile time: 1.89 ms

local AvatarWorkshop = script:FindFirstAncestor("AvatarWorkshop")
local Parent = AvatarWorkshop.Parent
local React = require(Parent.React)
local ReactRoblox = require(Parent.ReactRoblox)
local ContextProviders = require(AvatarWorkshop.Internal.ContextProviders)

return {
    name = AvatarWorkshop.Name,
    roact = React,
    reactRoblox = ReactRoblox,
    storyRoots = {AvatarWorkshop},
    mapStory = function(a1) -- Line: 14; upvalues: React (val), ContextProviders (val)
        return function(a1_2) -- Line: 15; upvalues: React (upval), ContextProviders (upval), a1 (val)
            return React.createElement(
                ContextProviders,
                {theme = a1_2.theme, overlayGui = a1_2.focus},
                React.createElement(a1, a1_2)
            )
        end
    end,
}