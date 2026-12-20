-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.RoduxSquads.RoduxSquads
-- Decompile time: 2.41 ms

local Reducers = require(script.Reducers)
local Actions = require(script.Actions)
local Models = require(script.Models)
local Enums = require(script.Enums)
local Hooks = require(script.Hooks)
local Logger = require(script.Logger)
local RoduxSquadsTypes = require(script.RoduxSquadsTypes)
local Parent = script.Parent
local Rodux = require(Parent.Rodux)
local Cryo = require(Parent.Cryo)
local RoduxNetworking = require(Parent.RoduxNetworking)
local NetworkingSquads = require(Parent.NetworkingSquads)
local FFlagUseSignalsForSquadExperienceInviteStatus = require(Parent.SharedFlags).FFlagUseSignalsForSquadExperienceInviteStatus
local FFlagUseSignalsForSquadExperienceInvite = (require(Parent.SharedFlags)).FFlagUseSignalsForSquadExperienceInvite

return {
    ["jest.config"] = script["jest.config"],
    config = function(a1)
        -- Line: 27
        -- upvalues: Cryo (val), NetworkingSquads (val), RoduxNetworking (val), Reducers (val), Rodux (val)
        -- upvalues: FFlagUseSignalsForSquadExperienceInvite (val), FFlagUseSignalsForSquadExperienceInviteStatus (val)
        -- upvalues: Actions (val), Models (val), Enums (val)
        local u14 = Cryo.Dictionary.join(
            a1,
            {
                NetworkingSquads = NetworkingSquads.config({roduxNetworking = RoduxNetworking.mock()}),
            }
        )
        local u18, u19, v1 = Reducers.currentSquad(u14)

        return {
            installReducer = function()
                -- Line: 36
                -- upvalues: Rodux (upval), u18 (val), u19 (val), FFlagUseSignalsForSquadExperienceInvite (upval)
                -- upvalues: Reducers (upval), u14 (ref), FFlagUseSignalsForSquadExperienceInviteStatus (upval)
                return Rodux.combineReducers({
                    currentSquad = u18,
                    currentSquadPersist = u19,
                    currentExperienceInvite = if not FFlagUseSignalsForSquadExperienceInvite then
                        Reducers.currentExperienceInvite(u14)
                    else
                        nil,
                    currentExperienceInviteStatus = if not FFlagUseSignalsForSquadExperienceInviteStatus then
                        Reducers.currentExperienceInviteStatus()
                    else
                        nil,
                })
            end,
            PersistManagers = {currentSquadPersistManager = v1},
            Actions = Actions,
            Models = Models,
            Enums = Enums,
        }
    end,
    Hooks = Hooks,
    Logger = Logger,
    RoduxSquadsTypes = RoduxSquadsTypes,
}