-- Script path: game:GetService("CorePackages").Packages._Index.MomentsCreationFlow.MomentsCreationFlow.Reducers.installReducer
-- Decompile time: 1.09 ms

local MomentsCreationFlow = script:FindFirstAncestor("MomentsCreationFlow")
local Parent = MomentsCreationFlow.Parent
local Rodux = require(Parent.Rodux)
local CreationFlow = require(MomentsCreationFlow.Reducers.CreationFlow)
local Music = require(MomentsCreationFlow.Reducers.Music)

return function() -- Line: 14; upvalues: Rodux (val), CreationFlow (val), Music (val)
    return Rodux.combineReducers({CreationFlow = CreationFlow, Music = Music})
end