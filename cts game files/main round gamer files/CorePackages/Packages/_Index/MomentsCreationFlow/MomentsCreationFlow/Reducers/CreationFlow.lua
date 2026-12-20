-- Script path: game:GetService("CorePackages").Packages._Index.MomentsCreationFlow.MomentsCreationFlow.Reducers.CreationFlow
-- Decompile time: 3.87 ms

local MomentsCreationFlow = script:FindFirstAncestor("MomentsCreationFlow")
local Parent = MomentsCreationFlow.Parent
local Cryo = require(Parent.Cryo)

require(Parent.MomentsCommon)

local Rodux = require(Parent.Rodux)
local ClearEdits = require(MomentsCreationFlow.Actions.ClearEdits)
local CreationFlowState = require(MomentsCreationFlow.Enums.CreationFlowState)
local CreationFlowStateUpdated = require(MomentsCreationFlow.Actions.CreationFlowStateUpdated)
local DescriptionUpdated = require(MomentsCreationFlow.Actions.DescriptionUpdated)
local MusicEditUpdated = require(MomentsCreationFlow.Actions.MusicEditUpdated)
local MusicSearchRetrieved = require(MomentsCreationFlow.Actions.MusicSearchRetrieved)
local SelectedCaptureUpdated = require(MomentsCreationFlow.Actions.SelectedCaptureUpdated)
local TextOverlayEditsUpdated = require(MomentsCreationFlow.Actions.TextOverlayEditsUpdated)
local TrimEditUpdated = require(MomentsCreationFlow.Actions.TrimEditUpdated)
local v1 = {active = false, description = "", currentState = CreationFlowState.Gallery, musicList = {}}
local createReducer = Rodux.createReducer
local v2 = {}

v2[CreationFlowStateUpdated.name] = function(a1, a2) -- Line: 45; upvalues: Cryo (val); types: a1: table
    return Cryo.Dictionary.union(
        a1,
        {currentState = a2.currentState}
    )
end

v2[MusicSearchRetrieved.name] = function(a1, a2) -- Line: 51; upvalues: Cryo (val); types: a1: table
    return Cryo.Dictionary.union(
        a1,
        {musicList = a2.musics}
    )
end

v2[SelectedCaptureUpdated.name] = function(a1, a2) -- Line: 57; upvalues: Cryo (val); types: a1: table
    return Cryo.Dictionary.union(
        a1,
        {capture = a2.capture}
    )
end

v2[TextOverlayEditsUpdated.name] = function(a1, a2) -- Line: 63; upvalues: Cryo (val); types: a1: table
    return Cryo.Dictionary.union(
        a1,
        {textOverlayEdits = a2.textOverlayEdits}
    )
end

v2[TrimEditUpdated.name] = function(a1, a2) -- Line: 69; upvalues: Cryo (val); types: a1: table
    return Cryo.Dictionary.union(
        a1,
        {trimEdit = a2.trimEdit}
    )
end

v2[MusicEditUpdated.name] = function(a1, a2) -- Line: 75; upvalues: Cryo (val); types: a1: table
    return Cryo.Dictionary.union(
        a1,
        {musicEdit = a2.musicEdit}
    )
end

v2[DescriptionUpdated.name] = function(a1, a2) -- Line: 81; upvalues: Cryo (val); types: a1: table
    return Cryo.Dictionary.union(
        a1,
        {description = a2.description}
    )
end

v2[ClearEdits.name] = function(a1, a2) -- Line: 87; types: a1: table
    return {active = true, description = "", currentState = a2.newState, musicList = {}}
end

return createReducer(v1, v2)