-- Script path: game:GetService("CorePackages").Packages._Index.UIBlox.UIBlox.Core.Slider.GenericSlider
-- Decompile time: 31.59 ms

local UserInputService = game:GetService("UserInputService")
local Parent_3 = script.Parent.Parent
local Parent = Parent_3.Parent
local Parent_2 = Parent.Parent
local Roact = require(Parent_2.Roact)
local Cryo = require(Parent_2.Cryo)
local t = require(Parent_2.t)
local RoactGamepad = require(Parent_2.RoactGamepad)
local ImageSetComponent = require(Parent_3.ImageSet.ImageSetComponent)
local useCursorByType = require(Parent.App.SelectionCursor.useCursorByType)
local CursorType = require(Parent.App.SelectionCursor.CursorType)
local lerp = require(Parent.Utility.lerp)
local withSelectionCursorProvider = require(Parent.App.SelectionImage.withSelectionCursorProvider)
local u49 = Roact.PureComponent:extend("GenericSlider")
u49.validateProps = t.strictInterface({
    lowerValue = t.number,
    upperValue = t.optional(t.number),
    min = t.number,
    max = t.number,
    stepInterval = t.numberPositive,
    isDisabled = t.optional(t.boolean),
    onValueChanged = t.callback,
    onDragStartLower = t.optional(t.callback),
    onDragStartUpper = t.optional(t.callback),
    onDragEnd = t.optional(t.callback),
    trackImage = t.union(t.string, t.table),
    trackColor = t.union(t.Color3, t.table),
    trackTransparency = t.union(t.number, t.table),
    trackSliceCenter = t.optional(t.Rect),
    trackFillImage = t.union(t.string, t.table),
    trackFillColor = t.union(t.Color3, t.table),
    trackFillTransparency = t.union(t.number, t.table),
    trackFillSliceCenter = t.optional(t.Rect),
    knobImage = t.union(t.string, t.table),
    knobColorLower = t.union(t.Color3, t.table),
    knobColorUpper = t.optional(t.union(t.Color3, t.table)),
    knobTransparency = t.union(t.number, t.table),
    knobImagePadding = t.optional(t.numberMin(0)),
    knobShadowImage = t.union(t.string, t.table),
    knobShadowTransparencyLower = t.union(t.number, t.table),
    knobShadowTransparencyUpper = t.optional(t.union(t.number, t.table)),
    width = t.optional(t.UDim),
    position = t.optional(t.UDim2),
    anchorPoint = t.optional(t.Vector2),
    layoutOrder = t.optional(t.integer),
    imageButtonRef = t.optional(t.table),
    NextSelectionUp = t.optional(t.table),
    NextSelectionDown = t.optional(t.table),
    focusController = t.optional(t.table),
    containerRef = t.optional(t.table),
    customTrack = t.optional(t.table),
    customKnobHeight = t.optional(t.number),
    customKnobBorderColor = t.optional(t.Color3),
    customKnobBorderSize = t.optional(t.number),
    selectedCursor = t.table,
    unselectedCursor = t.table,
})
u49.defaultProps = {
    knobImagePadding = 0,
    width = UDim.new(1, 0),
    customKnobBorderColor = Color3.new(0, 0, 0),
}

function u49.init(a1) -- Line: 103; upvalues: Roact (val)
    local imageButtonRef = a1.props.imageButtonRef or Roact.createRef()
    a1.rootRef = imageButtonRef
    a1.lowerKnobRef = Roact.createRef()
    a1.upperKnobRef = Roact.createRef()
    a1.moveDirection = 0
    a1.lowerKnobDrag = false
    a1.upperKnobDrag = false
    a1.totalMoveTime = 0
    a1.isFirstMove = true
    a1.unhandledTime = 0
    a1.state = {lowerKnobIsSelected = false, upperKnobIsSelected = false}
end

