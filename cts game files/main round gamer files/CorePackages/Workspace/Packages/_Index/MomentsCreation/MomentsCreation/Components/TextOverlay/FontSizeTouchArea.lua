-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.MomentsCreation.MomentsCreation.Components.TextOverlay.FontSizeTouchArea
-- Decompile time: 0.84 ms

local Parent = script:FindFirstAncestor("MomentsCreation").Parent
local Foundation = require(Parent.Foundation)
local React = require(Parent.React)
local View = Foundation.View

return function(a1) -- Line: 26; upvalues: React (val), View (val); types: a1: table
    local createElement = React.createElement
    local v1 = {
        tag = "size-full",
        testId = "font-size-slider-touch-area",
        ref = a1.touchAreaRef,
        ZIndex = a1.ZIndex,
    }
    local v2 = {}
    local createElement_2 = React.createElement
    local v3 = {
        DragStyle = Enum.UIDragDetectorDragStyle.Scriptable,
        SelectionModeDragSpeed = UDim2.new(),
    }
    v3[React.Event.DragStart] = a1.onDragStarted
    v3[React.Event.DragContinue] = a1.onDrag
    v2.DragDetector = createElement_2("UIDragDetector", v3)

    return createElement(View, v1, v2)
end