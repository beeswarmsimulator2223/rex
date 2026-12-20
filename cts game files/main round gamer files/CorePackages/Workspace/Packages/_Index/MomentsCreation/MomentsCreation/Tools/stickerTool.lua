-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.MomentsCreation.MomentsCreation.Tools.stickerTool
-- Decompile time: 2.13 ms

local MomentsCreation = script:FindFirstAncestor("MomentsCreation")
local Parent = MomentsCreation.Parent
local BuilderIcons = require(Parent.BuilderIcons)
local MomentsCommon = require(Parent.MomentsCommon)
local React = require(Parent.React)
local CreationFlowState = require(MomentsCreation.Enums.CreationFlowState)

require(MomentsCreation.Types.CreationFlowTypes)

local createEditSession = require(MomentsCreation.Stores.createEditSession)
local StickerOverlayControls = require(MomentsCreation.Components.StickerOverlay.StickerOverlayControls)
local StickerOverlayLayer = require(MomentsCreation.Components.StickerOverlay.StickerOverlayLayer)
local EventNames = MomentsCommon.Analytics.EventNames

return {
    kind = "sticker",
    presentation = "Step",
    zIndex = 3,
    step = CreationFlowState.StickerOverlay,
    cta = {
        localizationKey = "Feature.Moments.Action.AddSticker",
        order = 4,
        icon = BuilderIcons.Icon.SquareFaceEmoji,
        analyticsEvent = EventNames.EditingFlowStickerOverlayButtonPressed,
        commitAnalyticsEvent = EventNames.EditingFlowStickerOverlayDoneButtonPressed,
        cancelAnalyticsEvent = EventNames.EditingFlowStickerOverlayBackButtonPressed,
    },
    supportedCaptureTypes = {Enum.CaptureType.Video},
    createSession = function() -- Line: 40; upvalues: createEditSession (val)
        return createEditSession()
    end,
    renderEditor = function(a1) -- Line: 43; upvalues: React (val), StickerOverlayControls (val)
        return React.createElement(
            StickerOverlayControls,
            {layoutOrder = 2, controller = a1}
        )
    end,
    renderPreviewLayer = function(a1, a2) -- Line: 48; upvalues: React (val), StickerOverlayLayer (val)
        return React.createElement(
            StickerOverlayLayer,
            {zIndex = 3, controller = a1, ctx = a2}
        )
    end,
    toEdits = function(a1) -- Line: 51
        local v1 = a1 and a1[1]

        if v1 ~= nil and v1.stickerURI ~= nil and v1.stickerURI ~= "" then
            return {stickerOverlays = a1}
        end

        return {}
    end,
}