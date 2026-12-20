-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.MomentsCommon.MomentsCommon.Components.TextOverlay
-- Decompile time: 12.92 ms

local MomentsCommon = script:FindFirstAncestor("MomentsCommon")
local Parent = MomentsCommon.Parent
local TextService = game:GetService("TextService")
local FFlagMomentsTextOverlayFixedContrast = require(MomentsCommon.Flags.FFlagMomentsTextOverlayFixedContrast)
local FFlagMomentsTextOverlayChipGrowAboveKeyboard = require(MomentsCommon.Flags.FFlagMomentsTextOverlayChipGrowAboveKeyboard)
local FFlagMomentsTextOverlayEdgeClipFix = require(MomentsCommon.Flags.FFlagMomentsTextOverlayEdgeClipFix)
local FFlagMomentsTextOverlayV2Redesign = require(MomentsCommon.Flags.FFlagMomentsTextOverlayV2Redesign)
local GetFFlagMomentsStickerButton = require(MomentsCommon.Flags.GetFFlagMomentsStickerButton)
local Foundation = require(Parent.Foundation)
local React = require(Parent.React)
local Responsive = require(Parent.Responsive)
local View = Foundation.View
local useCallback = React.useCallback
local useState = React.useState

require(Parent.MomentsTypes)

local TextOverlaySelectionControls = require(MomentsCommon.Components.TextOverlaySelectionControls)
local insertNewlineAtCursor = require(MomentsCommon.Utils.insertNewlineAtCursor)
local u54 = {[Enum.Font.LuckiestGuy] = 0.12}
local u57 = {[Enum.Font.Bangers] = 0.08}
local FFFFFF = Color3.fromHex("FFFFFF")

local function composeScale(a1, a2) -- Line: 96; types: a1: number
    if a2 == nil then
        return a1
    end

    if typeof(a2) == "number" then
        return a1 * a2
    end

    return a2:map(function(a1_2) -- Line: 106; upvalues: a1 (val); types: a1_2: number
        return a1 * a1_2
    end)
end

