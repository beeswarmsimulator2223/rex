-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.MomentsCreation.MomentsCreation.Components.StickerOverlay.StickerOverlayLayer
-- Decompile time: 4.20 ms

local MomentsCreation = script:FindFirstAncestor("MomentsCreation")
local Parent = MomentsCreation.Parent
local Dash = require(Parent.Dash)
local Foundation = require(Parent.Foundation)
local MomentsCommon = require(Parent.MomentsCommon)
local React = require(Parent.React)
local Signals = require(Parent.Signals)
local SignalsReact = require(Parent.SignalsReact)
local View = Foundation.View
local useCallback = React.useCallback
local useMemo = React.useMemo
local useSignalState = SignalsReact.useSignalState
local OverlayDisplay = MomentsCommon.Components.OverlayDisplay
local StickerOverlay = MomentsCommon.Components.StickerOverlay
local CreationFlowState = require(MomentsCreation.Enums.CreationFlowState)

require(MomentsCreation.Types.CreationFlowTypes)
require(Parent.MomentsTypes)

return function(a1)
    -- Line: 43
    -- upvalues: useSignalState (val), useMemo (val), Signals (val), CreationFlowState (val), useCallback (val)
    -- upvalues: React (val), View (val), Foundation (val), StickerOverlay (val), Dash (val), OverlayDisplay (val)
    -- types: a1: table
    local controller = a1.controller
    local v1 = useSignalState(controller.getStep)
    local v2 = useSignalState(a1.ctx.getItemSize)
    local stickerOverlays = useSignalState(controller.getComposedEdits).stickerOverlays
    local v3 = {controller}
    local v4 = useSignalState(
        (useMemo(
            function() -- Line: 52; upvalues: Signals (upval), controller (val)
                return Signals.createComputed(function(a1) -- Line: 53; upvalues: controller (upval)
                    local v1 = controller.getActiveSession(a1)

                    if v1 ~= nil then
                        return (v1.getDraft(a1))
                    end

                    return nil
                end)
            end,
            v3
        ))
    )
    v3 = v1 == CreationFlowState.StickerOverlay
    local v5 = v4 and v4[1]
    local v6 = {controller}
    local v7 = useCallback(
        function() -- Line: 63; upvalues: controller (val)
            controller.beginTool("sticker")
        end,
        v6
    )
    local v8 = {controller}
    local v9 = useCallback(
        function(a1) -- Line: 67; upvalues: controller (val); types: a1: table?
            controller.updateCommittedEdit("sticker", a1)
        end,
        v8
    )

    if not v3 then
        if stickerOverlays ~= nil and #stickerOverlays ~= 0 then
            v6 = v1 == CreationFlowState.Preview
            return React.createElement(
                OverlayDisplay,
                {
                    editable = false,
                    draggable = v6,
                    itemSize = v2,
                    scaleType = Enum.ScaleType.Crop,
                    onOverlayActivated = if not v6 then nil else v7,
                    onOverlayDragEnd = if not v6 then nil else v9,
                    overlayEdits = stickerOverlays,
                    overlayComponent = StickerOverlay,
                    zIndex = a1.zIndex,
                }
            )
        end

        return nil
    end

    return React.createElement(
        View,
        {
            tag = "size-full bg-over-media-0",
            stateLayer = {affordance = Foundation.Enums.StateLayerAffordance.None},
            ZIndex = a1.zIndex or 1,
        },
        {
            ImageOverlay = if v5 == nil or v5.stickerURI == nil then
                nil
            else
                React.createElement(
                    StickerOverlay,
                    {
                        overlayEdit = Dash.joinDeep(
                            v5,
                            {rotation = 0, position = UDim2.fromScale(0.5, 0.5)}
                        ),
                    }
                ),
        }
    )
end