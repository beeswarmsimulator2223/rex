-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.GameInvite.GameInvite.State.Reducers.Invites
-- Decompile time: 3.93 ms

local Parent = script.Parent.Parent
local Actions = Parent.Actions
local Parent_3 = Parent.Parent.Parent
local Immutable = require(Parent_3.AppCommonLib).Immutable
local ReceivedUserInviteStatus = require(Actions.ReceivedUserInviteStatus)
local ResetUserInviteStatus = require(Actions.ResetUserInviteStatus)

return function(a1, a2)
    -- Line: 11
    -- upvalues: ReceivedUserInviteStatus (val), Immutable (val), ResetUserInviteStatus (val)
    local v1 = a1 or {}

    if a2.type == ReceivedUserInviteStatus.name then
        return (Immutable.Set(v1, a2.userId, a2.inviteStatus))
    end

    if a2.type == ResetUserInviteStatus.name then
        v1 = {}
    end

    return v1
end