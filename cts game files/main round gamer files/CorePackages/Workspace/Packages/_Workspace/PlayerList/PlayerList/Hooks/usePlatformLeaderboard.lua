-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.PlayerList.PlayerList.Hooks.usePlatformLeaderboard
-- Decompile time: 2.92 ms

local Parent_2 = script.Parent.Parent
local Parent = Parent_2.Parent
local React = require(Parent.React)
local PlatformLeaderboardStoreContext = require(Parent_2.Common.PlatformLeaderboardStoreContext)

return function() -- Line: 8; upvalues: React (val), PlatformLeaderboardStoreContext (val)
    return (React.useContext(PlatformLeaderboardStoreContext))
end