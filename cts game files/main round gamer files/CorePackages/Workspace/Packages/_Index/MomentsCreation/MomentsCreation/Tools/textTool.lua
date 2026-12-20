-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.MomentsCreation.MomentsCreation.Tools.textTool
-- Decompile time: 2.31 ms

local MomentsCreation = script:FindFirstAncestor("MomentsCreation")
local Parent = MomentsCreation.Parent
local BuilderIcons = require(Parent.BuilderIcons)
local MomentsCommon = require(Parent.MomentsCommon)
local React = require(Parent.React)
local CreationFlowState = require(MomentsCreation.Enums.CreationFlowState)
local MomentType = require(MomentsCreation.Enums.MomentType)

require(MomentsCreation.Types.CreationFlowTypes)

local createEditSession = require(MomentsCreation.Stores.createEditSession)
local TextOverlayControls = require(MomentsCreation.Components.TextOverlay.TextOverlayControls)
local TextOverlayLayer = require(MomentsCreation.Components.TextOverlay.TextOverlayLayer)
local FFlagMomentsTextOverlayOnPhotos = require(MomentsCreation.Flags.FFlagMomentsTextOverlayOnPhotos)
local FFlagMomentsCreateAvatarPosts = require(Parent.SharedFlags).FFlagMomentsCreateAvatarPosts
local EventNames = MomentsCommon.Analytics.EventNames

return {
    kind = "text",
    presentation = "Step",
    zIndex = 3,
    step = CreationFlowState.TextOverlay,
    cta = {
        localizationKey = "Feature.Moments.Action.AddText",
        order = 3,
        icon = BuilderIcons.Icon.TextUppercaseALowercaseA,
        analyticsEvent = EventNames.EditingFlowTextOverlayButtonPressed,
        commitAnalyticsEvent = EventNames.EditingFlowTextOverlayDoneButtonPressed,
        cancelAnalyticsEvent = EventNames.EditingFlowTextOverlayBackButtonPressed,
    },
    supportedCaptureTypes = if not FFlagMomentsTextOverlayOnPhotos then
        {Enum.CaptureType.Video}
    else
        {Enum.CaptureType.Video, Enum.CaptureType.Screenshot},
    supportedMomentTypes = if not FFlagMomentsCreateAvatarPosts then nil else {MomentType.Avatar},
    createSession = function() -- Line: 46; upvalues: createEditSession (val)
        return createEditSession()
    end,
    renderEditor = function(a1) -- Line: 49; upvalues: React (val), TextOverlayControls (val)
        return React.createElement(
            TextOverlayControls,
            {layoutOrder = 2, controller = a1}
        )
    end,
    renderPreviewLayer = function(a1, a2) -- Line: 54; upvalues: React (val), TextOverlayLayer (val)
        return React.createElement(
            TextOverlayLayer,
            {zIndex = 3, controller = a1, ctx = a2}
        )
    end,
    toEdits = function(a1) -- Line: 57
        local v1 = a1 and a1[1]

        if v1 ~= nil and v1.text ~= "" then
            return {textOverlays = a1}
        end

        return {}
    end,
}