return function(a1)
    -- Line: 111
    -- upvalues: GetFFlagMomentsStickerButton (val), FFlagMomentsTextOverlayFixedContrast (val), Foundation (val)
    -- upvalues: FFlagMomentsTextOverlayV2Redesign (val), useState (val), Responsive (val), React (val)
    -- upvalues: useCallback (val), u54 (val), u57 (val), FFlagMomentsTextOverlayEdgeClipFix (val), TextService (val)
    -- upvalues: FFlagMomentsTextOverlayChipGrowAboveKeyboard (val), insertNewlineAtCursor (val), View (val)
    -- upvalues: FFFFFF (val), TextOverlaySelectionControls (val)
    -- types: a1: table
    local textOverlayEdit = GetFFlagMomentsStickerButton() and a1.overlayEdit
        or a1.textOverlayEdit
    local Contrast = nil

    if FFlagMomentsTextOverlayFixedContrast then
        Contrast = Foundation.Hooks.useTokens().DarkMode.System.Contrast
    end

    local v1 = nil
    local u28 = nil
    local v2 = nil
    local v3 = nil

    if FFlagMomentsTextOverlayV2Redesign then
        local v4, v5 = useState(false)
        v1 = v4
        u28 = v5
        v2 = Responsive.usePreferredInput()
        v3 = React.useBinding(0)
    end

    local u41 = React.useRef(nil)
    local u45 = React.useRef(nil)
    local v6 = {a1.containerRef, a1.onDragBegin, a1.selected}
    local u57_2 = useCallback(
        function(a1_2, a2)
            -- Line: 148
            -- upvalues: a1 (val), u45 (val), u28 (ref)
            -- types: a1_2: userdata, a2: userdata
            if a1.containerRef and a1.containerRef.current then
                u45.current = a2
            end

            if u28 and a1.selected == true then
                u28(true)
            end

            if a1.onDragBegin then
                a1.onDragBegin()
            end
        end,
        v6
    )
    local v7 = {a1.onDragContinue}
    local u62 = useCallback(
        function(a1_2, a2) -- Line: 161; upvalues: a1 (val); types: a1_2: userdata, a2: userdata
            if a1.onDragContinue then
                a1.onDragContinue(a2)
            end
        end,
        v7
    )
    local v8 = {a1.onActivated, a1.onDragEnd, a1.selected}
    local u69 = useCallback(
        function(a1_2, a2)
            -- Line: 167
            -- upvalues: u45 (val), a1 (val), u28 (ref)
            -- types: a1_2: userdata, a2: userdata
            if u45.current == a2 and a1.onActivated then
                a1.onActivated()
            end

            if a1.onDragEnd then
                a1.onDragEnd()
            end

            if u28 and a1.selected == true then
                u28(false)
            end
        end,
        v8
    )
    local useMemo = React.useMemo
    local v9 = {a1.boundingUI, a1.draggable, a1.referenceUI, u57_2, u62, u69}
    v7 = useMemo(
        function() -- Line: 182; upvalues: a1 (val), React (upval), u41 (val), u57_2 (val), u62 (val), u69 (val)
            if not a1.draggable then
                return nil
            end

            local createElement = React.createElement
            local v1 = {
                BoundingBehavior = Enum.UIDragDetectorBoundingBehavior.EntireObject,
                BoundingUI = a1.boundingUI,
                DragStyle = Enum.UIDragDetectorDragStyle.TranslatePlane,
                ref = u41,
            }
            local referenceUI = a1.referenceUI or a1.boundingUI
            v1.ReferenceUIInstance = referenceUI
            v1.ResponseStyle = Enum.UIDragDetectorResponseStyle.Scale
            v1[React.Event.DragStart] = u57_2
            v1[React.Event.DragContinue] = u62
            v1[React.Event.DragEnd] = u69

            return createElement("UIDragDetector", v1)
        end,
        v9
    )
    local size = a1.size
    v9 = if not FFlagMomentsTextOverlayV2Redesign or a1.editable ~= true then
        nil
    else
        React.createElement(
            "UISizeConstraint",
            {MaxSize = Vector2.new(300, (1 / 0))}
        )
    local v10 = if not FFlagMomentsTextOverlayV2Redesign then
        nil
    else
        u54[textOverlayEdit.textOverlayStyle.font]
    local v11 = if not v10 then
        0
    else
        math.ceil(textOverlayEdit.textOverlayStyle.fontSize * v10)
    local fitToContent = if a1.fitToContent == nil then a1.size == nil else a1.fitToContent
    local v12 = 0
    local v13 = 0

    if FFlagMomentsTextOverlayV2Redesign and fitToContent then
        v12 = math.ceil(textOverlayEdit.textOverlayStyle.fontSize * (u57[textOverlayEdit.textOverlayStyle.font] or 0.03))

        if FFlagMomentsTextOverlayEdgeClipFix then
            v13 = math.ceil((TextService:GetTextSize(" ", textOverlayEdit.textOverlayStyle.fontSize, textOverlayEdit.textOverlayStyle.font, (Vector2.new(1000000, 1000000)))).X)
        end

        local TextSize_2 = TextService:GetTextSize(textOverlayEdit.text, textOverlayEdit.textOverlayStyle.fontSize, textOverlayEdit.textOverlayStyle.font, (Vector2.new(276 - v12 - v13 * 2, 1000000)))
        size = UDim2.fromOffset(math.ceil(TextSize_2.X) + v12 + v13 * 2, math.ceil(TextSize_2.Y) + v11)
        v9 = nil
    end

    local v14 = v12 + v13
    local v15 = if v10 then
        React.createElement(
            "UIPadding",
            {
                PaddingLeft = if not (v13 > 0) then nil else UDim.new(0, v13),
                PaddingTop = if not v10 then nil else UDim.new(0, v11),
                PaddingRight = if not (v14 > 0) then nil else UDim.new(0, v14),
            }
        )
    else
        if not (v14 > 0) then
            nil
        else
            React.createElement(
                "UIPadding",
                {
                    PaddingLeft = if not (v13 > 0) then nil else UDim.new(0, v13),
                    PaddingTop = if not v10 then nil else UDim.new(0, v11),
                    PaddingRight = if not (v14 > 0) then nil else UDim.new(0, v14),
                }
            )
    local v16 = FFlagMomentsTextOverlayV2Redesign

    if v16 then
        v16 = FFlagMomentsTextOverlayChipGrowAboveKeyboard

        if v16 then
            v16 = false

            if a1.editable == true then
                v16 = v2 == Responsive.Input.Touch
            end
        end
    end

    local v17 = useCallback(
        function(a1) -- Line: 285; upvalues: insertNewlineAtCursor (upval); types: a1: userdata
            local Text = a1.Text
            task.defer(function() -- Line: 287; upvalues: a1 (val), Text (val), insertNewlineAtCursor (upval)
                if a1.Parent ~= nil and a1.Text == Text then
                    local v1, v2 = insertNewlineAtCursor(a1.Text, a1.CursorPosition)
                    a1.Text = v1
                    a1.CursorPosition = v2
                end
            end)
        end,
        {}
    )
    local createElement_3 = React.createElement
    local v18 = {
        AutomaticSize = Enum.AutomaticSize.XY,
        BackgroundTransparency = 1,
        ClearTextOnFocus = false,
        ClipsDescendants = true,
        Font = textOverlayEdit.textOverlayStyle.font,
        Interactable = a1.editable == true,
        MultiLine = FFlagMomentsTextOverlayV2Redesign and a1.editable == true,
        ManualFocusRelease = if not v16 then nil else true,
        ShouldEmitReturnEvents = if not v16 then nil else true,
    }
    local v19 = if not v16 then nil else v17
    v18[React.Event.ReturnPressedFromOnScreenKeyboard] = v19
    v18.Text = textOverlayEdit.text
    v18.TextColor3 = textOverlayEdit.textOverlayStyle.fontColor
    v18.TextSize = textOverlayEdit.textOverlayStyle.fontSize
    v18.TextXAlignment = textOverlayEdit.textOverlayStyle.textXAlignment
    v18.TextYAlignment = Enum.TextYAlignment.Center
    v18.TextWrapped = true
    v18.Selectable = a1.editable == true
    v18.Size = size
    v18.Visible = if a1.textVisible ~= false then nil else false
    v18.ZIndex = textOverlayEdit.zIndex
    v18.ref = a1.textBoxRef
    v18[React.Change.Text] = a1.onTextChanged
    local v20 = {WrapWidth = v9, FontQuirkPadding = v15}
    local v21 = createElement_3("TextBox", v18, v20)
    local v22 = {
        ref = a1.containerRef,
        onActivated = a1.onActivated,
        onAbsoluteSizeChanged = a1.onAbsoluteSizeChanged,
        Position = textOverlayEdit.position,
        Rotation = textOverlayEdit.rotation,
    }
    local scale = textOverlayEdit.scale
    local additionalScale = a1.additionalScale
    v22.scale = if additionalScale ~= nil then
        if typeof(additionalScale) ~= "number" then
            additionalScale:map(function(a1) -- Line: 106; upvalues: scale (val); types: a1: number
                return scale * a1
            end)
        else
            scale * additionalScale
    else
        scale
    v22.stateLayer = {affordance = Foundation.Enums.StateLayerAffordance.None}
    v22.ZIndex = textOverlayEdit.zIndex
    v18 = Vector2.new(300, (1 / 0))

    if FFlagMomentsTextOverlayV2Redesign and a1.selected == true then
        v20 = false

        if v2 == Responsive.Input.Pointer then
            v20 = not v1
        end

        v19 = {
            tag = "auto-xy padding-medium radius-medium bg-contrast",
            GroupTransparency = v3,
            scale = v22.scale,
            sizeConstraint = {MaxSize = v18},
            stateLayer = {affordance = Foundation.Enums.StateLayerAffordance.None},
        }

        if FFlagMomentsTextOverlayFixedContrast then
            v19.backgroundStyle = Contrast
            v19.tag = "auto-xy padding-medium radius-medium"
        end

        local v23 = React.createElement(
            View,
            v19,
            {TextInput = v21}
        )
        local v24 = React.createElement(
            View,
            {
                tag = "auto-xy radius-medium",
                ZIndex = 1,
                padding = {
                    bottom = UDim.new(0, 4),
                    left = UDim.new(0, 4),
                    right = UDim.new(0, 4),
                    top = UDim.new(0, 4),
                },
                stateLayer = {affordance = Foundation.Enums.StateLayerAffordance.None},
                stroke = {Thickness = 1.5, Color = FFFFFF, Transparency = if not v20 then 1 else 0.45},
            },
            {Chip = v23}
        )
        v22.scale = nil
        v22.tag = "position-center-center anchor-center-center auto-xy"

        return (React.createElement(
            View,
            v22,
            {
                UIDragDetector = v7,
                Selection = v24,
                SelectionControls = React.createElement(
                    TextOverlaySelectionControls,
                    {
                        borderGap = 4,
                        containerRef = a1.containerRef,
                        onRotationChanged = a1.onRotationChanged,
                        onScaleChanged = a1.onScaleChanged,
                        rotation = textOverlayEdit.rotation,
                        scale = textOverlayEdit.scale,
                        visible = v20,
                    }
                ),
            }
        ))
    end

    if not FFlagMomentsTextOverlayV2Redesign then
        v22.tag = "position-center-center anchor-center-center auto-xy padding-medium radius-medium bg-contrast"
        v22.sizeConstraint = {MaxSize = v18}

        if FFlagMomentsTextOverlayFixedContrast then
            v22.backgroundStyle = Contrast
            v22.tag = "position-center-center anchor-center-center auto-xy padding-medium radius-medium"
        end

        return (React.createElement(
            View,
            v22,
            {UIDragDetector = v7, TextInput = v21}
        ))
    end

    v20 = {
        tag = "auto-xy padding-medium radius-medium bg-contrast",
        GroupTransparency = v3,
        scale = v22.scale,
        sizeConstraint = {MaxSize = v18},
        stateLayer = {affordance = Foundation.Enums.StateLayerAffordance.None},
    }

    if FFlagMomentsTextOverlayFixedContrast then
        v20.backgroundStyle = Contrast
        v20.tag = "auto-xy padding-medium radius-medium"
    end

    v19 = React.createElement(
        View,
        v20,
        {TextInput = v21}
    )
    v22.scale = nil
    v22.tag = "position-center-center anchor-center-center auto-xy"

    return (React.createElement(
        View,
        v22,
        {UIDragDetector = v7, Chip = v19}
    ))
end