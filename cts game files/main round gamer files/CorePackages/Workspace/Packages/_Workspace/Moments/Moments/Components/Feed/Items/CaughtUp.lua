-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.Moments.Moments.Components.Feed.Items.CaughtUp
-- Decompile time: 1.01 ms

local Moments = script:FindFirstAncestor("Moments")
local Parent = Moments.Parent
local React = require(Parent.React)

require(Moments.Components.Feed.FeedTypes)

local CaughtUpItem = require(script.CaughtUpItem)

return {
    {
        kind = "caughtUp",
        getKey = function(a1) -- Line: 26
            return "__feed_caught_up__"
        end,
        getAttribution = function(a1) -- Line: 30
            return nil
        end,
        render = function(a1, a2) -- Line: 34; upvalues: React (val), CaughtUpItem (val); types: a2: number
            return React.createElement(CaughtUpItem)
        end,
    },
}