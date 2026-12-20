-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.MomentsCreation.MomentsCreation.Analytics.makeCreationEventFields
-- Decompile time: 4.86 ms

local Parent = script:FindFirstAncestor("MomentsCreation").Parent
local MomentsCommon = require(Parent.MomentsCommon)

require(Parent.MomentsTypes)

local EventNames = MomentsCommon.Analytics.EventNames
local FunnelEventNames = MomentsCommon.Analytics.FunnelEventNames
local SessionManager = MomentsCommon.Analytics.SessionManager
local GetFFlagEnableMomentTextGeneration = MomentsCommon.Flags.GetFFlagEnableMomentTextGeneration
local CreationFlowSteps = FunnelEventNames.CreationFlowSteps
local u21 = {}
u21[EventNames.MomentsEditingFlowContinueToEditButtonPressed] = CreationFlowSteps.GalleryItemSelectedContinuePressed
u21[EventNames.MomentsEditingFlowContinueToDescriptionButtonPressed] = CreationFlowSteps.EditingScreenContinuePressed
u21[EventNames.MomentsEditingFlowPublished] = CreationFlowSteps.Published
u21[EventNames.EditingFlowGalleryPageAppear] = CreationFlowSteps.CreateIntent
u21[EventNames.EditingFlowEditPageAppear] = CreationFlowSteps.GalleryItemSelectedContinuePressed
u21[EventNames.EditingFlowPreviewPageAppear] = CreationFlowSteps.EditingScreenContinuePressed
u21[EventNames.MomentsEditingFlowExited] = CreationFlowSteps.CreateIntent
local u36 = {
    Gallery = CreationFlowSteps.GalleryItemSelectedContinuePressed,
    Preview = CreationFlowSteps.EditingScreenContinuePressed,
    Description = CreationFlowSteps.EditingScreenContinuePressed,
}

