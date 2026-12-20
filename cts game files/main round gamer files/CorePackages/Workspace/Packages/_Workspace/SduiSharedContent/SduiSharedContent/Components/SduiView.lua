-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.SduiSharedContent.SduiSharedContent.Components.SduiView
-- Decompile time: 2.23 ms

local Parent = script:FindFirstAncestor("SduiSharedContent").Parent
local React = require(Parent.React)
local Foundation = require(Parent.Foundation)

require(Parent.SduiCompat)

local SharedFlags = require(Parent.SharedFlags)
local FFlagSduiViewContainerRefEnabled = SharedFlags.FFlagSduiViewContainerRefEnabled
local FFlagSduiViewStateLayerAffordance = SharedFlags.FFlagSduiViewStateLayerAffordance

return React.memo(function(a1)
    -- Line: 52
    -- upvalues: React (val), Foundation (val), FFlagSduiViewContainerRefEnabled (val)
    -- upvalues: FFlagSduiViewStateLayerAffordance (val)
    -- types: a1: table
    local createElement = React.createElement
    local View = Foundation.View
    local v1 = {
        ref = if not FFlagSduiViewContainerRefEnabled then nil else a1.containerRef,
        AnchorPoint = a1.anchorPoint,
        AutomaticSize = a1.automaticSize,
        ClipsDescendants = a1.clipsDescendants,
        GroupTransparency = a1.groupTransparency,
        LayoutOrder = a1.layoutOrder,
        Position = a1.position,
        Rotation = a1.rotation,
        Size = a1.size,
        SizeConstraint = a1.sizeConstraint,
        Visible = a1.visible,
        ZIndex = a1.zIndex,
        aspectRatio = a1.aspectRatio,
        backgroundStyle = a1.backgroundStyle,
        cornerRadius = a1.cornerRadius,
        cursor = a1.cursorType,
        isDisabled = a1.isDisabled,
        onActivated = a1.onActivated,
        onSecondaryActivated = a1.onSecondaryActivated,
        padding = a1.padding,
        scale = a1.scale,
    }
    v1.selection = if a1.selectable == nil then nil else {Selectable = a1.selectable}
    v1.selectionGroup = a1.selectionGroup
    v1.stateLayer = if not FFlagSduiViewStateLayerAffordance or a1.stateLayerAffordance == nil then
        nil
    else
        {affordance = a1.stateLayerAffordance}
    v1.tag = a1.tag
    v1.testId = a1.testId

    return createElement(View, v1, a1.children)
end)