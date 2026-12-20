-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.FriendsCalling.FriendsCalling.Stores.GetFriendsCallingStore
-- Decompile time: 0.88 ms

local FriendsCallingService = game:GetService("FriendsCallingService")
local Parent = (script:FindFirstAncestor("FriendsCalling")).Parent
local Signals = require(Parent.Signals)
local createFriendsCallingStore = require(script.createFriendsCallingStore)

return Signals.createComputed(function()
    -- Line: 13
    -- upvalues: createFriendsCallingStore (val), FriendsCallingService (val)
    return createFriendsCallingStore(FriendsCallingService)
end)