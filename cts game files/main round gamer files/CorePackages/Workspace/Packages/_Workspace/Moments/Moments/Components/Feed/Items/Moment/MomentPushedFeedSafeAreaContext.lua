-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.Moments.Moments.Components.Feed.Items.Moment.MomentPushedFeedSafeAreaContext
-- Decompile time: 0.74 ms

local Parent = (script:FindFirstAncestor("Moments")).Parent
local React = require(Parent.React)
local u11 = React.createContext(nil)

return {
    Context = u11,
    useMomentPushedFeedSafeArea = function() -- Line: 16; upvalues: React (val), u11 (val)
        return React.useContext(u11)
    end,
}