function u49:getKnobVisibleHeight() -- Line: 121
    if self.props.customKnobHeight then
        return (44 - self.props.knobImagePadding * 2) / 44 * self.props.customKnobHeight
    end

    return 44 - self.props.knobImagePadding * 2
end

function u49:getKnobHeight() -- Line: 130
    if self.props.customKnobHeight then
        return 44 / (44 - self.props.knobImagePadding * 2) * self.props.customKnobHeight
    end

    return 44
end

function u49:onMoveStep(a2, a3) -- Line: 140
    local v1, v2, v3

    if not self.state.lowerKnobIsSelected and not self.state.upperKnobIsSelected then
        return
    end

    local Position = a2[Enum.KeyCode.Thumbstick1].Position
    local v4 = 0.2 < Position.Magnitude
    local v5 = 0
    self.totalMoveTime = self.totalMoveTime + a3

    if not v4 then
        v2 = (if a2[Enum.KeyCode.DPadLeft].UserInputState
            ~= Enum.UserInputState.Begin then
            0
        else
            -1)
            + (if a2[Enum.KeyCode.DPadRight].UserInputState
                ~= Enum.UserInputState.Begin then
                0
            else
                1)
        v1 = 0.5
        v3 = 8
    else
        v2 = if not (0 < Position.x) then -1 else 1
        v1 = 0.2
        v3 = 12
    end

    if v2 == 0 then
        self.totalMoveTime = 0
        self.isFirstMove = true
    elseif self.isFirstMove then
        self.isFirstMove = false
        self.totalMoveTime = 0
        self.unhandledTime = 0
        v5 = 1
    elseif not (v1 < self.totalMoveTime) then
        v5 = 0
        self.unhandledTime = 0
    else
        local v6 = a3 - math.max(v1 - self.totalMoveTime - a3, 0)
            + self.unhandledTime
        self.unhandledTime = v6 - (math.floor(v3 * v6)) / v3
    end

    if v5 > 0 then
        self:processGamepadInput(v2, v5)
    end
end

function u49:processGamepadInput(a2, a3) -- Line: 194
    if self:hasTwoKnobs() then
        self:processTwoKnobGamepadInput(a2, a3)
        return
    end

    self:processOneKnobGamepadInput(a2, a3)
end

function u49:processTwoKnobGamepadInput(a2, a3) -- Line: 202
    local v1
    local v2 = self.props.stepInterval * a2
    local lowerValue = self.props.lowerValue
    local upperValue = self.props.upperValue

    if lowerValue ~= upperValue or self.state.processingGamepad then
        if not self.state.processingGamepad then
            self:setState({processingGamepad = true})
        end
    elseif not self.state.lowerKnobIsSelected or a2 ~= 1 then
        if self.state.upperKnobIsSelected and a2 == -1 and upperValue ~= self.props.min then
            self:setState({lowerKnobIsSelected = true, upperKnobIsSelected = false, processingGamepad = true})
            self.props.focusController.moveFocusTo(self.lowerKnobRef)
        end
    elseif lowerValue ~= self.props.max then
        self:setState({lowerKnobIsSelected = false, upperKnobIsSelected = true, processingGamepad = true})
        self.props.focusController.moveFocusTo(self.upperKnobRef)
    elseif self.state.upperKnobIsSelected and a2 == -1 and upperValue ~= self.props.min then
        self:setState({lowerKnobIsSelected = true, upperKnobIsSelected = false, processingGamepad = true})
        self.props.focusController.moveFocusTo(self.lowerKnobRef)
    end

    if self.state.lowerKnobIsSelected then
        v1 = math.max(math.min(lowerValue + v2 * a3, self.props.max), self.props.min)
        lowerValue = if not (v1 <= upperValue) then upperValue else v1
    elseif self.state.upperKnobIsSelected then
        v1 = math.max(math.min(upperValue + v2 * a3, self.props.max), self.props.min)
        upperValue = if not (lowerValue <= v1) then lowerValue else v1
    end

    if upperValue ~= self.props.upperValue or lowerValue ~= self.props.lowerValue then
        self.props.onValueChanged(lowerValue, upperValue)
    end
