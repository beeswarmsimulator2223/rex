-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.AuthCommon.AuthCommon.Components.ScrollingPicker
-- Decompile time: 22.17 ms

local AuthCommon = script:FindFirstAncestor("AuthCommon")
local Parent = AuthCommon.Parent
local Roact = require(Parent.Roact)

require(Parent.React)

local Cryo = require(Parent.Cryo)
local withStyle = require(Parent.UIBlox).Style.withStyle
local ScrollingPickerDirection = require(AuthCommon.Enums.ScrollingPickerDirection)
local Otter = require(Parent.Otter)
local FitChildren = require(AuthCommon.Components.FitChildren)
local FFlagScrollingPickerWheelFixes = require(AuthCommon.Flags.FFlagScrollingPickerWheelFixes)
local u35 = {[ScrollingPickerDirection.Horizontal] = "X", [ScrollingPickerDirection.Vertical] = "Y"}
local u40 = {[ScrollingPickerDirection.Horizontal] = "Y", [ScrollingPickerDirection.Vertical] = "X"}
local u50 = game:DefineFastInt("ScrollingPickerSlowScrollStepWaitMs", 100)
local u56 = game:DefineFastInt("ScrollingPickerMaximumPickerChangePerInput", 1)
local u62 = game:DefineFastInt("ScrollingPickerSmallInputDecayFactor", 3)
local u68 = Roact.PureComponent:extend("ScrollingPicker")
u68.MOUSE_WHEEL_STEP_THRESHOLD = 0.1
u68.defaultProps = {
    layoutOrder = 0,
    parentSpecifiedTarget = 1,
    entrySizeOnScrollingAxis = 10,
    clipsDescendants = true,
    shouldExpandTapTarget = false,
    tapTargetExpansionSize = 0,
    minTargetIndex = 1,
    entries = {},
    scrollDirection = ScrollingPickerDirection.Vertical,
}
local v1 = {[Enum.UserInputType.MouseButton1] = true, [Enum.UserInputType.Touch] = true}
local v2 = {
    __index = function(a1, a2) -- Line: 106
        return false
    end,
}
local u81 = setmetatable(v1, v2)

