-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AvatarExperienceCommon.AvatarExperienceCommon.Hooks.withAdaptiveScrolling
-- Decompile time: 1.02 ms

local Parent = script:FindFirstAncestor("AvatarExperienceCommon").Parent
local Dash = require(Parent.Dash)
local React = require(Parent.React)
local AdaptiveScrollingContext = require(script.Parent.AdaptiveScrollingContext)

require(Parent.AppCommonLib)

return function(a1) -- Line: 26; upvalues: React (val), AdaptiveScrollingContext (val), Dash (val)
    return function(a1_2)
        -- Line: 27
        -- upvalues: React (upval), AdaptiveScrollingContext (upval), a1 (val), Dash (upval)
        return React.createElement(
            AdaptiveScrollingContext.Consumer,
            {
                render = function(a1_3) -- Line: 29; upvalues: React (upval), a1 (upval), Dash (upval), a1_2 (val)
                    return React.createElement(
                        a1,
                        Dash.join(
                            a1_2,
                            {adaptiveScrolling = a1_3}
                        )
                    )
                end,
            }
        )
    end
end