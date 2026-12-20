-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.MomentsCommon.MomentsCommon.Analytics.FunnelEventActionList
-- Decompile time: 5.56 ms

local MomentsCommon = script:FindFirstAncestor("MomentsCommon")
local EventNames = require(MomentsCommon.Analytics.EventNames)
local FunnelEventNames = require(MomentsCommon.Analytics.FunnelEventNames)
local GetFFlagMomentsCreationSaveDraft = require(MomentsCommon.Flags.GetFFlagMomentsCreationSaveDraft)
local FunnelTypes = FunnelEventNames.FunnelTypes
local CreationFlowSteps = FunnelEventNames.CreationFlowSteps
local MusicEnhancementSteps = FunnelEventNames.MusicEnhancementSteps
local TrimEnhancementSteps = FunnelEventNames.TrimEnhancementSteps
local TextOverlayEnhancementSteps = FunnelEventNames.TextOverlayEnhancementSteps
local StickerOverlayEnhancementSteps = FunnelEventNames.StickerOverlayEnhancementSteps
local VoiceEnhancementSteps = FunnelEventNames.VoiceEnhancementSteps
local DraftRecoverySteps = FunnelEventNames.DraftRecoverySteps
local v1 = {}
v1[EventNames.EditingFlowGalleryItemSelected] = {{funnelType = FunnelTypes.CreationFlow, stepKey = CreationFlowSteps.GalleryItemSelected}}
v1[EventNames.MomentsEditingFlowContinueToEditButtonPressed] = {
    {
        funnelType = FunnelTypes.CreationFlow,
        stepKey = CreationFlowSteps.GalleryItemSelectedContinuePressed,
    },
}
v1[EventNames.MomentsEditingFlowContinueToDescriptionButtonPressed] = {
    {
        funnelType = FunnelTypes.CreationFlow,
        stepKey = CreationFlowSteps.EditingScreenContinuePressed,
    },
}
local MomentsEditingFlowPublished = EventNames.MomentsEditingFlowPublished
v1[MomentsEditingFlowPublished] = if not GetFFlagMomentsCreationSaveDraft() then
    {
        {
            endSession = true,
            funnelType = FunnelTypes.CreationFlow,
            stepKey = CreationFlowSteps.Published,
        },
    }
else
    {
        {
            endSession = true,
            funnelType = FunnelTypes.CreationFlow,
            stepKey = CreationFlowSteps.Published,
        },
        {
            endSession = true,
            onlyIfSessionOpen = true,
            funnelType = FunnelTypes.DraftRecovery,
            stepKey = DraftRecoverySteps.DraftPublished,
        },
    }
