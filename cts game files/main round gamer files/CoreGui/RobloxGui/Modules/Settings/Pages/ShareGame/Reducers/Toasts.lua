-- Script path: game:GetService("CoreGui").RobloxGui.Modules.Settings.Pages.ShareGame.Reducers.Toasts
-- Decompile time: 2.14 ms

local CorePackages = game:GetService("CorePackages")
local ShareGame = game:GetService("CoreGui").RobloxGui.Modules.Settings.Pages.ShareGame
local Immutable = require(CorePackages.Workspace.Packages.AppCommonLib).Immutable
local ReceivedUserInviteStatus = require(ShareGame.Actions.ReceivedUserInviteStatus)
local StoppedToastTimer = require(ShareGame.Actions.StoppedToastTimer)
local InviteStatus = (require(ShareGame.Constants)).InviteStatus

return function(a1, a2)
    -- Line: 13
    -- upvalues: ReceivedUserInviteStatus (val), InviteStatus (val), Immutable (val), StoppedToastTimer (val)
    local v1 = a1 or {failedInvites = {}}

    if a2.type ~= ReceivedUserInviteStatus.name then
        if a2.type == StoppedToastTimer.name then
            v1 = Immutable.JoinDictionaries(
                v1,
                {failedInvites = {}}
            )
        end

        return v1
    end

    local inviteStatus = a2.inviteStatus

    if inviteStatus ~= InviteStatus.Moderated and inviteStatus ~= InviteStatus.Failed then
        return v1
    end

    return (Immutable.JoinDictionaries(
        v1,
        {
            failedInvites = Immutable.JoinDictionaries(
                v1.failedInvites,
                Immutable.Append(
                    v1.failedInvites,
                    {timeStamp = tick(), userId = a2.userId, status = inviteStatus}
                )
            ),
        }
    ))
end