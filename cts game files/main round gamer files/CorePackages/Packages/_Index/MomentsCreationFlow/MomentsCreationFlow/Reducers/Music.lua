-- Script path: game:GetService("CorePackages").Packages._Index.MomentsCreationFlow.MomentsCreationFlow.Reducers.Music
-- Decompile time: 0.77 ms

local MomentsCreationFlow = script:FindFirstAncestor("MomentsCreationFlow")
local Parent = MomentsCreationFlow.Parent
local Cryo = require(Parent.Cryo)

require(Parent.MomentsCommon)

local Rodux = require(Parent.Rodux)
local CreationFlowMusicInfoRetrieved = require(MomentsCreationFlow.Actions.CreationFlowMusicInfoRetrieved)
local createReducer = Rodux.createReducer
local v1 = {}

v1[CreationFlowMusicInfoRetrieved.name] = function(a1, a2) -- Line: 19; upvalues: Cryo (val); types: a1: table
    return Cryo.Dictionary.union(a1, a2.musicInfos)
end

return createReducer(
    {},
    v1
)