v1[EventNames.EditingFlowMusicButtonPressed] = {
    {
        funnelType = FunnelTypes.MusicEnhancement,
        stepKey = MusicEnhancementSteps.MusicButtonPressed,
    },
}
v1[EventNames.EditingFlowMusicSelected] = {
    {
        funnelType = FunnelTypes.MusicEnhancement,
        stepKey = MusicEnhancementSteps.MusicSelected,
    },
}
v1[EventNames.EditingFlowMusicDoneButtonPressed] = {
    {
        endSession = true,
        funnelType = FunnelTypes.MusicEnhancement,
        stepKey = MusicEnhancementSteps.MusicApplied,
    },
}
v1[EventNames.EditingFlowMusicBackButtonPressed] = {{endSession = true, funnelType = FunnelTypes.MusicEnhancement}}
v1[EventNames.EditingFlowTextOverlayButtonPressed] = {
    {
        funnelType = FunnelTypes.TextOverlayEnhancement,
        stepKey = TextOverlayEnhancementSteps.TextOverlayButtonPressed,
    },
}
v1[EventNames.EditingFlowTextOverlayDoneButtonPressed] = {
    {
        endSession = true,
        funnelType = FunnelTypes.TextOverlayEnhancement,
        stepKey = TextOverlayEnhancementSteps.TextOverlayCompleted,
    },
}
v1[EventNames.EditingFlowTextOverlayBackButtonPressed] = {{endSession = true, funnelType = FunnelTypes.TextOverlayEnhancement}}
v1[EventNames.EditingFlowStickerOverlayButtonPressed] = {
    {
        funnelType = FunnelTypes.StickerOverlayEnhancement,
        stepKey = StickerOverlayEnhancementSteps.StickerOverlayButtonPressed,
    },
}
v1[EventNames.EditingFlowStickerSelected] = {
    {
        funnelType = FunnelTypes.StickerOverlayEnhancement,
        stepKey = StickerOverlayEnhancementSteps.StickerOverlaySelected,
    },
}
v1[EventNames.EditingFlowStickerOverlayDoneButtonPressed] = {
    {
        endSession = true,
        funnelType = FunnelTypes.StickerOverlayEnhancement,
        stepKey = StickerOverlayEnhancementSteps.StickerOverlayCompleted,
    },
}
v1[EventNames.EditingFlowStickerOverlayBackButtonPressed] = {{endSession = true, funnelType = FunnelTypes.StickerOverlayEnhancement}}
v1[EventNames.EditingFlowTrimButtonPressed] = {
    {
        funnelType = FunnelTypes.TrimEnhancement,
        stepKey = TrimEnhancementSteps.TrimButtonPressed,
    },
}
v1[EventNames.EditingFlowTrimDoneButtonPressed] = {
    {
        endSession = true,
        funnelType = FunnelTypes.TrimEnhancement,
        stepKey = TrimEnhancementSteps.TrimCompleted,
    },
}
v1[EventNames.EditingFlowTrimBackButtonPressed] = {{endSession = true, funnelType = FunnelTypes.TrimEnhancement}}
v1[EventNames.EditingFlowVoiceButtonPressed] = {
    {
        funnelType = FunnelTypes.VoiceEnhancement,
        stepKey = VoiceEnhancementSteps.VoiceButtonPressed,
    },
}
v1[EventNames.EditingFlowVoiceTextEntered] = {
    {
        funnelType = FunnelTypes.VoiceEnhancement,
        stepKey = VoiceEnhancementSteps.VoiceTextEntered,
    },
}
v1[EventNames.EditingFlowVoiceGeneratePressed] = {
    {
        funnelType = FunnelTypes.VoiceEnhancement,
        stepKey = VoiceEnhancementSteps.VoiceGeneratePressed,
    },
}
v1[EventNames.EditingFlowVoiceGenerateSucceeded] = {
    {
        funnelType = FunnelTypes.VoiceEnhancement,
        stepKey = VoiceEnhancementSteps.VoiceGenerateSucceeded,
    },
}
v1[EventNames.EditingFlowVoiceDoneButtonPressed] = {
    {
        endSession = true,
        funnelType = FunnelTypes.VoiceEnhancement,
        stepKey = VoiceEnhancementSteps.VoiceApplied,
    },
}
v1[EventNames.EditingFlowVoiceDeleteChangePressed] = {{endSession = true, funnelType = FunnelTypes.VoiceEnhancement}}
local MomentsEditingFlowExited = EventNames.MomentsEditingFlowExited
v1[MomentsEditingFlowExited] = if not GetFFlagMomentsCreationSaveDraft() then
    {
        {endSession = true, funnelType = FunnelTypes.CreationFlow},
        {endSession = true, funnelType = FunnelTypes.MusicEnhancement},
        {endSession = true, funnelType = FunnelTypes.TextOverlayEnhancement},
        {endSession = true, funnelType = FunnelTypes.StickerOverlayEnhancement},
        {endSession = true, funnelType = FunnelTypes.TrimEnhancement},
        {endSession = true, funnelType = FunnelTypes.VoiceEnhancement},
    }
else
    {
        {endSession = true, funnelType = FunnelTypes.CreationFlow},
        {endSession = true, funnelType = FunnelTypes.MusicEnhancement},
        {endSession = true, funnelType = FunnelTypes.TextOverlayEnhancement},
        {endSession = true, funnelType = FunnelTypes.StickerOverlayEnhancement},
        {endSession = true, funnelType = FunnelTypes.TrimEnhancement},
        {endSession = true, funnelType = FunnelTypes.VoiceEnhancement},
        {endSession = true, onlyIfSessionOpen = true, funnelType = FunnelTypes.DraftRecovery},
    }
v1[EventNames.DraftRestoreSucceededEvent] = {{funnelType = FunnelTypes.DraftRecovery, stepKey = DraftRecoverySteps.DraftRestored}}
local MomentsReturnToGallery = EventNames.MomentsReturnToGallery
v1[MomentsReturnToGallery] = if not GetFFlagMomentsCreationSaveDraft() then
    {}
else
    {{endSession = true, onlyIfSessionOpen = true, funnelType = FunnelTypes.DraftRecovery}}

return v1