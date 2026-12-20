-- Script path: game:GetService("CoreGui").RobloxGui.Modules.Settings.Pages.ShareGame.Thunks.InviteUserIdToPlaceIdCustomized
-- Decompile time: 3.28 ms

local CorePackages = game:GetService("CorePackages")
local ShareGame = game:GetService("CoreGui"):WaitForChild("RobloxGui").Modules.Settings.Pages.ShareGame
local GameInviteEvents = require(CorePackages.Workspace.Packages.GameInvite).GameInviteEvents
local Promise = require(CorePackages.Packages.Promise)
local ReceivedUserInviteStatus = require(ShareGame.Actions.ReceivedUserInviteStatus)
local InviteStatus = (require(ShareGame.Constants)).InviteStatus
local PostSendExperienceInvite = (require(CorePackages.Workspace.Packages.GameInvite)).PostSendExperienceInvite

return function(a1, a2, a3, a4, a5, a6, a7)
    -- Line: 18
    -- upvalues: ReceivedUserInviteStatus (val), InviteStatus (val), Promise (val), PostSendExperienceInvite (val)
    -- upvalues: GameInviteEvents (val)
    -- types: a2: string, a3: string, a5: string, a6: string?, a7: string?
    return function(a1_2)
        -- Line: 27
        -- upvalues: a3 (val), ReceivedUserInviteStatus (upval), a2 (val), InviteStatus (upval), Promise (upval)
        -- upvalues: PostSendExperienceInvite (upval), a1 (val), a5 (val), a6 (val), a7 (val), a4 (val)
        -- upvalues: GameInviteEvents (upval)
        if a3 ~= "0" then
            local u18 = a1_2:getState()
            return ((Promise.new(function(a1, a2_2) -- Line: 36; upvalues: u18 (val), a2 (upval), InviteStatus (upval)
                if u18.Invites[a2] == InviteStatus.Pending then
                    a2_2()
                    return
                end

                a1()
            end)):andThen(function()
                -- Line: 44
                -- upvalues: a1_2 (val), ReceivedUserInviteStatus (upval), a2 (upval), InviteStatus (upval)
                -- upvalues: PostSendExperienceInvite (upval), a1 (upval), a3 (upval), a5 (upval), a6 (upval)
                -- upvalues: a7 (upval)
                a1_2:dispatch((ReceivedUserInviteStatus(a2, InviteStatus.Pending)))
                return PostSendExperienceInvite(a1, a2, a3, a5, a6, a7)
            end)):andThen(
                function(a1)
                    -- Line: 48
                    -- upvalues: a1_2 (val), ReceivedUserInviteStatus (upval), a2 (upval), InviteStatus (upval)
                    a1_2:dispatch((ReceivedUserInviteStatus(a2, InviteStatus.Success)))
                    return a1
                end,
                function()
                    -- Line: 51
                    -- upvalues: a4 (upval), a5 (upval), GameInviteEvents (upval), a1_2 (val)
                    -- upvalues: ReceivedUserInviteStatus (upval), a2 (upval), InviteStatus (upval)
                    a4:sendEvent(a5, GameInviteEvents.ErrorShown)
                    a1_2:dispatch((ReceivedUserInviteStatus(a2, InviteStatus.Failed)))
                end
            )
        end

        warn("Game Invite failed to send. Cannot send invite to unpublished Place.")
        a1_2:dispatch((ReceivedUserInviteStatus(a2, InviteStatus.Failed)))

        return Promise.reject()
    end
end