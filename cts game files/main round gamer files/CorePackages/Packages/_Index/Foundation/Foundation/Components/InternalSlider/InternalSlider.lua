-- Script path: game:GetService("CorePackages").Packages._Index.Foundation.Foundation.Components.InternalSlider.InternalSlider
-- Decompile time: 10.64 ms

local Foundation = script:FindFirstAncestor("Foundation")
local Parent = Foundation.Parent
local React = require(Parent.React)
local Constants = require(Foundation.Constants)
local Flags = require(Foundation.Utility.Flags)
local InputMode = require(Foundation.Utility.Input.InputMode)

require(Foundation.Components.Types)

local View = require(Foundation.Components.View)
local useLastInputMode = require(Foundation.Utility.Input.useLastInputMode)
local withCommonProps = require(Foundation.Utility.withCommonProps)
local withDefaults = require(Foundation.Utility.withDefaults)
local CursorType = require(Foundation.Enums.CursorType)
local InputSize = require(Foundation.Enums.InputSize)
local Orientation = require(Foundation.Enums.Orientation)
local StateLayerAffordance = require(Foundation.Enums.StateLayerAffordance)
local Visibility = require(Foundation.Enums.Visibility)
local CursorComponent = require(Foundation.Providers.Cursor.CursorComponent)
local PresentationContext = require(Foundation.Providers.Style.PresentationContext)
local getKnobSize = require(Foundation.Components.Knob.getKnobSize)
local useTokens = require(Foundation.Providers.Style.useTokens)
local SizeAnchor = require(script.Parent.SizeAnchor)
local SliderThumb = require(script.Parent.SliderThumb)
local getKnobVisibility = require(script.Parent.getKnobVisibility)
local useSliderCapture = require(script.Parent.useSliderCapture)
local useSliderPointerDrag = require(script.Parent.useSliderPointerDrag)
local useSliderThumbs = require(script.Parent.useSliderThumbs)
local u112 = {isDisabled = false, isContained = false, testId = "--foundation-internal-slider"}
u112.range = NumberRange.new(0, 1)
u112.size = InputSize.Medium
u112.width = UDim.new(1, 0)
u112.orientation = Orientation.Horizontal
u112.knobVisibility = Visibility.Auto
local u124 = {
    SelectionBehaviorLeft = Enum.SelectionBehavior.Stop,
    SelectionBehaviorRight = Enum.SelectionBehavior.Stop,
    SelectionBehaviorUp = Enum.SelectionBehavior.Stop,
    SelectionBehaviorDown = Enum.SelectionBehavior.Stop,
}
local u129 = {
    SelectionBehaviorLeft = Enum.SelectionBehavior.Escape,
    SelectionBehaviorRight = Enum.SelectionBehavior.Escape,
    SelectionBehaviorUp = Enum.SelectionBehavior.Escape,
    SelectionBehaviorDown = Enum.SelectionBehavior.Escape,
}
local u137 = Vector2.new(0.5, 0.5)

local function noop() -- Line: 103
end

local function getFullBounds() -- Line: 105
    return 0, 1
end

