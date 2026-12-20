-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.MomentsCreation.MomentsCreation.Tools.trimTool
-- Decompile time: 1.67 ms

local MomentsCreation = script:FindFirstAncestor("MomentsCreation")
local Parent = MomentsCreation.Parent
local BuilderIcons = require(Parent.BuilderIcons)
local MomentsCommon = require(Parent.MomentsCommon)
local React = require(Parent.React)
local CreationFlowState = require(MomentsCreation.Enums.CreationFlowState)

require(MomentsCreation.Types.CreationFlowTypes)

local createEditSession = require(MomentsCreation.Stores.createEditSession)
local TrimmingView = require(MomentsCreation.Components.TrimmingView)
local EventNames = MomentsCommon.Analytics.EventNames

return {
    kind = "trim",
    presentation = "Step",
    zIndex = 1,
    step = CreationFlowState.Trimming,
    cta = {
        localizationKey = "Feature.Moments.Action.TrimVideo",
        order = 1,
        icon = BuilderIcons.Icon.ThreeBarsVerticalTrianglesHorizontal,
        analyticsEvent = EventNames.EditingFlowTrimButtonPressed,
        commitAnalyticsEvent = EventNames.EditingFlowTrimDoneButtonPressed,
        cancelAnalyticsEvent = EventNames.EditingFlowTrimBackButtonPressed,
    },
    supportedCaptureTypes = {Enum.CaptureType.Video},
    createSession = function() -- Line: 39; upvalues: createEditSession (val)
        return createEditSession()
    end,
    renderEditor = function(a1) -- Line: 42; upvalues: React (val), TrimmingView (val)
        return React.createElement(
            TrimmingView,
            {layoutOrder = 2, controller = a1}
        )
    end,
    toEdits = function(a1) -- Line: 49
        return {trim = a1}
    end,
}