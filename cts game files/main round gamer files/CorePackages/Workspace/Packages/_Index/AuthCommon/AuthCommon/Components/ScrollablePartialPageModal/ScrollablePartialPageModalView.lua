-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.AuthCommon.AuthCommon.Components.ScrollablePartialPageModal.ScrollablePartialPageModalView
-- Decompile time: 2.44 ms

local Parent = script:FindFirstAncestor("AuthCommon").Parent
local React = require(Parent.React)
local UIBlox = require(Parent.UIBlox)
local SCROLL_GAP = (require(script.Parent.getMaxMiddleHeight)).SCROLL_GAP
local PartialPageModal = UIBlox.App.Dialog.Modal.PartialPageModal

return function(a1) -- Line: 44; upvalues: React (val), PartialPageModal (val), SCROLL_GAP (val); types: a1: table
    local v1 = {
        BackgroundTransparency = 1,
        Size = UDim2.fromScale(1, 1),
        [React.Tag] = "data-testid=ScrollablePartialPageModalView",
    }
    v1[React.Change.AbsoluteSize] = a1.onHostSizeChanged
    local createElement = React.createElement
    local v2 = {}
    local createElement_2 = React.createElement
    local modalProps = a1.modalProps
    local v3 = {}
    local createElement_3 = React.createElement
    local v4 = {
        LayoutOrder = 1,
        BackgroundTransparency = 1,
        BorderSizePixel = 0,
        Selectable = false,
        Size = UDim2.new(1, 0, 0, a1.visibleHeight or 0),
        AutomaticSize = if a1.visibleHeight ~= nil then
            Enum.AutomaticSize.None
        else
            Enum.AutomaticSize.Y,
        CanvasSize = UDim2.new(0, 0, 0, a1.contentHeight or 0),
        ScrollingDirection = Enum.ScrollingDirection.Y,
        ScrollBarThickness = a1.scrollBarThickness,
        ScrollBarImageColor3 = a1.scrollBarColor,
        ScrollBarImageTransparency = a1.scrollBarTransparency,
        ref = a1.scrollingFrameRef,
    }
    local v5 = {}
    local createElement_4 = React.createElement
    local v6 = {
        Size = UDim2.new(1, 0, 0, 0),
        AutomaticSize = Enum.AutomaticSize.Y,
        BackgroundTransparency = 1,
        ref = a1.contentRef,
    }
    v6[React.Change.AbsoluteSize] = a1.onContentSizeChanged
    v5.Content = createElement_4("Frame", v6, a1.children)
    v3.ScrollingMiddle = createElement_3("ScrollingFrame", v4, v5)
    v3.ScrollGap = if not a1.isCapped then
        nil
    else
        React.createElement(
            "Frame",
            {
                LayoutOrder = 2,
                BackgroundTransparency = 1,
                Size = UDim2.new(1, 0, 0, SCROLL_GAP),
            }
        )
    v2.Modal = createElement_2(PartialPageModal, modalProps, v3)

    return createElement("Frame", v1, v2)
end