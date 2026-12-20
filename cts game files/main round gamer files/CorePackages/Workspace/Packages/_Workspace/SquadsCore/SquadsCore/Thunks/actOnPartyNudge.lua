-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.SquadsCore.SquadsCore.Thunks.actOnPartyNudge
-- Decompile time: 27.57 ms

local SquadsCore = script:FindFirstAncestor("SquadsCore")
local Parent = SquadsCore.Parent
local leaveSquad = require(script.Parent.leaveSquad)
local Constants = require(SquadsCore.Common.Constants)
local logInExpCoplayTelemetry = require(SquadsCore.Analytics.logInExpCoplayTelemetry)
local SquadCoplayJoin = require(SquadsCore.Enums.SquadCoplayJoin)

require(SquadsCore.Enums.SquadLocationEnum)

local SquadPromptType = require(SquadsCore.Enums.SquadPromptType)
local NetworkingSquads = require(SquadsCore.Http.NetworkingSquads)
local Promise = require(Parent.Promise)
local FFlagPartyDevAPIToRespectThirdPartySettingsEnabled = (require(Parent.SharedFlags)).FFlagPartyDevAPIToRespectThirdPartySettingsEnabled

local function v1(a1, a2, a3, a4, a5, a6, a7)
    -- Line: 20
    -- upvalues: NetworkingSquads (val), Constants (val), SquadCoplayJoin (val), logInExpCoplayTelemetry (val)
    -- upvalues: SquadPromptType (val)
    -- types: a1: string, a2: string, a3: function, a4: function, a6: string?, a7: string?
    return function(a1_2)
        -- Line: 29
        -- upvalues: NetworkingSquads (upval), a1 (val), a2 (val), a6 (val), a5 (val), a7 (val), Constants (upval)
        -- upvalues: SquadCoplayJoin (upval), logInExpCoplayTelemetry (upval), a4 (val), a3 (val)
        -- upvalues: SquadPromptType (upval)
        return ((a1_2:dispatch(
            (NetworkingSquads.ActOnPartyNudge.API({
                leaveExisting = true,
                action = a1,
                nudgeId = a2,
                partyAttemptId = a6,
                squadLocation = a5,
                parentChannelId = a7,
            }))
        )):andThen(function(a1_2)
            -- Line: 38
            -- upvalues: a1 (upval), Constants (upval), SquadCoplayJoin (upval), logInExpCoplayTelemetry (upval)
            -- upvalues: a5 (upval), a4 (upval)
            local v1 = true

            if a1 ~= Constants.ACCEPT_START_PARTY_REQUEST_ACTION then
                v1 = a1 == Constants.ACCEPT_PARTY_INVITE_ACTION
            end

            if v1 then
                local groupUpId = a1_2.responseBody.groupUp.groupUpId
                local members = a1_2.responseBody.groupUp.members

                if groupUpId and members then
                    local SquadNudgeCreation = if a1 ~= Constants.ACCEPT_START_PARTY_REQUEST_ACTION then
                        SquadCoplayJoin.SquadNudgeJoin
                    else
                        SquadCoplayJoin.SquadNudgeCreation
                    logInExpCoplayTelemetry(groupUpId, members, a5, SquadNudgeCreation, a4)
                end
            end
        end)):catch(function(a1_3)
            -- Line: 58
            -- upvalues: a1 (upval), Constants (upval), a3 (upval), a1_2 (val), SquadPromptType (upval)
            if a1 == Constants.ACCEPT_START_PARTY_REQUEST_ACTION
                or a1 == Constants.ACCEPT_PARTY_INVITE_ACTION then
                a3(
                    a1_2,
                    {hideCancelButton = true, promptType = SquadPromptType.Error}
                )
            end
        end)
    end
end

