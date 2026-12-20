-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.Moments.Moments.Components.Feed.FeedContext
-- Decompile time: 1.03 ms

local Parent = script:FindFirstAncestor("Moments").Parent
local React = require(Parent.React)

require(Parent.Signals)
require(script.Parent.FeedTypes)

local u19 = React.createContext(nil)

return {
    FeedContext = u19,
    useFeed = function() -- Line: 80; upvalues: React (val), u19 (val)
        local v1 = React.useContext(u19)

        if v1 == nil then
            error("useFeed must be used within a Feed")
        end

        return v1
    end,
    useFeedOptional = function() -- Line: 92; upvalues: React (val), u19 (val)
        return React.useContext(u19)
    end,
}