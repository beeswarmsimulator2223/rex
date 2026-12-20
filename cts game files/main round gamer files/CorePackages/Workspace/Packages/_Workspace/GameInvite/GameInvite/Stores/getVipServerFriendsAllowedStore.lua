-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.GameInvite.GameInvite.Stores.getVipServerFriendsAllowedStore
-- Decompile time: 0.83 ms

local GameInvite = script:FindFirstAncestor("GameInvite")
local Parent = GameInvite.Parent
local Signals = require(Parent.Signals)
local createVipServerFriendsAllowedStore = require(GameInvite.Stores.createVipServerFriendsAllowedStore)

return Signals.createComputed(function() -- Line: 8; upvalues: createVipServerFriendsAllowedStore (val)
    return createVipServerFriendsAllowedStore()
end)