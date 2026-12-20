-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.FriendsCalling.FriendsCalling.Stores.GetRecentCallsStore
-- Decompile time: 1.25 ms

local FriendsCalling = script:FindFirstAncestor("FriendsCalling")
local Parent = FriendsCalling.Parent
local Signals = require(Parent.Signals)
local GetFriendsCallingStore = require(FriendsCalling.Stores.GetFriendsCallingStore)
local getLocalUserId = require(FriendsCalling.Utils.getLocalUserId)
local createRecentCallsStore = require(script.createRecentCallsStore)

return Signals.createComputed(function()
    -- Line: 13
    -- upvalues: createRecentCallsStore (val), GetFriendsCallingStore (val), getLocalUserId (val)
    return createRecentCallsStore((GetFriendsCallingStore(false)).getCalls, game:GetService("CallingService"), getLocalUserId)
end)