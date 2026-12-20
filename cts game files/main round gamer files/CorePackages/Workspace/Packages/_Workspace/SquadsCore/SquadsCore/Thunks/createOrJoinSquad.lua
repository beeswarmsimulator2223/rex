-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.SquadsCore.SquadsCore.Thunks.createOrJoinSquad
-- Decompile time: 6.75 ms

local SquadsCore = script:FindFirstAncestor("SquadsCore")
local logInExpCoplayTelemetry = require(SquadsCore.Analytics.logInExpCoplayTelemetry)
local SquadCoplayJoin = require(SquadsCore.Enums.SquadCoplayJoin)

require(SquadsCore.Enums.SquadLocationEnum)

local SquadPromptType = require(SquadsCore.Enums.SquadPromptType)
local NetworkingSquads = require(SquadsCore.Http.NetworkingSquads)

return function(a1, a2, a3, a4, a5, a6, a7)
    -- Line: 11
    -- upvalues: NetworkingSquads (val), logInExpCoplayTelemetry (val), SquadCoplayJoin (val), SquadPromptType (val)
    -- types: a1: string, a2: function, a3: function, a5: string?, a6: function?, a7: string?
    return function(a1_2)
        -- Line: 20
        -- upvalues: NetworkingSquads (upval), a1 (val), a4 (val), a5 (val), a7 (val), logInExpCoplayTelemetry (upval)
        -- upvalues: SquadCoplayJoin (upval), a3 (val), a2 (val), SquadPromptType (upval), a6 (val)
        return ((a1_2:dispatch(
            (NetworkingSquads.CreateOrJoinSquad.API({
                leaveExisting = true,
                parentChannelId = a1,
                squadLocation = a4,
                partyAttemptId = a5,
                scheduledSquadId = a7,
            }))
        )):andThen(function(a1)
            -- Line: 28
            -- upvalues: logInExpCoplayTelemetry (upval), a4 (upval), SquadCoplayJoin (upval), a3 (upval)
            local groupUpId = a1.responseBody.groupUp.groupUpId
            local members = a1.responseBody.groupUp.members

            if groupUpId and members then
                logInExpCoplayTelemetry(groupUpId, members, a4, SquadCoplayJoin.PartyJoin, a3)
            end
        end)):catch(function(a1) -- Line: 43; upvalues: a2 (upval), a1_2 (val), SquadPromptType (upval), a6 (upval)
            a2(
                a1_2,
                {hideCancelButton = true, promptType = SquadPromptType.Error, onConfirm = a6}
            )
        end)
    end
end