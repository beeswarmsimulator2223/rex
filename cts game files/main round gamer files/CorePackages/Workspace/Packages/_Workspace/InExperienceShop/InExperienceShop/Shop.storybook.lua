-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.InExperienceShop.InExperienceShop["Shop.storybook"]
-- Decompile time: 3.05 ms

local InExperienceShop = script:FindFirstAncestor("InExperienceShop")
local Parent = InExperienceShop.Parent
local React = require(Parent.React)
local ReactRoblox = require(Parent.ReactRoblox)
local ContextProviders = require(InExperienceShop.Internal.ContextProviders)

return {
    name = InExperienceShop.Name,
    roact = React,
    reactRoblox = ReactRoblox,
    storyRoots = {InExperienceShop.Components},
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