end

function u49:processOneKnobGamepadInput(a2, a3) -- Line: 256
    local v1 = self.props.stepInterval * a2
    local lowerValue = self.props.lowerValue

    if self.state.lowerKnobIsSelected then
        lowerValue = math.max(math.min(lowerValue + v1 * a3, self.props.max), self.props.min)
    end

    if lowerValue ~= self.props.lowerValue then
        self.props.onValueChanged(lowerValue)
    end
end

function u49:renderTrack(a2, a3, a4) -- Line: 269; upvalues: Roact (val), ImageSetComponent (val)
    if self.props.customTrack then
        return self.props.customTrack
    end

    local createElement = Roact.createElement
    local Label = ImageSetComponent.Label
    local v1 = {
        BackgroundTransparency = 1,
        AnchorPoint = Vector2.new(0.5, 0.5),
        ImageColor3 = self.props.trackColor,
        ImageTransparency = self.props.trackTransparency,
        Image = self.props.trackImage,
        Size = UDim2.new(1, 0, 0, 4),
        Position = UDim2.fromScale(0.5, 0.5),
        ScaleType = Enum.ScaleType.Slice,
        SliceCenter = self.props.trackSliceCenter,
    }
    local v2 = {}
    local createElement_2 = Roact.createElement
    local Label_2 = ImageSetComponent.Label
    local v3 = {
        BackgroundTransparency = 1,
        ImageColor3 = self.props.trackFillColor,
        ImageTransparency = self.props.trackFillTransparency,
        Image = self.props.trackFillImage,
        Size = a2,
    }
    local v4 = a3 and UDim2.new(a4, 0, 0, 0) or UDim2.new(0, 0, 0, 0)
    v3.Position = v4
    v3.ScaleType = Enum.ScaleType.Slice
    v3.SliceCenter = self.props.trackFillSliceCenter
    v2.TrackFill = createElement_2(Label_2, v3)

    return createElement(Label, v1, v2)
end

function u49:wrapKnobWithBorder(a2, a3) -- Line: 298; upvalues: Roact (val)
    local customKnobHeight = if not self.props.customKnobHeight then
        self:getKnobVisibleHeight()
    else
        self.props.customKnobHeight
    return Roact.createElement(
        "Frame",
        {
            ZIndex = 3,
            AnchorPoint = Vector2.new(0.5, 0.5),
            Size = UDim2.fromOffset(customKnobHeight, customKnobHeight),
            Position = a3,
            BackgroundColor3 = self.props.customKnobBorderColor,
        },
        {
            UICorner = Roact.createElement(
                "UICorner",
                {CornerRadius = UDim.new(0.5, 0)}
            ),
            KnobContent = a2,
        }
    )
end

