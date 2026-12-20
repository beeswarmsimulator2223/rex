-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.MomentsCreation.MomentsCreation.Stores.GetCreationFlowStore.createCreationFlowStore
-- Decompile time: 3.60 ms

local MomentsCreation = script:FindFirstAncestor("MomentsCreation")
local Parent = MomentsCreation.Parent
local Signals = require(Parent.Signals)

require(Parent.MomentsTypes)

local MomentsCommon = require(Parent.MomentsCommon)
local CreationFlowState = require(MomentsCreation.Enums.CreationFlowState)
local createNavigationMachine = require(MomentsCreation.Stores.createNavigationMachine)
local createSelectionStore = require(MomentsCreation.Stores.createSelectionStore)
local createDescriptionStore = require(MomentsCreation.Stores.createDescriptionStore)
local createEditsStore = require(MomentsCreation.Stores.createEditsStore)
local FFlagMomentsTTSDraftRestore = require(MomentsCreation.Flags.FFlagMomentsTTSDraftRestore)
local FFlagMomentsAvatarMomentAutoAddMusic = require(MomentsCreation.Flags.FFlagMomentsAvatarMomentAutoAddMusic)
local FFlagMomentsCreationGalleryExitAnalytics = MomentsCommon.Flags.FFlagMomentsCreationGalleryExitAnalytics
local createComputed = Signals.createComputed
local createSignal = Signals.createSignal
local FFlagMomentTextGenerationFilteredSignal = MomentsCommon.Flags.FFlagMomentTextGenerationFilteredSignal
local GetFFlagEnableMomentTextGeneration = MomentsCommon.Flags.GetFFlagEnableMomentTextGeneration

