-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.Moments.Moments.Components.Feed.Items.EndState
-- Decompile time: 0.99 ms

local Moments = script:FindFirstAncestor("Moments")
local Parent = Moments.Parent
local React = require(Parent.React)

require(Moments.Components.Feed.FeedTypes)

local MomentsEndStateItem = require(script.MomentsEndStateItem)

return {
    {
        kind = "endState",
        getKey = function(a1) -- Line: 29
            return "__feed_end_state__"
        end,
        getAttribution = function(a1) -- Line: 34
            return nil
        end,
        render = function(a1, a2) -- Line: 38; upvalues: React (val), MomentsEndStateItem (val); types: a2: number
            return React.createElement(MomentsEndStateItem)
        end,
    },
}