return function(a1, a2, a3, a4, a5, a6, a7, a8, a9)
    -- Line: 73
    -- upvalues: NetworkingSquads (val), Constants (val), SquadCoplayJoin (val), logInExpCoplayTelemetry (val)
    -- upvalues: SquadPromptType (val), Promise (val), leaveSquad (val)
    -- upvalues: FFlagPartyDevAPIToRespectThirdPartySettingsEnabled (val)
    -- types: a1: string, a2: string, a3: boolean, a4: function, a5: function, a7: boolean, a8: string?, a9: string?
    return function(a1_2)
        -- Line: 84
        -- upvalues: a3 (val), a1 (val), a2 (val), a4 (val), a5 (val), a6 (val), a8 (val), a9 (val)
        -- upvalues: NetworkingSquads (upval), Constants (upval), SquadCoplayJoin (upval)
        -- upvalues: logInExpCoplayTelemetry (upval), SquadPromptType (upval), Promise (upval), leaveSquad (upval)
        -- upvalues: FFlagPartyDevAPIToRespectThirdPartySettingsEnabled (upval), a7 (val)
        local v1 = a1_2:getState()
        local Squad = v1.Squad
            and v1.Squad.Squad
                and v1.Squad.Squad.currentSquad
                    and v1.Squad.Squad.currentSquad.squadId

        if Squad and Squad ~= "" and a3 then
            return Promise.new(function(a1_3, a2_2)
                -- Line: 104
                -- upvalues: a1_2 (val), leaveSquad (upval), SquadPromptType (upval), a4 (upval), a1 (upval), a2 (upval)
                -- upvalues: a5 (upval), a6 (upval), a8 (upval), a9 (upval), NetworkingSquads (upval), Constants (upval)
                -- upvalues: SquadCoplayJoin (upval), logInExpCoplayTelemetry (upval)
                -- upvalues: FFlagPartyDevAPIToRespectThirdPartySettingsEnabled (upval), a7 (upval)
                local v1 = if not FFlagPartyDevAPIToRespectThirdPartySettingsEnabled then true else a7
                a1_2:dispatch(
                    (leaveSquad(
                        SquadPromptType.JoinAnotherSquad,
                        a4,
                        function()
                            -- Line: 105
                            -- upvalues: a1_2 (upval), a1 (upval), a2 (upval), a4 (upval), a5 (upval), a6 (upval)
                            -- upvalues: a8 (upval), a9 (upval), NetworkingSquads (upval), Constants (upval)
                            -- upvalues: SquadCoplayJoin (upval), logInExpCoplayTelemetry (upval)
                            -- upvalues: SquadPromptType (upval), a1_3 (val), a2_2 (val)
                            local v1 = a1_2
                            local u1 = a1
                            local u2 = a2
                            local u3 = a4
                            local u4 = a5
                            local u5 = a6
                            local u6 = a8
                            local u7 = a9
                            v1 = v1:dispatch(function(a1)
                                -- Line: 29
                                -- upvalues: NetworkingSquads (upval), u1 (val), u2 (val), u6 (val), u5 (val), u7 (val)
                                -- upvalues: Constants (upval), SquadCoplayJoin (upval), logInExpCoplayTelemetry (upval)
                                -- upvalues: u4 (val), u3 (val), SquadPromptType (upval)
                                return ((a1:dispatch(
                                    (NetworkingSquads.ActOnPartyNudge.API({
                                        leaveExisting = true,
                                        action = u1,
                                        nudgeId = u2,
                                        partyAttemptId = u6,
                                        squadLocation = u5,
                                        parentChannelId = u7,
                                    }))
                                )):andThen(function(a1)
                                    -- Line: 38
                                    -- upvalues: u1 (upval), Constants (upval), SquadCoplayJoin (upval)
                                    -- upvalues: logInExpCoplayTelemetry (upval), u5 (upval), u4 (upval)
                                    local v1 = true

                                    if u1 ~= Constants.ACCEPT_START_PARTY_REQUEST_ACTION then
                                        v1 = u1 == Constants.ACCEPT_PARTY_INVITE_ACTION
                                    end

                                    if v1 then
                                        local groupUpId = a1.responseBody.groupUp.groupUpId
                                        local members = a1.responseBody.groupUp.members

                                        if groupUpId and members then
                                            local SquadNudgeCreation = if u1
                                                ~= Constants.ACCEPT_START_PARTY_REQUEST_ACTION then
                                                SquadCoplayJoin.SquadNudgeJoin
                                            else
                                                SquadCoplayJoin.SquadNudgeCreation
                                            logInExpCoplayTelemetry(groupUpId, members, u5, SquadNudgeCreation, u4)
                                        end
                                    end
                                end)):catch(function(a1_2)
                                    -- Line: 58
                                    -- upvalues: u1 (upval), Constants (upval), u3 (upval), a1 (val)
                                    -- upvalues: SquadPromptType (upval)
                                    if u1 == Constants.ACCEPT_START_PARTY_REQUEST_ACTION
                                        or u1 == Constants.ACCEPT_PARTY_INVITE_ACTION then
                                        u3(
                                            a1,
                                            {
                                                hideCancelButton = true,
                                                promptType = SquadPromptType.Error,
                                            }
                                        )
                                    end
                                end)
                            end)
                            v1 = v1:andThen(a1_3)

                            v1:catch(a2_2)
                        end,
                        a6,
                        v1
                    ))
                )
            end)
        end

        local u21 = a1
        local u22 = a2
        local u23 = a4
        local u24 = a5
        local u25 = a6
        local u26 = a8
        local u27 = a9

        return a1_2:dispatch(function(a1)
            -- Line: 29
            -- upvalues: NetworkingSquads (upval), u21 (val), u22 (val), u26 (val), u25 (val), u27 (val)
            -- upvalues: Constants (upval), SquadCoplayJoin (upval), logInExpCoplayTelemetry (upval), u24 (val)
            -- upvalues: u23 (val), SquadPromptType (upval)
            return ((a1:dispatch(
                (NetworkingSquads.ActOnPartyNudge.API({
                    leaveExisting = true,
                    action = u21,
                    nudgeId = u22,
                    partyAttemptId = u26,
                    squadLocation = u25,
                    parentChannelId = u27,
                }))
            )):andThen(function(a1)
                -- Line: 38
                -- upvalues: u21 (upval), Constants (upval), SquadCoplayJoin (upval), logInExpCoplayTelemetry (upval)
                -- upvalues: u25 (upval), u24 (upval)
                local v1 = true

                if u21 ~= Constants.ACCEPT_START_PARTY_REQUEST_ACTION then
                    v1 = u21 == Constants.ACCEPT_PARTY_INVITE_ACTION
                end

                if v1 then
                    local groupUpId = a1.responseBody.groupUp.groupUpId
                    local members = a1.responseBody.groupUp.members

                    if groupUpId and members then
                        local SquadNudgeCreation = if u21 ~= Constants.ACCEPT_START_PARTY_REQUEST_ACTION then
                            SquadCoplayJoin.SquadNudgeJoin
                        else
                            SquadCoplayJoin.SquadNudgeCreation
                        logInExpCoplayTelemetry(groupUpId, members, u25, SquadNudgeCreation, u24)
                    end
                end
            end)):catch(function(a1_2)
                -- Line: 58
                -- upvalues: u21 (upval), Constants (upval), u23 (upval), a1 (val), SquadPromptType (upval)
                if u21 == Constants.ACCEPT_START_PARTY_REQUEST_ACTION
                    or u21 == Constants.ACCEPT_PARTY_INVITE_ACTION then
                    u23(
                        a1,
                        {hideCancelButton = true, promptType = SquadPromptType.Error}
                    )
                end
            end)
        end)
    end
end