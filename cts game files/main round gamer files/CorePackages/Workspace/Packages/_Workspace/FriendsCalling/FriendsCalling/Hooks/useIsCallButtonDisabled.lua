-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.FriendsCalling.FriendsCalling.Hooks.useIsCallButtonDisabled
-- Decompile time: 1.32 ms

local FriendsCalling = script:FindFirstAncestor("FriendsCalling")
local Parent = FriendsCalling.Parent
local SignalsReact = require(Parent.SignalsReact)
local FFlagFriendsCallingCallPip = require(FriendsCalling.Flags.FFlagFriendsCallingCallPip)
local FFlagFriendsCallingPipRequiresCallId = require(FriendsCalling.Flags.FFlagFriendsCallingPipRequiresCallId)
local GetFriendsCallingStore = require(FriendsCalling.Stores.GetFriendsCallingStore)
local useIsCallPipShown = require(FriendsCalling.Hooks.useIsCallPipShown)
local useSignalState = SignalsReact.useSignalState

return function()
    -- Line: 15
    -- upvalues: FFlagFriendsCallingPipRequiresCallId (val), FFlagFriendsCallingCallPip (val), useSignalState (val)
    -- upvalues: GetFriendsCallingStore (val), useIsCallPipShown (val)
    if FFlagFriendsCallingPipRequiresCallId and FFlagFriendsCallingCallPip then
        return useSignalState(GetFriendsCallingStore(false).getHasCall)
    end

    return useIsCallPipShown()
end