return React.forwardRef(function(a1, a2)
    -- Line: 108
    -- upvalues: withDefaults (val), u112 (val), Orientation (val), useTokens (val), PresentationContext (val)
    -- upvalues: useLastInputMode (val), React (val), getKnobSize (val), useSliderThumbs (val), Flags (val)
    -- upvalues: useSliderCapture (val), useSliderPointerDrag (val), InputMode (val), getKnobVisibility (val)
    -- upvalues: View (val), StateLayerAffordance (val), CursorType (val), SizeAnchor (val), u137 (val), u124 (val)
    -- upvalues: noop (val), CursorComponent (val), SliderThumb (val), getFullBounds (val), withCommonProps (val)
    -- upvalues: Constants (val), u129 (val)
    local createElement_6, renderThumb, v1, v2, v3, v4, v5, v6
    local u533 = withDefaults(a1, u112)
    local v7 = u533.orientation == Orientation.Vertical
    local v8 = useTokens()
    local v9 = PresentationContext.usePresentationContext()
    local v10 = useLastInputMode()
    local u550 = React.useRef(nil)

    React.useImperativeHandle(
        a2,
        function() -- Line: 116; upvalues: u550 (val)
            return u550.current
        end,
        {}
    )

    local v11 = getKnobSize(v8, u533.size)
    local u42 = React.useRef(Vector2.new(v11.X.Offset, v11.Y.Offset))
    local u47 = React.useCallback(
        function() -- Line: 124; upvalues: u550 (val), u42 (val)
            local current = u550.current

            if current and 0 < current.AbsoluteSize.X and 0 < current.AbsoluteSize.Y then
                return u42.current / current.AbsoluteSize
            end

            return Vector2.zero
        end,
        {}
    )
    local v12, u52 = React.useBinding(Vector2.zero)
    local v13 = {u47}
    local u58 = React.useCallback(
        function() -- Line: 132; upvalues: u52 (val), u47 (val)
            u52(u47())
        end,
        v13
    )
    local v14 = {u58}
    local v15 = React.useCallback(
        function(a1) -- Line: 135; upvalues: u42 (val), u58 (val); types: a1: userdata
            u42.current = a1.AbsoluteSize
            u58()
        end,
        v14
    )
    local useCallback_4 = React.useCallback
    local v16 = {u58, u533.onAbsoluteSizeChanged}
    v13 = useCallback_4(
        function(a1) -- Line: 139; upvalues: u58 (val), u533 (val); types: a1: userdata
            u58()

            if u533.onAbsoluteSizeChanged then
                u533.onAbsoluteSizeChanged(a1)
            end
        end,
        v16
    )
    v16 = {
        thumbs = u533.thumbs,
        range = u533.range,
        step = u533.step,
        onValueChanged = u533.onValueChanged,
        knobScale = v12,
        getKnobScale = u47,
        isVertical = v7,
        isContained = u533.isContained,
    }
    local u518 = useSliderThumbs(v16)

    if not Flags.FoundationSliderSharedCapture then
        v16 = nil
    else
        local useCallback_5 = React.useCallback
        v2 = {u533.thumbs}
        v16 = useCallback_5(
            function(a1) -- Line: 158; upvalues: u533 (val); types: a1: number
                return u533.thumbs[a1].value:getValue()
            end,
            v2
        )
    end

    if not Flags.FoundationSliderSharedCapture then
        v1 = nil
    else
        local useCallback_6 = React.useCallback
        local v17 = {u518.updateThumbValue, u518.clampToNeighbors}
        v1 = useCallback_6(
            function(a1, a2) -- Line: 163; upvalues: u518 (val); types: a1: number, a2: number
                u518.updateThumbValue(a1, u518.clampToNeighbors(a1, a2))
            end,
            v17
        )
    end

    v2 = useSliderCapture({
        thumbCount = if not Flags.FoundationSliderSharedCapture then nil else #u533.thumbs,
        getValue = v16,
        onStep = v1,
        thumbs = if not Flags.FoundationSliderSharedCapture then u533.thumbs else nil,
        updateThumbValue = if not Flags.FoundationSliderSharedCapture then u518.updateThumbValue else nil,
        clampToNeighbors = if not Flags.FoundationSliderSharedCapture then u518.clampToNeighbors else nil,
        rootRef = u550,
        range = u533.range,
        step = u533.step,
        isVertical = v7,
        isDisabled = u533.isDisabled,
        lastInputMode = v10,
        onCaptureStarted = u533.onDragStarted,
        onCaptureEnded = u533.onDragEnded,
    })
    local u522 = useSliderPointerDrag({
        thumbs = u533.thumbs,
        rootRef = u550,
        isVertical = v7,
        getThumbTrackFraction = u518.getThumbTrackFraction,
        seekThumbToTrackFraction = u518.seekThumbToTrackFraction,
        setActiveIndex = v2.setActiveIndex,
        onDragStarted = u533.onDragStarted,
        onDragEnded = u533.onDragEnded,
    })
    local isSelected = false

    if v10 == InputMode.Directional then
        isSelected = v2.isSelected
    end

    local v18 = v10 ~= InputMode.Directional
    local v19 = getKnobVisibility({
        knobVisibility = u533.knobVisibility,
        controlState = v2.controlState,
        isDisabled = u533.isDisabled,
        isSelected = v2.isSelected,
        isDragging = u522.draggedIndex ~= nil,
    })
    local v20 = UDim.new(0, v11.X.Offset)
    local v21 = {}
    local createElement = React.createElement
    local v22 = {
        ZIndex = 0,
        Size = UDim2.fromScale(1, 1),
        stateLayer = {affordance = StateLayerAffordance.None},
        cursor = if not v2.isCaptured then nil else CursorType.Invisible,
        onStateChanged = v2.onStateChanged,
        isDisabled = u533.isDisabled,
        ref = v2.focusTargetRef,
        testId = ("%*--focus-target"):format(u533.testId),
    }
    local v23 = {}

    if not isSelected then
        local createElement_2 = React.createElement
        local v24 = {DragStyle = Enum.UIDragDetectorDragStyle.Scriptable}
        v24[React.Event.DragStart] = u522.onTrackDragStarted
        v24[React.Event.DragContinue] = u522.onTrackDrag
        v24[React.Event.DragEnd] = u522.onTrackDragEnded
        v24.SelectionModeDragSpeed = UDim2.new()
        v24.Enabled = not u533.isDisabled
        v3 = createElement_2("UIDragDetector", v24)
    else
        v3 = nil
    end

    v23.DragDetector = v3
    v23.SizeAnchor = if not Flags.FoundationSliderAutoSizeFix then
        nil
    else
        React.createElement(SizeAnchor)
    v21.FocusTarget = createElement(View, v22, v23)
    v21.Track = React.createElement(React.Fragment, nil, if not u533.renderTrack then u533.children else u533.renderTrack(u518.span))
    v21.SelectionCursor = if not v2.isCaptured then
        nil
    else
        React.createElement(
            View,
            {
                ZIndex = 3,
                Size = v12:map(function(a1) -- Line: 251; types: a1: userdata
                    return UDim2.fromScale(a1.X, a1.Y)
                end),
                AnchorPoint = u137,
                Position = u518.positions[v2.activeThumbIndex],
                selection = {Selectable = true},
                selectionGroup = u124,
                cursor = CursorType.Invisible,
                onStateChanged = noop,
                ref = v2.captureTargetRef,
                testId = ("%*--selection-cursor"):format(u533.testId),
            },
            {
                Cursor = React.createElement(
                    CursorComponent,
                    {
                        isVisible = true,
                        cornerRadius = UDim.new(0.5, 0),
                        offset = v8.Padding.XSmall,
                        borderWidth = v8.Stroke.Thicker,
                        colorNamespace = v9.colorNamespace,
                    }
                ),
            }
        )
    local v25 = nil
    v22 = nil

    for i, j in u533.thumbs, v25, v22 do
        v4 = ("Thumb%*"):format(i)
        createElement_6 = React.createElement
        v5 = {
            trackRef = u550,
            fraction = u518.trackFractions[i],
            isVertical = v7,
            AnchorPoint = u137,
            Position = u518.positions[i],
            Visible = v19,
            isDisabled = u533.isDisabled,
            isDragEnabled = v18,
        }
        renderThumb = u533.renderThumb
        v6 = {isVisible = v19, isDragging = u522.draggedIndex == i}
        v5.knob = renderThumb(i, v6)

        function v5.onSeek(a1) -- Line: 295; upvalues: u518 (val), i (val); types: a1: number
            u518.seekThumbToTrackFraction(i, a1)
        end

        v5.getBounds = getFullBounds

        function v5.onDragStarted() -- Line: 299; upvalues: u522 (val), i (val)
            u522.onThumbDragStarted(i)
        end

        v5.onDragEnded = u522.onThumbDragEnded
        v5.onAbsoluteSizeChanged = v15
        v5.testId = j.testId
        v21[v4] = (createElement_6(SliderThumb, v5))
    end

    local v26 = withCommonProps(
        u533,
        {
            Size = if not v7 then
                UDim2.new(u533.width, v20)
            else
                UDim2.new(v20, u533.width),
            GroupTransparency = if not u533.isDisabled then nil else Constants.DISABLED_TRANSPARENCY,
            selectionGroup = if not v2.isCaptured then u129 else u124,
            ref = u550,
        }
    )
    v26.onAbsoluteSizeChanged = v13

    return React.createElement(View, v26, v21)
end)