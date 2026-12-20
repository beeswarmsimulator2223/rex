-- Script path: game:GetService("CorePackages").Packages._Index.MomentsCommon.MomentsCommon.Components.TextOverlay
-- Decompile time: 2.80 ms

local MomentsCommon = script:FindFirstAncestor("MomentsCommon")
local Parent = MomentsCommon.Parent
local Foundation = require(Parent.Foundation)
local React = require(Parent.React)
local View = Foundation.View
local useCallback = React.useCallback

require(MomentsCommon.Types)

return function(a1)
    -- Line: 28
    -- upvalues: React (val), useCallback (val), View (val), Foundation (val)
    -- types: a1: table
    local u4 = React.useRef(nil)
    local u8 = React.useRef(nil)
    local v1 = {a1.containerRef}
    local u13 = useCallback(
        function(a1_2, a2) -- Line: 32; upvalues: a1 (val), u8 (val); types: a1_2: userdata, a2: userdata
            if a1.containerRef and a1.containerRef.current then
                u8.current = a2
            end
        end,
        v1
    )
    local v2 = {a1.onActivated, a1.onDragEnd}
    local u19 = useCallback(
        function(a1_2, a2) -- Line: 38; upvalues: u8 (val), a1 (val); types: a1_2: userdata, a2: userdata
            if u8.current == a2 and a1.onActivated then
                a1.onActivated()
            end

            if a1.onDragEnd then
                a1.onDragEnd()
            end
        end,
        v2
    )
    local useMemo = React.useMemo
    local v3 = {a1.boundingUI, a1.draggable, u13, u19}
    v1 = useMemo(
        function() -- Line: 48; upvalues: a1 (val), React (upval), u4 (val), u13 (val), u19 (val)
            if not a1.draggable then
                return nil
            end

            return React.createElement(
                "UIDragDetector",
                {
                    BoundingBehavior = Enum.UIDragDetectorBoundingBehavior.EntireObject,
                    BoundingUI = a1.boundingUI,
                    DragStyle = Enum.UIDragDetectorDragStyle.TranslatePlane,
                    ref = u4,
                    ReferenceUIInstance = a1.boundingUI,
                    ResponseStyle = Enum.UIDragDetectorResponseStyle.Scale,
                    [React.Event.DragStart] = u13,
                    [React.Event.DragEnd] = u19,
                }
            )
        end,
        v3
    )
    local createElement = React.createElement
    local v4 = {
        tag = "auto-xy anchor-center-center bg-contrast padding-medium position-center-center radius-medium",
        ref = a1.containerRef,
        onActivated = a1.onActivated,
        Position = a1.textOverlayEdit.position,
        Rotation = a1.textOverlayEdit.rotation,
        scale = a1.textOverlayEdit.scale * (a1.additionalScale or 1),
        sizeConstraint = {MaxSize = Vector2.new(300, (1 / 0))},
        stateLayer = {affordance = Foundation.Enums.StateLayerAffordance.None},
        ZIndex = a1.textOverlayEdit.zIndex,
    }
    local v5 = {UIDragDetector = v1}
    local createElement_2 = React.createElement
    local v6 = {
        AutomaticSize = Enum.AutomaticSize.XY,
        BackgroundTransparency = 1,
        ClearTextOnFocus = false,
        ClipsDescendants = true,
        Font = a1.textOverlayEdit.textOverlayStyle.font,
        Interactable = a1.editable == true,
        Text = a1.textOverlayEdit.text,
        TextColor3 = a1.textOverlayEdit.textOverlayStyle.fontColor,
        TextSize = a1.textOverlayEdit.textOverlayStyle.fontSize,
        TextXAlignment = a1.textOverlayEdit.textOverlayStyle.textXAlignment,
        TextYAlignment = Enum.TextYAlignment.Center,
        TextWrapped = true,
        Size = a1.size,
        ZIndex = a1.textOverlayEdit.zIndex,
        ref = a1.textBoxRef,
    }
    v6[React.Change.Text] = a1.onTextChanged
    v5.TextInput = createElement_2("TextBox", v6)

    return createElement(View, v4, v5)
end