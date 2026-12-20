-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.SquadsCore.SquadsCore.Thunks.joinSquad
-- Decompile time: 7.93 ms

local SquadsCore = script:FindFirstAncestor("SquadsCore")
local Parent = SquadsCore.Parent
local leaveSquad = require(script.Parent.leaveSquad)
local logInExpCoplayTelemetry = require(SquadsCore.Analytics.logInExpCoplayTelemetry)
local SquadCoplayJoin = require(SquadsCore.Enums.SquadCoplayJoin)

require(SquadsCore.Enums.SquadLocationEnum)

local SquadPromptType = require(SquadsCore.Enums.SquadPromptType)
local NetworkingSquads = require(SquadsCore.Http.NetworkingSquads)
local Promise = require(Parent.Promise)
local FFlagPartyDevAPIToRespectThirdPartySettingsEnabled = (require(Parent.SharedFlags)).FFlagPartyDevAPIToRespectThirdPartySettingsEnabled

local function v1(a1, a2, a3, a4)
    -- Line: 20
    -- upvalues: NetworkingSquads (val), logInExpCoplayTelemetry (val), SquadCoplayJoin (val), SquadPromptType (val)
    -- types: a1: string, a2: function, a3: function
    return function(a1_2)
        -- Line: 26
        -- upvalues: NetworkingSquads (upval), a1 (val), a4 (val), logInExpCoplayTelemetry (upval)
        -- upvalues: SquadCoplayJoin (upval), a3 (val), a2 (val), SquadPromptType (upval)
        return ((a1_2:dispatch(
            (NetworkingSquads.JoinSquad.API({leaveExisting = true, squadId = a1, squadLocation = a4}))
        )):andThen(function(a1)
            -- Line: 32
            -- upvalues: logInExpCoplayTelemetry (upval), a4 (upval), SquadCoplayJoin (upval), a3 (upval)
            local groupUpId = a1.responseBody.groupUp.groupUpId
            local members = a1.responseBody.groupUp.members

            if groupUpId and members then
                logInExpCoplayTelemetry(groupUpId, members, a4, SquadCoplayJoin.PartyJoin, a3)
            end
        end)):catch(function(a1) -- Line: 47; upvalues: a2 (upval), a1_2 (val), SquadPromptType (upval)
            a2(
                a1_2,
                {hideCancelButton = true, promptType = SquadPromptType.Error}
            )
        end)
    end
end

return function(a1, a2, a3, a4, a5)
    -- Line: 57
    -- upvalues: SquadPromptType (val), Promise (val), NetworkingSquads (val), logInExpCoplayTelemetry (val)
    -- upvalues: SquadCoplayJoin (val), leaveSquad (val), FFlagPartyDevAPIToRespectThirdPartySettingsEnabled (val)
    -- types: a1: string, a2: function, a3: function, a5: boolean
    return function(a1_2)
        -- Line: 64
        -- upvalues: a1 (val), a2 (val), SquadPromptType (upval), Promise (upval), a3 (val), a4 (val)
        -- upvalues: NetworkingSquads (upval), logInExpCoplayTelemetry (upval), SquadCoplayJoin (upval)
        -- upvalues: leaveSquad (upval), FFlagPartyDevAPIToRespectThirdPartySettingsEnabled (upval), a5 (val)
        local v1 = a1_2:getState()
        local Squad = v1.Squad
            and v1.Squad.Squad
                and v1.Squad.Squad.currentSquad
                    and v1.Squad.Squad.currentSquad.squadId

        if Squad == a1 then
            a2(
                a1_2,
                {hideCancelButton = true, promptType = SquadPromptType.AlreadyJoined}
            )
            return Promise.resolve({})
        end

        if Squad then
            local v2 = if not FFlagPartyDevAPIToRespectThirdPartySettingsEnabled then true else a5
            return a1_2:dispatch(
                (leaveSquad(
                    SquadPromptType.JoinAnotherSquad,
                    a2,
                    function()
                        -- Line: 85
                        -- upvalues: a1_2 (val), a1 (upval), a2 (upval), a3 (upval), a4 (upval)
                        -- upvalues: NetworkingSquads (upval), logInExpCoplayTelemetry (upval), SquadCoplayJoin (upval)
                        -- upvalues: SquadPromptType (upval)
                        local u1 = a1
                        local u2 = a2
                        local u3 = a3
                        local u4 = a4

                        a1_2:dispatch(function(a1)
                            -- Line: 26
                            -- upvalues: NetworkingSquads (upval), u1 (val), u4 (val), logInExpCoplayTelemetry (upval)
                            -- upvalues: SquadCoplayJoin (upval), u3 (val), u2 (val), SquadPromptType (upval)
                            return ((a1:dispatch(
                                (NetworkingSquads.JoinSquad.API({leaveExisting = true, squadId = u1, squadLocation = u4}))
                            )):andThen(function(a1)
                                -- Line: 32
                                -- upvalues: logInExpCoplayTelemetry (upval), u4 (upval), SquadCoplayJoin (upval)
                                -- upvalues: u3 (upval)
                                local groupUpId = a1.responseBody.groupUp.groupUpId
                                local members = a1.responseBody.groupUp.members

                                if groupUpId and members then
                                    logInExpCoplayTelemetry(groupUpId, members, u4, SquadCoplayJoin.PartyJoin, u3)
                                end
                            end)):catch(function(a1_2)
                                -- Line: 47
                                -- upvalues: u2 (upval), a1 (val), SquadPromptType (upval)
                                u2(
                                    a1,
                                    {
                                        hideCancelButton = true,
                                        promptType = SquadPromptType.Error,
                                    }
                                )
                            end)
                        end)
                    end,
                    a4,
                    v2
                ))
            )
        end

        local u27 = a1
        local u28 = a2
        local u29 = a3
        local u30 = a4

        return a1_2:dispatch(function(a1)
            -- Line: 26
            -- upvalues: NetworkingSquads (upval), u27 (val), u30 (val), logInExpCoplayTelemetry (upval)
            -- upvalues: SquadCoplayJoin (upval), u29 (val), u28 (val), SquadPromptType (upval)
            return ((a1:dispatch(
                (NetworkingSquads.JoinSquad.API({leaveExisting = true, squadId = u27, squadLocation = u30}))
            )):andThen(function(a1)
                -- Line: 32
                -- upvalues: logInExpCoplayTelemetry (upval), u30 (upval), SquadCoplayJoin (upval), u29 (upval)
                local groupUpId = a1.responseBody.groupUp.groupUpId
                local members = a1.responseBody.groupUp.members

                if groupUpId and members then
                    logInExpCoplayTelemetry(groupUpId, members, u30, SquadCoplayJoin.PartyJoin, u29)
                end
            end)):catch(function(a1_2) -- Line: 47; upvalues: u28 (upval), a1 (val), SquadPromptType (upval)
                u28(
                    a1,
                    {hideCancelButton = true, promptType = SquadPromptType.Error}
                )
            end)
        end)
    end
end