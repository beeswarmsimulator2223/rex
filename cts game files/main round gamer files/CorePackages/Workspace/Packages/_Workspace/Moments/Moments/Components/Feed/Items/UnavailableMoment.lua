-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.Moments.Moments.Components.Feed.Items.UnavailableMoment
-- Decompile time: 1.33 ms

local Moments = script:FindFirstAncestor("Moments")
local Parent = Moments.Parent
local React = require(Parent.React)

require(Moments.Components.Feed.FeedTypes)

local MomentUnavailableItem = require(script.MomentUnavailableItem)

return {
    {
        kind = "unavailableMoment",
        getKey = function(a1) -- Line: 27
            return "__unavailable_moment__:" .. a1.targetId
        end,
        getAttribution = function(a1) -- Line: 31
            return nil
        end,
        render = function(a1, a2) -- Line: 35; upvalues: React (val), MomentUnavailableItem (val); types: a2: number
            return React.createElement(
                MomentUnavailableItem,
                {isModerated = a1.isModerated}
            )
        end,
    },
}