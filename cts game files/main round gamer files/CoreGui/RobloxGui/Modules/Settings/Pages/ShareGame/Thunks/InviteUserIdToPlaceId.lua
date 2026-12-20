-- Script path: game:GetService("CoreGui").RobloxGui.Modules.Settings.Pages.ShareGame.Thunks.InviteUserIdToPlaceId
-- Decompile time: 3.88 ms

local CorePackages = game:GetService("CorePackages")
local ShareGame = game:GetService("CoreGui"):WaitForChild("RobloxGui").Modules.Settings.Pages.ShareGame
local ApiSendGameInvite = require(ShareGame.Thunks.ApiSendGameInvite)
local ApiFetchPlaceInfos = require(CorePackages.Workspace.Packages.PlaceInfoRodux).Thunks.ApiFetchPlaceInfos
local Promise = require(CorePackages.Packages.Promise)
local ReceivedUserInviteStatus = require(ShareGame.Actions.ReceivedUserInviteStatus)
local InviteStatus = (require(ShareGame.Constants)).InviteStatus

return function(a1, a2, a3)
    -- Line: 18
    -- upvalues: ReceivedUserInviteStatus (val), InviteStatus (val), Promise (val), ApiFetchPlaceInfos (val)
    -- upvalues: ApiSendGameInvite (val)
    -- types: a2: string, a3: string
    return function(a1_2)
        -- Line: 19
        -- upvalues: a3 (val), ReceivedUserInviteStatus (upval), a2 (val), InviteStatus (upval), Promise (upval)
        -- upvalues: ApiFetchPlaceInfos (upval), a1 (val), ApiSendGameInvite (upval)
        if a3 ~= "0" then
            local u18 = a1_2:getState()
            return (Promise.new(function(a1, a2_2) -- Line: 29; upvalues: u18 (val), a2 (upval), InviteStatus (upval)
                if u18.Invites[tostring(a2)] == InviteStatus.Pending then
                    a2_2()
                    return
                end

                a1()
            end)):andThen(function()
                -- Line: 36
                -- upvalues: u18 (val), a3 (upval), Promise (upval), a1_2 (val), ReceivedUserInviteStatus (upval)
                -- upvalues: a2 (upval), InviteStatus (upval), ApiFetchPlaceInfos (upval), a1 (upval)
                -- upvalues: ApiSendGameInvite (upval)
                local u3 = u18.PlaceInfos[a3]
                return ((Promise.new(function(a1_3, a2_2)
                    -- Line: 39
                    -- upvalues: a1_2 (upval), ReceivedUserInviteStatus (upval), a2 (upval), InviteStatus (upval)
                    -- upvalues: u3 (val), ApiFetchPlaceInfos (upval), a1 (upval), a3 (upval)
                    a1_2:dispatch((ReceivedUserInviteStatus(a2, InviteStatus.Pending)))

                    if u3 then
                        a1_3(u3)
                        return
                    end

                    ;(a1_2:dispatch(
                        (ApiFetchPlaceInfos(
                            a1,
                            {a3}
                        ))
                    )):andThen(
                        function(a1) -- Line: 46; upvalues: a1_3 (val), a2_2 (val)
                            if a1[1] ~= nil then
                                a1_3(a1[1])
                                return
                            end

                            a2_2()
                        end,
                        function() -- Line: 52; upvalues: a2_2 (val)
                            a2_2()
                        end
                    )
                end)):andThen(function(a1_3)
                    -- Line: 56
                    -- upvalues: a1_2 (upval), ApiSendGameInvite (upval), a1 (upval), a2 (upval)
                    return a1_2:dispatch((ApiSendGameInvite(a1, a2, a1_3)))
                end)):andThen(
                    function(a1) -- Line: 58; upvalues: a1_2 (upval), ReceivedUserInviteStatus (upval), a2 (upval)
                        a1_2:dispatch((ReceivedUserInviteStatus(a2, a1.resultType)))
                        return a1
                    end,
                    function()
                        -- Line: 61
                        -- upvalues: a1_2 (upval), ReceivedUserInviteStatus (upval), a2 (upval), InviteStatus (upval)
                        a1_2:dispatch((ReceivedUserInviteStatus(a2, InviteStatus.Failed)))
                    end
                )
            end)
        end

        warn("Game Invite failed to send. Cannot send invite to unpublished Place.")
        a1_2:dispatch((ReceivedUserInviteStatus(a2, InviteStatus.Failed)))

        return Promise.reject()
    end
end