function u68.init(a1)
    -- Line: 111
    -- upvalues: u35 (val), u40 (val), Roact (val), Otter (val), u81 (val), u56 (val), u68 (val), u62 (val)
    -- upvalues: FFlagScrollingPickerWheelFixes (val), u50 (val)
    local props = a1.props
    local parentSpecifiedTarget = props.parentSpecifiedTarget
    local scrollDirection = props.scrollDirection
    local shouldExpandTapTarget = props.shouldExpandTapTarget
    a1.state = {
        scrollDirection = scrollDirection,
        scrollingAxis = u35[scrollDirection],
        subAxis = u40[scrollDirection],
    }
    a1.isMounted = false
    a1.currentIndex = 1
    a1.targetEntryRef = Roact.createRef()
    a1.targetIndex = parentSpecifiedTarget
    a1.isEntrySelected = false
    a1.isTargetIndexSetByUserInput = false
    a1.timeInputBegan = tick()
    a1.recognizedInputBegan = false
    a1.inputChanged = false
    a1.inputPositionAtInputBegan = 0
    a1.inputPreviousPositionScrollingAxis = 0
    a1.scrollRef = Roact.createRef()
    a1.shouldExpandTapTarget = shouldExpandTapTarget
    a1.tapTargetExpansionSize = props.tapTargetExpansionSize
    a1.scrollDeltaAccumulator = 0

    function a1.getCenterIndexByPosition(a1_2) -- Line: 161; upvalues: a1 (val); types: a1_2: number
        local entrySizeOnScrollingAxis = a1.props.entrySizeOnScrollingAxis
        return math.floor(-a1_2 / entrySizeOnScrollingAxis) + 1
    end

    function a1.getCenterIndexByScrollPosition(a1_2) -- Line: 168; upvalues: a1 (val); types: a1_2: number
        return a1.getCenterIndexByPosition(a1_2 - a1.props.entrySizeOnScrollingAxis / 2)
    end

    function a1.updateParent() -- Line: 180; upvalues: a1 (val)
        local props = a1.props
        local onCurrentIndexChanged = props.onCurrentIndexChanged
        local onSelectedIndexChanged = props.onSelectedIndexChanged

        if onCurrentIndexChanged then
            onCurrentIndexChanged(a1.currentIndex)
        end

        if onSelectedIndexChanged and a1.currentIndex == a1.targetIndex then
            onSelectedIndexChanged(a1.currentIndex, a1.isTargetIndexSetByUserInput)
        end
    end

    function a1.onScrollPositionChanged() -- Line: 194; upvalues: a1 (val)
        if a1.scrollRef.current then
            local v1 = a1.getCenterIndexByScrollPosition(a1.scrollRef.current.Position[a1.state.scrollingAxis].Offset)

            if v1 ~= a1.currentIndex then
                a1.currentIndex = v1
                a1.updateParent()
            end
        end
    end

    function a1.updateTargetIndex(a1_2) -- Line: 209; upvalues: a1 (val), Otter (upval); types: a1_2: table
        local props = a1.props
        local newTargetIndex = a1_2.newTargetIndex
        local isSetByUserInput = a1_2.isSetByUserInput
        local otterAnimationType = a1_2.otterAnimationType

        if otterAnimationType == nil then
            otterAnimationType = "spring"
        end

        local entries = props.entries
        local entrySizeOnScrollingAxis = props.entrySizeOnScrollingAxis
        a1.targetIndex = if not (#entries < 1) then
            math.clamp(newTargetIndex, math.max(1, props.minTargetIndex or 1), #entries)
        else
            0
        a1.isTargetIndexSetByUserInput = isSetByUserInput

        a1.motor:setGoal(
            (Otter[otterAnimationType](
                -(entrySizeOnScrollingAxis * (a1.targetIndex - 1)),
                {frequency = 2}
            ))
        )

        if a1.currentIndex == a1.targetIndex then
            a1.updateParent()
        end
    end

    function a1.updateIndexByInputPosition(a1_2) -- Line: 245; upvalues: a1 (val)
        local props = a1.props

        if a1.scrollRef.current then
            local scrollingAxis = a1.state.scrollingAxis
            local AbsolutePosition = a1.scrollRef.current.AbsolutePosition
            local AbsoluteSize = a1.scrollRef.current.AbsoluteSize
            local entrySizeOnScrollingAxis = props.entrySizeOnScrollingAxis

            a1.updateTargetIndex({
                isSetByUserInput = true,
                newTargetIndex = a1.getCenterIndexByPosition(if not (AbsolutePosition.X < a1_2.X) or not (a1_2.X < AbsolutePosition.X + AbsoluteSize.X) then -(a1.targetIndex - 1) * entrySizeOnScrollingAxis else if not (AbsolutePosition.Y < a1_2.Y) then -(a1.targetIndex - 1) * entrySizeOnScrollingAxis else if not (a1_2.Y < AbsolutePosition.Y + AbsoluteSize.Y) then -(a1.targetIndex - 1) * entrySizeOnScrollingAxis else AbsolutePosition[scrollingAxis] - a1_2[scrollingAxis]),
            })
        end
    end

    function a1.updateIndexByScrollPositionAndOffset(a1_2) -- Line: 277; upvalues: a1 (val)
        if a1.scrollRef.current then
            a1.updateTargetIndex({
                isSetByUserInput = true,
                newTargetIndex = a1.getCenterIndexByScrollPosition(a1.scrollRef.current.Position[a1.state.scrollingAxis].Offset + (a1_2 or 0)),
            })
        end
    end

    function a1.onInputBegan(a1_2, a2) -- Line: 296; upvalues: a1 (val), u81 (upval); types: a2: userdata
        local entries = a1.props.entries
        local scrollingAxis = a1.state.scrollingAxis

        if a1.isMounted
            and u81[a2.UserInputType]
            and #entries > 0
            and a2.UserInputState == Enum.UserInputState.Begin then
            a1.recognizedInputBegan = true
            a1.timeInputBegan = tick()
            a1.inputPositionAtInputBegan = a2.Position[scrollingAxis]
            a1.inputPreviousPositionScrollingAxis = a2.Position[scrollingAxis]

            a1.motor:stop()
        end
    end

    function u68.restrictInputChangeDelta(a1, a2)
        -- Line: 323
        -- upvalues: u56 (upval), u68 (upval), u62 (upval), FFlagScrollingPickerWheelFixes (upval)
        -- types: a1: table, a2: number
        local v1 = if not (a2 > 0) then -1 else 1
        local v2 = math.min(math.abs(a2), u56 * u68.MOUSE_WHEEL_STEP_THRESHOLD)

        if not (v2 < u68.MOUSE_WHEEL_STEP_THRESHOLD) then
            return v2 * v1
        end

        local v3 = (math.pow(v2 / u68.MOUSE_WHEEL_STEP_THRESHOLD, u62))
            * u68.MOUSE_WHEEL_STEP_THRESHOLD

        if FFlagScrollingPickerWheelFixes then
            return v3 * v1
        end

        return v3
    end

    function a1.onInputChanged(a1_2, a2)
        -- Line: 347
        -- upvalues: a1 (val), u68 (upval), FFlagScrollingPickerWheelFixes (upval), u50 (upval), Otter (upval)
        -- types: a2: userdata
        local v1, v2
        local props = a1.props
        local entries = props.entries
        local entrySizeOnScrollingAxis = props.entrySizeOnScrollingAxis
        local scrollingAxis = a1.state.scrollingAxis

        if a2.UserInputType ~= Enum.UserInputType.MouseWheel then
            if a1.recognizedInputBegan then
                local v3 = a2.Position[scrollingAxis] - a1.inputPreviousPositionScrollingAxis

                if a1.scrollRef.current then
                    v1 = a1.scrollRef.current.Position[scrollingAxis].Offset + v3
                    v1 = math.max(math.min(-(entrySizeOnScrollingAxis * (math.max(1, props.minTargetIndex or 1) - 1)), v1), -(entrySizeOnScrollingAxis * (#entries - 1)))

                    a1.motor:setGoal((Otter.instant(v1)))
                end

                a1.inputChanged = true
                a1.inputPreviousPositionScrollingAxis = a2.Position[scrollingAxis]
            end

            return
        end

        local Z = a2.Position.Z
        local v4 = u68:restrictInputChangeDelta(Z)

        if Z < 0 ~= (a1.scrollDeltaAccumulator < 0) then
            a1.scrollDeltaAccumulator = 0
        end

        a1.scrollDeltaAccumulator = a1.scrollDeltaAccumulator + v4
        v1 = (math.abs(a1.scrollDeltaAccumulator)) <= 4 * u68.MOUSE_WHEEL_STEP_THRESHOLD

        while true do
            v2 = math.abs(a1.scrollDeltaAccumulator)

            if not (u68.MOUSE_WHEEL_STEP_THRESHOLD <= v2) then
                break
            end

            a1.updateTargetIndex({
                isSetByUserInput = true,
                otterAnimationType = "spring",
                newTargetIndex = a1.targetIndex - (if not (0 < a1.scrollDeltaAccumulator) then -1 else 1),
            })

            a1.scrollDeltaAccumulator = a1.scrollDeltaAccumulator
                - u68.MOUSE_WHEEL_STEP_THRESHOLD * v2

            if v1 then
                if not FFlagScrollingPickerWheelFixes then
                    task.wait(u50)
                else
                    task.wait(u50 / 1000)

                    if not a1.isMounted then
                        return
                    end
                end
            end
        end
    end

    function a1.onInputEnded(a1_2, a2) -- Line: 413; upvalues: a1 (val); types: a2: userdata
        local scrollingAxis = a1.state.scrollingAxis

        if a1.recognizedInputBegan then
            local v1 = a2.Position[scrollingAxis] - a1.inputPositionAtInputBegan

            if not a1.inputChanged then
                a1.updateIndexByInputPosition(a2.Position)
            else
                local v2 = math.abs(v1)

                if not (v2 > 1.5) then
                    a1.updateIndexByInputPosition(a2.Position)
                else
                    v2 = tick() - a1.timeInputBegan

                    if not (v2 < 0.3) then
                        a1.updateIndexByScrollPositionAndOffset(0)
                    else
                        a1.updateIndexByScrollPositionAndOffset(a2.Delta[scrollingAxis] / v2)
                    end
                end
            end
        end

        a1.recognizedInputBegan = false
        a1.inputChanged = false
    end

    function a1.onSelectionGained(a1_2) -- Line: 440; upvalues: a1 (val); types: a1_2: number
        a1.isEntrySelected = true
        a1.updateTargetIndex({isSetByUserInput = true, otterAnimationType = "instant", newTargetIndex = a1_2})
    end

    function a1.onSelectionLost() -- Line: 449; upvalues: a1 (val)
        a1.isEntrySelected = false
    end
end

function u68.didMount(a1) -- Line: 454; upvalues: Otter (val), ScrollingPickerDirection (val)
    a1.updateParent()

    a1.motor = Otter.createSingleMotor(0)
    a1.motor:onStep(function(a1_2) -- Line: 458; upvalues: a1 (val), ScrollingPickerDirection (upval)
        if a1.scrollRef.current then
            local scrollingAxis = a1.state.scrollingAxis
            local subAxis = a1.state.subAxis
            local scrollDirection = a1.state.scrollDirection
            local Position = a1.scrollRef.current.Position
            local v1 = if scrollDirection ~= ScrollingPickerDirection.Horizontal then
                UDim2.new(Position[subAxis], UDim.new(Position[scrollingAxis].Scale, a1_2))
            else
                UDim2.new(UDim.new(Position[scrollingAxis].Scale, a1_2), Position[subAxis])
            a1.scrollRef.current.Position = v1
        end
    end)

    a1.motor:onComplete(function() -- Line: 476; upvalues: a1 (val)
        local props = a1.props

        if props.onAnimationComplete then
            props.onAnimationComplete()
        end
    end)

    a1.updateTargetIndex({isSetByUserInput = false, otterAnimationType = "instant", newTargetIndex = a1.targetIndex})

    a1.isMounted = true
end

function u68.willUnmount(a1) -- Line: 492
    a1.isMounted = false
    a1.motor:destroy()
end

function u68.didUpdate(a1, a2) -- Line: 497; types: a1: table, a2: table
    local props = a1.props
    local parentSpecifiedTarget = props.parentSpecifiedTarget
    local v1 = true

    if props.entrySizeOnScrollingAxis == a2.entrySizeOnScrollingAxis then
        v1 = false

        if parentSpecifiedTarget ~= a1.targetIndex then
            v1 = parentSpecifiedTarget ~= a2.parentSpecifiedTarget
        end
    end

    if v1 then
        a1.updateTargetIndex({
            isSetByUserInput = false,
            newTargetIndex = if not parentSpecifiedTarget then a1.targetIndex else parentSpecifiedTarget,
        })
    end
end

function u68.render(a1)
    -- Line: 520
    -- upvalues: withStyle (val), ScrollingPickerDirection (val), FitChildren (val), Roact (val), Cryo (val)
    local props = a1.props
    return withStyle(function(a1_2)
        -- Line: 522
        -- upvalues: props (val), a1 (val), ScrollingPickerDirection (upval), FitChildren (upval), Roact (upval)
        -- upvalues: Cryo (upval)
        local Horizontal, Ref, Width, isEntrySelected, v1, v2, v3, v4, v5, v6
        local layoutOrder = props.layoutOrder
        local size = props.size
        local entries = props.entries
        local entrySizeOnScrollingAxis = props.entrySizeOnScrollingAxis
        local clipsDescendants = props.clipsDescendants
        local scrollDirection = a1.state.scrollDirection
        local getEntryWrapperProps = props.getEntryWrapperProps

        if scrollDirection ~= ScrollingPickerDirection.Horizontal then
            Width = FitChildren.FitAxis.Height
            Horizontal = Enum.FillDirection.Vertical
            v1 = UDim2.new(1, 0, 0, entrySizeOnScrollingAxis)
            v2 = UDim2.new(1, 0, 0, 0)
            v3 = UDim2.new(0, 0, 0.5, -entrySizeOnScrollingAxis / 2)
        else
            Width = FitChildren.FitAxis.Width
            Horizontal = Enum.FillDirection.Horizontal
            v1 = UDim2.new(0, entrySizeOnScrollingAxis, 1, 0)
            v2 = UDim2.new(0, 0, 1, 0)
            v3 = UDim2.new(0.5, -entrySizeOnScrollingAxis / 2, 0, 0)
        end

        local v7 = {}

        for i, v in ipairs(entries) do
            v4 = {}
            isEntrySelected = false

            if i == a1.targetIndex then
                isEntrySelected = a1.isEntrySelected
            end

            v4.Interactable = isEntrySelected
            v4.BackgroundTransparency = 1
            v4.BorderSizePixel = 0
            v4.Text = ""
            v4.Selectable = (math.abs(a1.targetIndex - i)) < 2
            Ref = Roact.Ref
            v4[Ref] = if i ~= a1.targetIndex then nil else a1.targetEntryRef

            v4[Roact.Event.SelectionGained] = function() -- Line: 562; upvalues: a1 (upval), i (val)
                a1.onSelectionGained(i)
            end

            v4[Roact.Event.SelectionLost] = a1.onSelectionLost
            v4[Roact.Event.Activated] = props.onEntryActivated

            if getEntryWrapperProps then
                v4 = Cryo.Dictionary.join(v4, getEntryWrapperProps(v))
            end

            v5 = Cryo.Dictionary.join(
                v4,
                {Size = v1, LayoutOrder = i}
            )
            table.insert(
                v7,
                (Roact.createElement(
                    "TextButton",
                    v5,
                    {props.renderEntry(v)}
                ))
            )
        end

        local createElement = Roact.createElement
        local v8 = {
            FillDirection = Horizontal,
            VerticalAlignment = Enum.VerticalAlignment.Center,
            HorizontalAlignment = Enum.HorizontalAlignment.Center,
            SortOrder = Enum.SortOrder.LayoutOrder,
        }

        table.insert(v7, (createElement("UIListLayout", v8)))

        local createElement_2 = Roact.createElement
        local v9 = {
            LayoutOrder = layoutOrder,
            Size = if not a1.shouldExpandTapTarget then
                size
            else
                size + UDim2.new(0, 0, 0, a1.tapTargetExpansionSize),
            BorderSizePixel = 0,
            BackgroundTransparency = 1,
            ClipsDescendants = clipsDescendants,
            SelectionGroup = true,
            SelectionBehaviorUp = Enum.SelectionBehavior.Stop,
            SelectionBehaviorDown = Enum.SelectionBehavior.Stop,
        }
        v9[Roact.Event.InputBegan] = a1.onInputBegan
        v9[Roact.Event.InputChanged] = a1.onInputChanged
        v9[Roact.Event.InputEnded] = a1.onInputEnded
        local v10 = {}

        if not a1.shouldExpandTapTarget then
            local createElement_6 = Roact.createElement
            v6 = {}
            local createElement_7 = Roact.createElement
            local FitFrame_2 = FitChildren.FitFrame
            local v11 = {Size = v2, fitAxis = Width, BorderSizePixel = 0, BackgroundTransparency = 1}
            v11[Roact.Ref] = a1.scrollRef
            v11[Roact.Change.AbsolutePosition] = a1.onScrollPositionChanged
            v6.AnimatedSlidingList = createElement_7(FitFrame_2, v11, v7)
            v8 = createElement_6(
                "Frame",
                {BorderSizePixel = 0, BackgroundTransparency = 1, Size = v2, Position = v3},
                v6
            )
        else
            local createElement_3 = Roact.createElement
            v5 = {
                ClipsDescendants = true,
                BorderSizePixel = 0,
                BackgroundTransparency = 1,
                Size = size,
                AutomaticSize = Enum.AutomaticSize.X,
            }
            v6 = {}
            local createElement_4 = Roact.createElement
            local v12 = {}
            local createElement_5 = Roact.createElement
            local FitFrame = FitChildren.FitFrame
            local v13 = {Size = v2, fitAxis = Width, BorderSizePixel = 0, BackgroundTransparency = 1}
            v13[Roact.Ref] = a1.scrollRef
            v13[Roact.Change.AbsolutePosition] = a1.onScrollPositionChanged
            v12.AnimatedSlidingList = createElement_5(FitFrame, v13, v7)
            v6.CenterPosition = createElement_4(
                "Frame",
                {BorderSizePixel = 0, BackgroundTransparency = 1, Size = v2, Position = v3},
                v12
            )
            v8 = createElement_3("Frame", v5, v6)
        end

        v10.CenterPosition = v8

        return createElement_2("Frame", v9, v10)
    end)
end

return u68