return function()
    -- Line: 121
    -- upvalues: createNavigationMachine (val), CreationFlowState (val), createSelectionStore (val)
    -- upvalues: createDescriptionStore (val), createEditsStore (val), createSignal (val)
    -- upvalues: FFlagMomentsAvatarMomentAutoAddMusic (val), FFlagMomentsCreationGalleryExitAnalytics (val)
    -- upvalues: createComputed (val), FFlagMomentTextGenerationFilteredSignal (val)
    -- upvalues: GetFFlagEnableMomentTextGeneration (val), FFlagMomentsTTSDraftRestore (val)
    local v1, v2
    local u3 = createNavigationMachine(CreationFlowState.Gallery)
    local u5 = createSelectionStore()
    local u7 = createDescriptionStore()
    local u9 = createEditsStore()
    local v3, u13 = createSignal(false)
    local v4, u17 = createSignal({})
    local v5, u21 = createSignal(nil)
    local v6, v7 = createSignal(false)
    local v8, v9 = createSignal(nil)
    local v10, v11 = createSignal(nil)
    local v12, u37 = createSignal(nil)
    local v13 = nil
    local u46 = nil

    if FFlagMomentsAvatarMomentAutoAddMusic then
        local v14
        v1, v14 = createSignal(nil)
        v13 = v1
        u46 = v14
    end

    v1 = nil
    local u55 = nil

    if FFlagMomentsCreationGalleryExitAnalytics then
        local v15
        v2, v15 = createSignal(nil)
        v1 = v2
        u55 = v15
    end

    v2 = createComputed(function(a1) -- Line: 162; upvalues: u9 (val)
        return u9.getMap(a1).trim
    end)

    return {
        getStep = u3.getStep,
        getCurrentState = u3.getStep,
        canNavigate = u3.canNavigate,
        navigate = u3.navigate,
        getActive = v3,
        getSelectedCapture = u5.getSelectedCapture,
        getDescription = u7.getDescription,
        getGeneratedDescription = u7.getGeneratedDescription,
        getGenerationToken = u7.getGenerationToken,
        getGeneratedTextFeedback = u7.getGeneratedTextFeedback,
        getGeneratedSummary = u7.getGeneratedSummary,
        getCommentsEnabled = u7.getCommentsEnabled,
        getMusicList = v4,
        getMusicEdit = createComputed(function(a1) -- Line: 165; upvalues: u9 (val)
            return u9.getMap(a1).music
        end),
        getTextOverlayEdits = createComputed(function(a1) -- Line: 168; upvalues: u9 (val)
            return u9.getMap(a1).text
        end),
        getTrimEdit = v2,
        getEditsMap = u9.getMap,
        getActiveSession = v5,
        getIsGenerating = v6,
        getActiveGeneration = v8,
        getTTSAudio = v10,
        getPendingRestoredVoice = v12,
        getGalleryPickedCapture = v1,
        getMusicAutoAdd = v13,
        updateCurrentState = function(a1) -- Line: 174; upvalues: u3 (val)
            u3.reset(a1)
        end,
        onSelectedCaptureUpdated = function(a1) -- Line: 179; upvalues: u5 (val)
            u5.setSelectedCapture(a1)
        end,
        updateDescription = function(a1) -- Line: 184; upvalues: u7 (val); types: a1: string
            u7.setDescription(a1)
        end,
        setGeneratedDescription = function(a1) -- Line: 188; upvalues: u7 (val); types: a1: string?
            u7.setGeneratedDescription(a1)
        end,
        setGenerationToken = function(a1) -- Line: 196; upvalues: u7 (val); types: a1: string?
            u7.setGenerationToken(a1)
        end,
        setGeneratedTextFeedback = function(a1) -- Line: 204; upvalues: u7 (val); types: a1: string?
            u7.setGeneratedTextFeedback(a1)
        end,
        setGeneratedSummary = function(a1) -- Line: 192; upvalues: u7 (val); types: a1: string?
            u7.setGeneratedSummary(a1)
        end,
        updateCommentsEnabled = function(a1) -- Line: 208; upvalues: u7 (val); types: a1: boolean
            u7.setCommentsEnabled(a1)
        end,
        updateTrimEdit = function(a1) -- Line: 213; upvalues: u9 (val)
            u9.setCommitted("trim", a1)
        end,
        updateMusicEdit = function(a1) -- Line: 218; upvalues: u9 (val)
            u9.setCommitted("music", a1)
        end,
        updateTextOverlayEdits = function(a1) -- Line: 223; upvalues: u9 (val); types: a1: table?
            u9.setCommitted("text", a1)
        end,
        setCommittedEdit = u9.setCommitted,
        setActiveSession = u21,
        setIsGenerating = v7,
        setActiveGeneration = v9,
        setTTSAudio = v11,
        setPendingRestoredVoice = function(a1) -- Line: 200; upvalues: u37 (val)
            u37(a1)
        end,
        setGalleryPickedCapture = u55,
        setMusicAutoAdd = u46,
        onMusicSearchRetrieved = function(a1) -- Line: 228; upvalues: u17 (val); types: a1: table
            u17(a1)
        end,
        clearEdits = function(a1)
            -- Line: 233
            -- upvalues: u13 (val), u5 (val), u3 (val), u7 (val), FFlagMomentTextGenerationFilteredSignal (upval)
            -- upvalues: GetFFlagEnableMomentTextGeneration (upval), u17 (val), u9 (val), u21 (val)
            -- upvalues: FFlagMomentsTTSDraftRestore (upval), u37 (val)
            -- upvalues: FFlagMomentsCreationGalleryExitAnalytics (upval), u55 (ref)
            -- upvalues: FFlagMomentsAvatarMomentAutoAddMusic (upval), u46 (ref)
            u13(true)
            u5.setSelectedCapture(nil)
            u3.reset(a1)
            u7.setDescription("")
            u7.setCommentsEnabled(true)

            if FFlagMomentTextGenerationFilteredSignal or GetFFlagEnableMomentTextGeneration() then
                u7.setGeneratedDescription(nil)
                u7.setGenerationToken(nil)
                u7.setGeneratedTextFeedback(nil)
                u7.setGeneratedSummary(nil)
            end

            u17({})
            u9.clear()
            u21(nil)

            if FFlagMomentsTTSDraftRestore then
                u37(nil)
            end

            if FFlagMomentsCreationGalleryExitAnalytics and u55 ~= nil then
                u55(nil)
            end

            if FFlagMomentsAvatarMomentAutoAddMusic and u46 ~= nil then
                u46(nil)
            end
        end,
    }
end