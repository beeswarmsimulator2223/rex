-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.SquadsCore.SquadsCore.Hooks.useOneToOnePartyNudgeStartPartyRejected
-- Decompile time: 3.44 ms

local SquadsCore = script:FindFirstAncestor("SquadsCore")
local Parent = SquadsCore.Parent
local Players = game:GetService("Players")
local Constants = require(SquadsCore.Common.Constants)
local RealtimeDelivery = require(Parent.RealtimeDelivery)
local FFlagEnablePartyNudgeAfterJoin = require(Parent.SharedFlags).FFlagEnablePartyNudgeAfterJoin

return function(a1)
    -- Line: 13
    -- upvalues: FFlagEnablePartyNudgeAfterJoin (val), RealtimeDelivery (val), Constants (val), Players (val)
    if FFlagEnablePartyNudgeAfterJoin then
        local v1 = {a1}
        RealtimeDelivery.useRealtimeNamespace(
            Constants.PARTY_NUDGE_RTN_NAMESPACE,
            function(a1_2) -- Line: 15; upvalues: Players (upval), Constants (upval), a1 (val)
                if Players.LocalPlayer
                    and a1_2.nudgeType == Constants.ONE_TO_ONE_NUDGE_IN_EXPERIENCE_TYPE
                    and a1_2.inviteeId == Players.LocalPlayer.UserId
                    and a1_2.status == Constants.START_PARTY_REJECTED_STATUS then
                    a1(a1_2)
                end
            end,
            v1
        )
    end
end