function u49:renderUpperKnob(a2, a3, a4, a5)
    -- Line: 315
    -- upvalues: Roact (val), RoactGamepad (val), ImageSetComponent (val)
    if not a4 then
        return nil
    end

    local v1 = self:getKnobHeight()
    local v2 = a2

    if self.props.customKnobBorderSize and 0 < self.props.customKnobBorderSize then
        v1 = v1 - 2 * (self.props.customKnobBorderSize + 2)
        v2 = UDim2.fromScale(0.5, 0.5)
    end

    local createElement = Roact.createElement
    local v3 = RoactGamepad.Focusable[ImageSetComponent.Button]
    local v4 = {
        AnchorPoint = Vector2.new(0.5, 0.5),
        BackgroundTransparency = 1,
        ImageColor3 = self.props.knobColorUpper,
        ImageTransparency = self.props.knobTransparency,
        Image = self.props.knobImage,
        Size = UDim2.fromOffset(v1, v1),
        Position = v2,
        ZIndex = 3,
    }
    v4.NextSelectionLeft = not a3
        and not (self.props.upperValue == self.props.lowerValue)
            and self.lowerKnobRef
        or nil
    v4.NextSelectionRight = a3 and self.upperKnobRef or nil
    v4.NextSelectionUp = a3 and self.upperKnobRef or nil
    v4.NextSelectionDown = a3 and self.upperKnobRef or nil
    local selectedCursor = a3 and self.props.selectedCursor or self.props.unselectedCursor
    v4.SelectionImageObject = selectedCursor
    v4[Roact.Ref] = self.upperKnobRef

    v4[Roact.Event.InputBegan] = function(a1, a2) -- Line: 345; upvalues: self (val)
        if self.props.isDisabled then
            return
        end

        self:onInputBegan(a2, true)
    end

    local v5 = {
        OnMoveStep = RoactGamepad.Input.onMoveStep(function(a1, a2) -- Line: 353; upvalues: self (val)
            self:onMoveStep(a1, a2)
        end),
    }
    v5.SelectUpperKnob = RoactGamepad.Input.onBegin(
        Enum.KeyCode.ButtonA,
        function() -- Line: 356; upvalues: self (val)
            self:setState(function(a1) -- Line: 357
                return {processingGamepad = false, upperKnobIsSelected = not a1.upperKnobIsSelected}
            end)
        end
    )
    local v6 = a3
        and RoactGamepad.Input.onBegin(
            Enum.KeyCode.ButtonB,
            function() -- Line: 364; upvalues: self (val)
                self:setState({upperKnobIsSelected = false, processingGamepad = false})
            end
        )
        or nil
    v5.UnselectUpperKnob = v6
    v4.inputBindings = v5
    local v7 = createElement(v3, v4)

    if self.props.customKnobBorderSize and 0 < self.props.customKnobBorderSize then
        return self:wrapKnobWithBorder(v7, a2)
    end

    return v7
end

function u49:renderLowerKnob(a2, a3, a4, a5)
    -- Line: 380
    -- upvalues: Roact (val), RoactGamepad (val), ImageSetComponent (val)
    local v1 = self:getKnobHeight()
    local v2 = a2

    if self.props.customKnobBorderSize and 0 < self.props.customKnobBorderSize then
        v1 = v1 - 2 * (self.props.customKnobBorderSize + 2)
        v2 = UDim2.fromScale(0.5, 0.5)
    end

    local createElement = Roact.createElement
    local v3 = RoactGamepad.Focusable[ImageSetComponent.Button]
    local v4 = {
        AnchorPoint = Vector2.new(0.5, 0.5),
        BackgroundTransparency = 1,
        ImageColor3 = self.props.knobColorLower,
        ImageTransparency = self.props.knobTransparency,
        Image = self.props.knobImage,
        Size = UDim2.fromOffset(v1, v1),
        Position = v2,
        ZIndex = 3,
    }
    local v5 = {
        OnMoveStep = RoactGamepad.Input.onMoveStep(function(a1, a2) -- Line: 398; upvalues: self (val)
            self:onMoveStep(a1, a2)
        end),
    }
    v5.SelectLowerKnob = RoactGamepad.Input.onBegin(
        Enum.KeyCode.ButtonA,
        function() -- Line: 401; upvalues: self (val)
            self:setState(function(a1) -- Line: 402
                return {processingGamepad = false, lowerKnobIsSelected = not a1.lowerKnobIsSelected}
            end)
        end
    )
    local v6 = a3
        and RoactGamepad.Input.onBegin(
            Enum.KeyCode.ButtonB,
            function() -- Line: 409; upvalues: self (val)
                self:setState({lowerKnobIsSelected = false, processingGamepad = false})
            end
        )
        or nil
    v5.UnselectLowerKnob = v6
    v4.inputBindings = v5
    v4.NextSelectionLeft = a3 and self.lowerKnobRef or nil
    v4.NextSelectionRight = a4
        and not a3
            and not (self.props.upperValue == self.props.lowerValue)
                and self.upperKnobRef
        or nil
    v4.NextSelectionUp = a3 and self.lowerKnobRef or nil
    v4.NextSelectionDown = a3 and self.lowerKnobRef or nil
    local selectedCursor = a3 and self.props.selectedCursor or self.props.unselectedCursor
    v4.SelectionImageObject = selectedCursor
    v4[Roact.Ref] = self.lowerKnobRef

    v4[Roact.Event.InputBegan] = function(a1, a2) -- Line: 424; upvalues: self (val)
        if self.props.isDisabled then
            return
        end

        self:onInputBegan(a2, true)
    end

    local v7 = createElement(v3, v4)

    if self.props.customKnobBorderSize and 0 < self.props.customKnobBorderSize then
        return self:wrapKnobWithBorder(v7, a2)
    end

    return v7
