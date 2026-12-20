-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.PlayerList.PlayerList.Hooks.useLeaderboardStore
-- Decompile time: 0.67 ms

local Parent_2 = script.Parent.Parent
local Parent = Parent_2.Parent
local React = require(Parent.React)
local LeaderboardStoreContext = require(Parent_2.Common.LeaderboardStoreContext)

return function() -- Line: 8; upvalues: React (val), LeaderboardStoreContext (val)
    return (React.useContext(LeaderboardStoreContext))
end