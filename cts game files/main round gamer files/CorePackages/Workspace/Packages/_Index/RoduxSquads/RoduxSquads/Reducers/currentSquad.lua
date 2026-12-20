-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.RoduxSquads.RoduxSquads.Reducers.currentSquad
-- Decompile time: 6.18 ms

local RoduxSquads = script:FindFirstAncestor("RoduxSquads")
local Parent = RoduxSquads.Parent
local Cryo = require(Parent.Cryo)
local Rodux = require(Parent.Rodux)
local CurrentSquadUpdated = require(RoduxSquads.Actions).CurrentSquadUpdated
local SelfPermissionUpdated = require(RoduxSquads.Actions).SelfPermissionUpdated
local SquadModel = require(RoduxSquads.Models).SquadModel
local PersistStorage = require(RoduxSquads.Persists.PersistStorage)
local createPersistReducer = require(RoduxSquads.Persists.PersistReducer).createPersistReducer

require(script.Parent.Parent.RoduxSquadsTypes)

local FFlagEnableSquadRegroupExperimentation = (require(Parent.SharedFlags)).FFlagEnableSquadRegroupExperimentation

return function(a1)
    -- Line: 19
    -- upvalues: Cryo (val), FFlagEnableSquadRegroupExperimentation (val), createPersistReducer (val)
    -- upvalues: PersistStorage (val), Rodux (val), SquadModel (val), CurrentSquadUpdated (val)
    -- upvalues: SelfPermissionUpdated (val)
    local NetworkingSquads = a1.NetworkingSquads

    local function u2(a1, a2) -- Line: 21; upvalues: Cryo (upval), FFlagEnableSquadRegroupExperimentation (upval)
        if a1 ~= nil and a1.squadId == a2.squadId then
            if a2.deletedAtTime and a2.deletedAtTime ~= "" then
                return nil
            end

            if a1.updatedAtTime < a2.updatedAtTime then
                return a2
            end

            if a1.updatedAtTime ~= a2.updatedAtTime then
                return a1
            end

            if a1.parentChannelId ~= a2.parentChannelId then
                return a2
            end

            local v1 = Cryo.List.sort(
                Cryo.List.map(
                    a1.members,
                    function(a1) -- Line: 50
                        return a1.userId
                    end
                )
            )
            local v2 = Cryo.List.sort(
                Cryo.List.map(
                    a2.members,
                    function(a1) -- Line: 53
                        return a1.userId
                    end
                )
            )
            local v3 = Cryo.List.sort(
                Cryo.List.map(
                    a1.invitees,
                    function(a1) -- Line: 58
                        return (tostring(a1.userId)) .. tostring(a1.invitedAtTimestampMs)
                    end
                )
            )
            local v4 = Cryo.List.sort(
                Cryo.List.map(
                    a2.invitees,
                    function(a1) -- Line: 62
                        return (tostring(a1.userId)) .. tostring(a1.invitedAtTimestampMs)
                    end
                )
            )

            if Cryo.List.equals(v1, v2) and Cryo.List.equals(v3, v4) then
                if FFlagEnableSquadRegroupExperimentation then
                    local selfPermissions = a1.selfPermissions
                    local selfPermissions_2 = a2.selfPermissions

                    if selfPermissions == nil ~= (selfPermissions_2 == nil) then
                        return a2
                    end

                    if selfPermissions
                        and selfPermissions_2
                        and not Cryo.Dictionary.equals(selfPermissions, selfPermissions_2) then
                        return a2
                    end
                end

                return a1
            end

            return a2
        end

        if a2.deletedAtTime and a2.deletedAtTime ~= "" then
            return a1
        end

        if a1 and a1.parentChannelId == a2.parentChannelId then
            if a1.createdAtTime < a2.createdAtTime then
                return a2
            end

            return a1
        end

        return a2
    end

    local v1 = Cryo.Dictionary.join(
        {storage = PersistStorage.new("currentSquadStore")},
        a1.currentSquad or {}
    )
    local createReducer = Rodux.createReducer
    local v2 = {}

    v2[NetworkingSquads.CreateOrJoinSquad.Succeeded.name] = function(a1, a2)
        -- Line: 99
        -- upvalues: u2 (val), SquadModel (upval)
        return (u2(a1, SquadModel.format(a2.responseBody.groupUp)))
    end

    v2[NetworkingSquads.GetSquadActive.Succeeded.name] = function(a1, a2)
        -- Line: 107
        -- upvalues: u2 (val), SquadModel (upval)
        local groupUp = a2.responseBody.groupUp

        if groupUp then
            return (u2(a1, SquadModel.format(groupUp)))
        end

        return nil
    end

    v2[NetworkingSquads.GetSquadFromSquadId.Succeeded.name] = function(a1, a2)
        -- Line: 120
        -- upvalues: u2 (val), SquadModel (upval)
        local groupUp = a2.responseBody.groupUp
        local squadId = a1 and a1.squadId

        if groupUp and groupUp.groupUpId == squadId then
            return (u2(a1, SquadModel.format(groupUp)))
        end

        return a1
    end

    v2[NetworkingSquads.JoinSquad.Succeeded.name] = function(a1, a2)
        -- Line: 135
        -- upvalues: u2 (val), SquadModel (upval)
        return (u2(a1, SquadModel.format(a2.responseBody.groupUp)))
    end

    v2[NetworkingSquads.LeaveSquad.Succeeded.name] = function(a1, a2) -- Line: 143
        local groupUpId = a2.postBody.groupUpId

        if a1 and a1.squadId == groupUpId then
            return nil
        end

        return a1
    end

    v2[NetworkingSquads.ActOnPartyNudge.Succeeded.name] = function(a1, a2)
        -- Line: 151
        -- upvalues: u2 (val), SquadModel (upval)
        local groupUp = a2.responseBody.groupUp

        if groupUp then
            return (u2(a1, SquadModel.format(groupUp)))
        end

        return a1
    end

    v2[CurrentSquadUpdated.name] = function(a1, a2) -- Line: 163; upvalues: u2 (val), SquadModel (upval)
        local squad = a2.payload.squad

        if not squad then
            return nil
        end

        return (u2(a1, SquadModel.format(squad)))
    end

    v2[SelfPermissionUpdated.name] = function(a1, a2)
        -- Line: 175
        -- upvalues: FFlagEnableSquadRegroupExperimentation (upval), Cryo (upval)
        if not FFlagEnableSquadRegroupExperimentation or a1 == nil then
            return a1
        end

        local payload = a2.payload and a2.payload.selfPermissions

        if payload == nil then
            return a1
        end

        return (Cryo.Dictionary.join(
            a1,
            {
                selfPermissions = Cryo.Dictionary.join(
                    a1.selfPermissions or {},
                    payload
                ),
            }
        ))
    end

    return createPersistReducer(v1, createReducer(nil, v2))
end