end

function u49:renderKnobShadow(a2, a3) -- Line: 440; upvalues: Roact (val), ImageSetComponent (val)
    return Roact.createElement(
        ImageSetComponent.Label,
        {
            BackgroundTransparency = 1,
            ZIndex = 2,
            AnchorPoint = Vector2.new(0.5, 0.5),
            ImageTransparency = a2,
            Image = self.props.knobShadowImage,
            Size = UDim2.fromOffset(self:getKnobHeight(), self:getKnobHeight()),
            Position = a3,
        }
    )
end

function u49.render(a1)
    -- Line: 452
    -- upvalues: lerp (val), withSelectionCursorProvider (val), Roact (val), RoactGamepad (val), ImageSetComponent (val)
    local u76, u91
    local lowerKnobIsSelected = a1.state.lowerKnobIsSelected

    if not lowerKnobIsSelected then
        lowerKnobIsSelected = a1.state.upperKnobIsSelected
    end

    local u8 = a1:hasTwoKnobs()
    local u19 = (a1.props.lowerValue - a1.props.min)
        / (a1.props.max - a1.props.min)
    local v1 = u8
        and (a1.props.upperValue - a1.props.min)
            / (a1.props.max - a1.props.min)
        or nil
    local v2 = a1:getKnobVisibleHeight()
    local v3 = lerp(v2 / 2, -v2 / 2, u19)
    local v4 = u8 and lerp(v2 / 2, -v2 / 2, v1) or nil
    local u64 = UDim2.new(u19, v3, 0.5, 0)

    if not u8 then
        u76 = nil
    else
        u76 = UDim2.new(v1, v4, 0.5, 0)

        if not u76 then
            u76 = nil
        end
    end

    if not u8 then
        u91 = UDim2.fromScale(u19, 1)
    else
        u91 = UDim2.fromScale(v1 - u19, 1)

        if not u91 then
            u91 = UDim2.fromScale(u19, 1)
        end
    end

    local lowerKnobIsSelected_2 = a1.state.lowerKnobIsSelected

    if not lowerKnobIsSelected_2 then
        lowerKnobIsSelected_2 = a1.state.upperKnobIsSelected
    end

    return withSelectionCursorProvider(function(a1_2)
        -- Line: 467
        -- upvalues: Roact (upval), RoactGamepad (upval), ImageSetComponent (upval), a1 (val)
        -- upvalues: lowerKnobIsSelected_2 (val), u91 (val), u8 (val), u19 (val), u64 (val), lowerKnobIsSelected (val)
        -- upvalues: u76 (val)
        local createElement = Roact.createElement
        local v1 = RoactGamepad.Focusable[ImageSetComponent.Button]
        local v2 = {
            BackgroundTransparency = 1,
            AnchorPoint = a1.props.anchorPoint,
            Size = UDim2.new(a1.props.width.Scale, a1.props.width.Offset, 0, 36),
            LayoutOrder = a1.props.layoutOrder,
            Position = a1.props.position,
        }

        v2[Roact.Event.InputBegan] = function(a1_2, a2) -- Line: 474; upvalues: a1 (upval)
            if a1.props.isDisabled then
                return
            end

            a1:onInputBegan(a2, false)
        end

        v2[Roact.Ref] = a1.rootRef
        v2.NextSelectionLeft = lowerKnobIsSelected_2 and a1.rootRef or nil
        v2.NextSelectionRight = lowerKnobIsSelected_2 and a1.rootRef or nil
        local NextSelectionUp = not lowerKnobIsSelected_2 and a1.props.NextSelectionUp
            or a1.rootRef
        v2.NextSelectionUp = NextSelectionUp
        local NextSelectionDown = not lowerKnobIsSelected_2 and a1.props.NextSelectionDown
            or a1.rootRef
        v2.NextSelectionDown = NextSelectionDown
        local lowerKnobRef = not (a1.props.upperValue == a1.props.min)
            and a1.lowerKnobRef
            or a1.upperKnobRef or nil
        v2.defaultChild = lowerKnobRef

        function v2.onFocusLost() -- Line: 491; upvalues: a1 (upval)
            if a1.state.lowerKnobIsSelected or a1.state.upperKnobIsSelected then
                a1:setState({lowerKnobIsSelected = false, upperKnobIsSelected = false})
            end
        end

        local v3 = {
            Track = a1:renderTrack(u91, u8, u19),
            LowerKnob = a1:renderLowerKnob(u64, lowerKnobIsSelected, u8, a1_2),
        }
        v3.LowerKnobShadow = a1:renderKnobShadow(a1.props.knobShadowTransparencyLower, u64)
        v3.UpperKnob = a1:renderUpperKnob(u76, lowerKnobIsSelected, u8, a1_2)
        local v4 = u8 and a1:renderKnobShadow(a1.props.knobShadowTransparencyUpper, u76) or nil
        v3.UpperKnobShadow = v4

        return createElement(v1, v2, v3)
    end)
