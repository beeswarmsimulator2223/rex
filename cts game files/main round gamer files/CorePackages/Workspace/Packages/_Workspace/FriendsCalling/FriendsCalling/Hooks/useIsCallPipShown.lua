-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.FriendsCalling.FriendsCalling.Hooks.useIsCallPipShown
-- Decompile time: 1.60 ms

local FriendsCalling = script:FindFirstAncestor("FriendsCalling")
local Parent = FriendsCalling.Parent
local Signals = require(Parent.Signals)
local SignalsReact = require(Parent.SignalsReact)
local FFlagFriendsCallingCallPip = require(FriendsCalling.Flags.FFlagFriendsCallingCallPip)
local FFlagFriendsCallingPipRequiresCallId = require(FriendsCalling.Flags.FFlagFriendsCallingPipRequiresCallId)
local GetFriendsCallingStore = require(FriendsCalling.Stores.GetFriendsCallingStore)
local useSignalState = SignalsReact.useSignalState
local u27 = Signals.createSignal(false)

return function()
    -- Line: 20
    -- upvalues: FFlagFriendsCallingPipRequiresCallId (val), FFlagFriendsCallingCallPip (val), useSignalState (val)
    -- upvalues: GetFriendsCallingStore (val), u27 (val)
    if FFlagFriendsCallingPipRequiresCallId and FFlagFriendsCallingCallPip then
        local v1 = useSignalState(GetFriendsCallingStore(false).getCallId)
        local v2 = false

        if v1 ~= nil then
            v2 = v1 ~= ""
        end

        return v2
    end

    return useSignalState(if not FFlagFriendsCallingCallPip then u27 else GetFriendsCallingStore(false).getHasCall)
end