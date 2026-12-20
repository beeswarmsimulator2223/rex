-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.FriendsLanding.FriendsLanding.FriendsLandingContext
-- Decompile time: 1.37 ms

local FriendsLanding = script:FindFirstAncestor("FriendsLanding")
local dependencies = require(FriendsLanding.dependencies)
local Context_2 = dependencies.SocialLibraries.Context
local React = dependencies.React
local Context = require(script.Context)

return {
    Context = Context,
    Provider = Context.Provider,
    Consumer = Context.Consumer,
    with = Context_2.getWith(Context),
    connect = Context_2.getConnect(Context),
    useContext = function() -- Line: 14; upvalues: React (val), Context (val)
        return (React.useContext(Context))
    end,
}