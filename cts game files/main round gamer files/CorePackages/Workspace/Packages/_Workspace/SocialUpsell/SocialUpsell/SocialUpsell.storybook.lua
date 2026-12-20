-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.SocialUpsell.SocialUpsell["SocialUpsell.storybook"]
-- Decompile time: 1.29 ms

local SocialUpsell = script:FindFirstAncestor("SocialUpsell")
local Parent = SocialUpsell.Parent
local React = require(Parent.React)
local ReactRoblox = require(Parent.ReactRoblox)
local FoundationProvider = (require(Parent.Foundation)).FoundationProvider

return {
    name = SocialUpsell.Name,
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
    storyRoots = {SocialUpsell},
}