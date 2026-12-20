-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AvatarSwitcher.AvatarSwitcher["AvatarSwitcher.storybook"]
-- Decompile time: 2.35 ms

local AvatarSwitcher = script:FindFirstAncestor("AvatarSwitcher")
local Parent = AvatarSwitcher.Parent
local React = require(Parent.React)
local ReactRoblox = require(Parent.ReactRoblox)
local ContextProviders = require(AvatarSwitcher.Internal.ContextProviders)

return {
    name = AvatarSwitcher.Name,
    roact = React,
    reactRoblox = ReactRoblox,
    storyRoots = {AvatarSwitcher.Components},
    mapStory = function(a1) -- Line: 16; upvalues: React (val), ContextProviders (val)
        return function(a1_2) -- Line: 17; upvalues: React (upval), ContextProviders (upval), a1 (val)
            return React.createElement(
                ContextProviders,
                {theme = a1_2.theme, overlayGui = a1_2.focus},
                React.createElement(a1, a1_2)
            )
        end
    end,
}