end

function u49.didMount(a1) -- Line: 511
    local current = a1.rootRef.current
    local u3 = nil
    u3 = current.AncestryChanged:Connect(function() -- Line: 519; upvalues: current (val), u3 (ref), a1 (val)
        if not current:IsDescendantOf(game) then
            return
        end

        u3:Disconnect()

        a1.canUseUserInputService = current:FindFirstAncestorWhichIsA("PluginGui") == nil
    end)

    if current:IsDescendantOf(game) then
        u3:Disconnect()

        a1.canUseUserInputService = current:FindFirstAncestorWhichIsA("PluginGui") == nil
    end
end

function u49.didUpdate(a1, a2, a3) -- Line: 537
    if a1.props.disabled then
        a1:stopListeningForDrag()
    end

    local lowerKnobIsSelected = a3.lowerKnobIsSelected and not a1.state.lowerKnobIsSelected
    local upperKnobIsSelected = a3.upperKnobIsSelected and not a1.state.upperKnobIsSelected

    if a1.props.onDragEnd == nil then
        if a1.props.onDragStartLower ~= nil
            and not a3.lowerKnobIsSelected
            and a1.state.lowerKnobIsSelected then
            a1.props.onDragStartLower()
            return
        end

        if a1.props.onDragStartUpper ~= nil
            and not a3.upperKnobIsSelected
            and a1.state.upperKnobIsSelected then
            a1.props.onDragStartUpper()
        end

        return
    end

    if not lowerKnobIsSelected and not upperKnobIsSelected then
        if a1.props.onDragStartLower ~= nil
            and not a3.lowerKnobIsSelected
            and a1.state.lowerKnobIsSelected then
            a1.props.onDragStartLower()
            return
        end

        if a1.props.onDragStartUpper ~= nil
            and not a3.upperKnobIsSelected
            and a1.state.upperKnobIsSelected then
            a1.props.onDragStartUpper()
        end

        return
    end

    a1.props.onDragEnd()
