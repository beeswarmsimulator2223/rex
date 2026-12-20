-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.SquadsCore.SquadsCore.installReducer.installReducer
-- Decompile time: 6.97 ms

local SquadsCore = script:FindFirstAncestor("SquadsCore")
local Parent = SquadsCore.Parent
local SquadPromptReducer = require(script.Parent.SquadPromptReducer)
local RoduxNetworking = require(SquadsCore.Http.RoduxNetworking)
local RoduxSquads = require(SquadsCore.RoduxSquads)
local SquadLocation = require(SquadsCore.Enums.SquadLocation)
local UserBlockingRodux = require(SquadsCore.Http.UserBlockingRodux)
local CrossExperience = require(Parent.CrossExperience)
local CrossExperienceVoice = require(Parent.CrossExperienceVoice)
local Rodux = require(Parent.Rodux)
local SharedFlags = require(Parent.SharedFlags)
local createPersistenceMiddleware = CrossExperience.Middlewares.createPersistenceMiddleware
local GetFFlagEnableCrossExpVoice = SharedFlags.GetFFlagEnableCrossExpVoice
local u41 = {}
u41.NetworkStatus = RoduxNetworking.installReducer()
u41.Squad = RoduxSquads.installReducer()
u41.SquadPrompt = SquadPromptReducer
u41.UserBlocking = UserBlockingRodux.installReducer()

if GetFFlagEnableCrossExpVoice() then
    local CrossExperienceVoice_2 = nil
    local v1 = (createPersistenceMiddleware({storeKey = CrossExperience.Constants.STORAGE_CEV_STORE_KEY})).restore()

    if v1 and v1.Squad and v1.Squad.CrossExperienceVoice then
        CrossExperienceVoice_2 = v1.Squad.CrossExperienceVoice
    end

    u41.CrossExperienceVoice = CrossExperienceVoice.installReducer(CrossExperienceVoice_2)
end

return function(a1) -- Line: 39; upvalues: u41 (val), SquadLocation (val), SquadPromptReducer (val), Rodux (val)
    u41.SquadPrompt = if a1 ~= SquadLocation.InExperience then nil else SquadPromptReducer
    return Rodux.combineReducers(u41)
end