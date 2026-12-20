-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.MomentsCommon.MomentsCommon.Components.StickerOverlay
-- Decompile time: 3.10 ms

local Parent = script:FindFirstAncestor("MomentsCommon").Parent
local Foundation = require(Parent.Foundation)
local React = require(Parent.React)
local View = Foundation.View
local Image = Foundation.Image
local useCallback = React.useCallback

require(Parent.MomentsTypes)

return function(a1)
    -- Line: 30
    -- upvalues: React (val), useCallback (val), View (val), Foundation (val), Image (val)
    -- types: a1: table
    local u4 = React.useRef(nil)
    local u8 = React.useRef(nil)
    local v1 = {a1.containerRef}
    local u13 = useCallback(
        function(a1_2, a2) -- Line: 34; upvalues: a1 (val), u8 (val); types: a1_2: userdata, a2: userdata
            if a1.containerRef and a1.containerRef.current then
                u8.current = a2
            end
        end,
        v1
    )
    local v2 = {a1.onActivated, a1.onDragEnd}
    local u19 = useCallback(
        function(a1_2, a2) -- Line: 40; upvalues: u8 (val), a1 (val); types: a1_2: userdata, a2: userdata
            if u8.current == a2 and a1.onActivated then
                a1.onActivated()
            end

            if a1.onDragEnd then
                a1.onDragEnd()
            end
        end,
        v2
    )

    return React.createElement(
        View,
        {
            tag = "position-center-center anchor-center-center auto-xy",
            ref = a1.containerRef,
            onActivated = a1.onActivated,
            onAbsoluteSizeChanged = a1.onAbsoluteSizeChanged,
            Position = a1.overlayEdit.position,
            Rotation = a1.overlayEdit.rotation,
            scale = a1.overlayEdit.scale * (a1.additionalScale or 1),
            stateLayer = {affordance = Foundation.Enums.StateLayerAffordance.None},
            ZIndex = a1.overlayEdit.zIndex,
        },
        {
            UIDragDetector = React.useMemo(
                function() -- Line: 50; upvalues: a1 (val), React (upval), u4 (val), u13 (val), u19 (val)
                    if not a1.draggable then
                        return nil
                    end

                    local createElement = React.createElement
                    local v1 = {
                        BoundingBehavior = Enum.UIDragDetectorBoundingBehavior.EntireObject,
                        BoundingUI = a1.boundingUI,
                        DragStyle = Enum.UIDragDetectorDragStyle.TranslatePlane,
                        ref = u4,
                    }
                    local referenceUI = a1.referenceUI or a1.boundingUI
                    v1.ReferenceUIInstance = referenceUI
                    v1.ResponseStyle = Enum.UIDragDetectorResponseStyle.Scale
                    v1[React.Event.DragStart] = u13
                    v1[React.Event.DragEnd] = u19

                    return createElement("UIDragDetector", v1)
                end,
                {a1.boundingUI, a1.draggable, a1.referenceUI, u13, u19}
            ),
            StickerImage = React.createElement(
                Image,
                {
                    Image = a1.overlayEdit.stickerURI,
                    Size = UDim2.fromOffset(a1.overlayEdit.stickerSize, a1.overlayEdit.stickerSize),
                    ZIndex = a1.overlayEdit.zIndex or 1,
                }
            ),
        }
    )
end