end

function u49.willUnmount(a1) -- Line: 560
    a1:stopListeningForDrag()
end

function u49:onInputBegan(a2, a3) -- Line: 564
    if self.props.disabled or a2.UserInputState ~= Enum.UserInputState.Begin then
        return
    end

    local UserInputType = a2.UserInputType

    if UserInputType ~= Enum.UserInputType.MouseButton1
        and UserInputType ~= Enum.UserInputType.Touch then
        return
    end

    if UserInputType == Enum.UserInputType.Touch and not a3 then
        return
    end

    self:processDrag(a2.Position.X)
    self:startListeningForDrag()
end

function u49:startListeningForDrag() -- Line: 588; upvalues: UserInputService (val)
    local v1
    local current = self.rootRef.current

    if current == nil or self.dragging then
        return
    end

    if not self.canUseUserInputService then
        v1 = current:FindFirstAncestorWhichIsA("PluginGui")
        local ImageButton = Instance.new("ImageButton")
        ImageButton.BackgroundTransparency = 1
        ImageButton.Image = ""
        ImageButton.Name = "SliderPluginGuiInputCapturer"
        ImageButton.Size = UDim2.new(1, 0, 1, 0)
        ImageButton.ZIndex = 100000
        self.moveConnection = ImageButton.MouseMoved:Connect(function(a1) -- Line: 675; upvalues: self (val)
            self:processDrag(a1)
        end)
        self.releaseConnection = ImageButton.MouseButton1Up:Connect(function(a1) -- Line: 679; upvalues: self (val)
            self:stopListeningForDrag()
            self:processOneKnobDrag(a1)
        end)
        self.focusLostConnection = ImageButton.MouseLeave:Connect(function(a1) -- Line: 684; upvalues: self (val)
            self:stopListeningForDrag()
            self:processOneKnobDrag(a1)
        end)
        ImageButton.Parent = v1
        self.inputCapturerButton = ImageButton
    else
        function v1(a1) -- Line: 603; upvalues: self (val)
            if not self.dragging then
                return
            end

            local UserInputType = a1.UserInputType

            if UserInputType ~= Enum.UserInputType.MouseMovement
                and UserInputType ~= Enum.UserInputType.Touch then
                return
            end

            if a1.UserInputState ~= Enum.UserInputState.Change then
                return
            end

            self:processDrag(a1.Position.X)
        end

        if not self.props.containerRef then
            self.moveConnection = UserInputService.InputChanged:Connect(v1)
        else
            self.moveConnection = self.props.containerRef.current.InputChanged:Connect(v1)
        end

        self.releaseConnection = UserInputService.InputEnded:Connect(function(a1) -- Line: 632; upvalues: self (val)
            local UserInputType = a1.UserInputType

            if UserInputType ~= Enum.UserInputType.MouseButton1
                and UserInputType ~= Enum.UserInputType.Touch then
                return
            end

            self:stopListeningForDrag()

            if not self.props.containerRef then
                self:processOneKnobDrag(a1.Position.X)
            end
        end)
        self.focusLostConnection = UserInputService.WindowFocusReleased:Connect(function()
            -- Line: 655
            -- upvalues: self (val)
            self:stopListeningForDrag()
        end)
    end

    self.dragging = true

    if self.lowerKnobDrag and self.props.onDragStartLower ~= nil then
        self.props.onDragStartLower()
    end

    if self.upperKnobDrag and self.props.onDragStartUpper ~= nil then
        self.props.onDragStartUpper()
    end
end

function u49:getSteppedValue(a2) -- Line: 704
    local current = self.rootRef.current

    if current == nil then
        return 0
    end

    local min = self.props.min
    local max = self.props.max
    local stepInterval = self.props.stepInterval
    local X = current.AbsoluteSize.X

    return math.floor(((math.clamp(a2 - current.AbsolutePosition.X, 0, X)) / X * (max - min) + min) / stepInterval + 0.5)
        * stepInterval
