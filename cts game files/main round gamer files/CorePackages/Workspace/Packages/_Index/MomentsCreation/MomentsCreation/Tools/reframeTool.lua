-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.MomentsCreation.MomentsCreation.Tools.reframeTool
-- Decompile time: 1.66 ms

local MomentsCreation = script:FindFirstAncestor("MomentsCreation")
local Parent = MomentsCreation.Parent
local BuilderIcons = require(Parent.BuilderIcons)
local React = require(Parent.React)
local CreationFlowState = require(MomentsCreation.Enums.CreationFlowState)
local ReframePanel = require(MomentsCreation.Components.Reframe.ReframePanel)

require(MomentsCreation.Types.CreationFlowTypes)

local createReframeSession = require(MomentsCreation.Reframe.createReframeSession)
local isDmrReady = require(MomentsCreation.Capture.isDmrReady)

return {
    kind = "reframe",
    presentation = "Step",
    zIndex = 1,
    layout = "SidePanel",
    step = CreationFlowState.Reframe,
    cta = {
        localizationKey = "Feature.Moments.Reframe.Tool.Cta",
        order = 0,
        icon = BuilderIcons.Icon.FrameCamera,
    },
    supportedCaptureTypes = {Enum.CaptureType.Video},
    isAvailable = function(a1) -- Line: 35; upvalues: isDmrReady (val)
        return isDmrReady(a1.capture)
    end,
    createSession = function() -- Line: 38; upvalues: createReframeSession (val)
        return createReframeSession()
    end,
    renderEditor = function(a1, a2) -- Line: 42; upvalues: React (val), ReframePanel (val)
        return React.createElement(
            ReframePanel,
            {layoutOrder = 2, controller = a1, placement = a2 or "Below"}
        )
    end,
    toEdits = function(a1) -- Line: 51
        return {}
    end,
}