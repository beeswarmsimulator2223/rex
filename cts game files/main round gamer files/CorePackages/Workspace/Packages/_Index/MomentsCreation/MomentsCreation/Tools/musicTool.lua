-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.MomentsCreation.MomentsCreation.Tools.musicTool
-- Decompile time: 1.92 ms

local MomentsCreation = script:FindFirstAncestor("MomentsCreation")
local Parent = MomentsCreation.Parent
local BuilderIcons = require(Parent.BuilderIcons)
local MomentsCommon = require(Parent.MomentsCommon)
local React = require(Parent.React)
local CreationFlowState = require(MomentsCreation.Enums.CreationFlowState)
local MomentType = require(MomentsCreation.Enums.MomentType)

require(MomentsCreation.Types.CreationFlowTypes)

local createEditSession = require(MomentsCreation.Stores.createEditSession)
local MusicOverlay = require(MomentsCreation.Components.MusicOverlay)
local MusicPickerV2Container = require(MomentsCreation.Components.MusicPickerV2Container)
local FFlagMomentsCreationMusicPickerV2 = require(MomentsCreation.Flags.FFlagMomentsCreationMusicPickerV2)
local FFlagMomentsCreateAvatarPosts = (require(Parent.SharedFlags)).FFlagMomentsCreateAvatarPosts
local EventNames = MomentsCommon.Analytics.EventNames

return {
    kind = "music",
    presentation = "Overlay",
    zIndex = 2,
    step = CreationFlowState.Music,
    cta = {
        localizationKey = "Feature.Moments.Action.AddMusic",
        order = 2,
        icon = BuilderIcons.Icon.MusicNote,
        analyticsEvent = EventNames.EditingFlowMusicButtonPressed,
        commitAnalyticsEvent = EventNames.EditingFlowMusicDoneButtonPressed,
        cancelAnalyticsEvent = EventNames.EditingFlowMusicBackButtonPressed,
    },
    supportedCaptureTypes = {Enum.CaptureType.Video, Enum.CaptureType.Screenshot},
    supportedMomentTypes = if not FFlagMomentsCreateAvatarPosts then nil else {MomentType.Avatar},
    createSession = function() -- Line: 44; upvalues: createEditSession (val)
        return createEditSession()
    end,
    renderEditor = function(a1)
        -- Line: 47
        -- upvalues: FFlagMomentsCreationMusicPickerV2 (val), React (val), MusicPickerV2Container (val)
        -- upvalues: MusicOverlay (val)
        if FFlagMomentsCreationMusicPickerV2 then
            return React.createElement(
                MusicPickerV2Container,
                {controller = a1}
            )
        end

        return React.createElement(
            MusicOverlay,
            {controller = a1}
        )
    end,
    toEdits = function(a1) -- Line: 53
        return {music = a1}
    end,
}