end

function u49:processDrag(a2) -- Line: 722
    if self:hasTwoKnobs() then
        self:processTwoKnobDrag(a2)
        return
    end

    self:processOneKnobDrag(a2)
end

function u49:processOneKnobDrag(a2) -- Line: 730
    if self:hasTwoKnobs() then
        return
    end

    local v1 = self:getSteppedValue(a2)
    self.lowerKnobDrag = true

    if v1 ~= self.props.lowerValue then
        self.props.onValueChanged(v1)
    end
end

function u49:processTwoKnobDrag(a2) -- Line: 743
    local v1 = self:getSteppedValue(a2)
    local lowerValue = self.props.lowerValue
    local upperValue = self.props.upperValue

    if self.lowerKnobDrag then
        if not self.lowerKnobDrag or not self.upperKnobDrag then
            if not self.lowerKnobDrag then
                if self.upperKnobDrag and lowerValue <= v1 then
                    upperValue = v1
                end
            elseif v1 <= upperValue then
                lowerValue = v1
            end
        elseif upperValue <= v1 - self.props.stepInterval then
            self.upperKnobDrag = true
            self.lowerKnobDrag = false
            upperValue = v1
        elseif v1 + self.props.stepInterval <= lowerValue then
            self.upperKnobDrag = false
            self.lowerKnobDrag = true
            lowerValue = v1
        end
    elseif not self.upperKnobDrag then
        if v1 == lowerValue then
            self.lowerKnobDrag = true
        end

        if v1 == upperValue then
            self.upperKnobDrag = true
        end
    elseif not self.lowerKnobDrag or not self.upperKnobDrag then
        if not self.lowerKnobDrag then
            if self.upperKnobDrag and lowerValue <= v1 then
                upperValue = v1
            end
        elseif v1 <= upperValue then
            lowerValue = v1
        end
    elseif upperValue <= v1 - self.props.stepInterval then
        self.upperKnobDrag = true
        self.lowerKnobDrag = false
        upperValue = v1
    elseif v1 + self.props.stepInterval <= lowerValue then
        self.upperKnobDrag = false
        self.lowerKnobDrag = true
        lowerValue = v1
    end

    if upperValue ~= self.props.upperValue or lowerValue ~= self.props.lowerValue then
        self.props.onValueChanged(lowerValue, upperValue)
    end
end

function u49:stopListeningForDrag() -- Line: 784
    if self.moveConnection ~= nil then
        self.moveConnection:Disconnect()

        self.moveConnection = nil
    end

    if self.releaseConnection ~= nil then
        self.releaseConnection:Disconnect()

        self.releaseConnection = nil
    end

    if self.focusLostConnection ~= nil then
        self.focusLostConnection:Disconnect()

        self.focusLostConnection = nil
    end

    if self.inputCapturerButton ~= nil then
        self.inputCapturerButton:Destroy()

        self.inputCapturerButton = nil
    end

    self.dragging = false
    self.lowerKnobDrag = false
    self.upperKnobDrag = false

    if self.props.onDragEnd ~= nil then
        self.props.onDragEnd()
    end
end

function u49:hasTwoKnobs() -- Line: 814
    return self.props.upperValue ~= nil
end

return Roact.forwardRef(function(a1, a2)
    -- Line: 818
    -- upvalues: useCursorByType (val), CursorType (val), Cryo (val), Roact (val), u49 (val)
    return Roact.createElement(
        u49,
        Cryo.Dictionary.join(
            Cryo.Dictionary.join(
                a1,
                {
                    selectedCursor = useCursorByType(CursorType.SelectedKnob),
                    unselectedCursor = useCursorByType(CursorType.UnselectedKnob),
                }
            ),
            {imageButtonRef = a2}
        )
    )
end)