return {
    makeStepField = function(a1) -- Line: 82; upvalues: u21 (val); types: a1: string
        local v1 = u21[a1]

        if v1 == nil then
            return {}
        end

        return {step = v1}
    end,
    makeStepFieldFromState = function(a1) -- Line: 92; upvalues: u36 (val); types: a1: string?
        local v1

        if (if a1 == nil then nil else u36[a1]) == nil then
            return {}
        end

        return {step = v1}
    end,
    makeToolField = function(a1) -- Line: 101; types: a1: table?
        if a1 ~= nil and a1.kind ~= nil then
            return {tool = a1.kind}
        end

        return {}
    end,
    makeToolFieldFromKind = function(a1) -- Line: 110; types: a1: string?
        if a1 == nil then
            return {}
        end

        return {tool = a1}
    end,
    makeCreationBaseFields = function(a1) -- Line: 124; types: a1: string?
        if a1 == nil then
            return {}
        end

        return {creationSessionId = a1}
    end,
    makeVoiceEventFields = function(a1) -- Line: 134; upvalues: SessionManager (val), FunnelEventNames (val); types: a1: table?
        local v1 = {tool = "voice"}
        local v2 = SessionManager.getSessionId(FunnelEventNames.FunnelTypes.CreationFlow)

        for i, j in if v2 ~= nil then {creationSessionId = v2} else {} do
            v1[i] = j
        end

        if a1 ~= nil then
            for k, n in a1 do
                v1[k] = n
            end
        end

        return v1
    end,
    makeTextOverlayEventFields = function(a1) -- Line: 151; upvalues: SessionManager (val), FunnelEventNames (val); types: a1: table?
        local v1 = {tool = "text"}
        local v2 = SessionManager.getSessionId(FunnelEventNames.FunnelTypes.CreationFlow)

        for i, j in if v2 ~= nil then {creationSessionId = v2} else {} do
            v1[i] = j
        end

        if a1 ~= nil then
            for k, n in a1 do
                v1[k] = n
            end
        end

        return v1
    end,
    makeTextOverlayPublishSummaryFields = function(a1) -- Line: 174
        if a1 == nil then
            return {}
        end

        local v1 = {}
        local textOverlayStyle = a1.textOverlayStyle

        if textOverlayStyle ~= nil then
            if textOverlayStyle.font ~= nil then
                v1.font = textOverlayStyle.font.Name
            end

            if textOverlayStyle.fontSize ~= nil then
                v1.fontSize = tostring(textOverlayStyle.fontSize)
            end

            if textOverlayStyle.fontColor ~= nil then
                v1.color = "#" .. textOverlayStyle.fontColor:ToHex()
            end

            if textOverlayStyle.textXAlignment ~= nil then
                v1.alignment = textOverlayStyle.textXAlignment.Name
            end
        end

        if a1.rotation ~= nil then
            v1.rotation = tostring(a1.rotation)
        end

        if typeof(a1.position) == "UDim2" then
            v1.positionX = tostring(a1.position.X.Scale)
            v1.positionY = tostring(a1.position.Y.Scale)
        end

        if a1.scale ~= nil then
            v1.scale = tostring(a1.scale)
        end

        if next(v1) == nil then
            return {}
        end

        return v1
    end,
    makeVoicePublishSummaryFields = function(a1, a2, a3) -- Line: 213; types: a2: number?, a3: number?
        if a1 == nil then
            return {}
        end

        local v1 = {}

        if a1.voiceId ~= nil then
            v1.ttsVoiceId = tostring(a1.voiceId)
        end

        if a1.text ~= nil then
            v1.ttsCharCount = tostring(utf8.len(a1.text) or #a1.text)
        end

        if a3 ~= nil and a3 > 0 then
            v1.ttsDuration = tostring(a3)
        end

        local v2 = a1.startTime or 0
        v1.ttsStartTimeSeconds = tostring(v2)

        if a2 ~= nil then
            v1.ttsVideoDurationSeconds = tostring(a2)
            v1.ttsStartTimeFraction = tostring(if not (a2 > 0) then 0 else v2 / a2)
        end

        return v1
    end,
    makeCaptureDescriptorFields = function(a1) -- Line: 263
        local v1 = {
            sourcePlaceId = tostring(a1.SourcePlaceId),
            localId = tostring(a1.LocalId),
        }
        local CaptureType = a1.CaptureType
        v1.captureType = if typeof(CaptureType) ~= "EnumItem" then
            if CaptureType ~= nil then tostring(CaptureType) else nil
        else
            CaptureType.Name
        v1.universeId = tostring(a1.SourceUniverseId)

        return v1
    end,
    makeGeneratedTextOutcomeFields = function(a1, a2, a3, a4)
        -- Line: 293
        -- upvalues: GetFFlagEnableMomentTextGeneration (val)
        -- types: a1: string?, a2: string?, a3: string?, a4: string?
        if not GetFFlagEnableMomentTextGeneration() then
            return {}
        end

        local v1 = {
            generatedDescriptionOutcome = if a1 ~= nil then
                if a2 ~= a1 then
                    if a2 == nil then "discarded" else if a2 == "" then "discarded" else "edited"
                else
                    "verbatim"
            else
                "none",
        }
        v1.generatedSummaryOutcome = if a3 ~= nil then
            if a4 ~= a3 then
                if a4 == nil then "discarded" else if a4 == "" then "discarded" else "edited"
            else
                "verbatim"
        else
            "none"

        return v1
    end,
    classifyGeneratedTextOutcome = function(a1, a2) -- Line: 276; types: a1: string?, a2: string?
        if a1 == nil then
            return "none"
        end

        if a2 == a1 then
            return "verbatim"
        end

        if a2 ~= nil and a2 ~= "" then
            return "edited"
        end

        return "discarded"
    end,
    enumName = function(a1) -- Line: 245
        if typeof(a1) == "EnumItem" then
            return a1.Name
        end

        if a1 == nil then
            return nil
        end

        return (tostring(a1))
    end,
}