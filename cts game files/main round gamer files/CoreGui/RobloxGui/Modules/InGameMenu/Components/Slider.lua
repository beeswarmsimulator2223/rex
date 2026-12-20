-- Script path: game:GetService("CoreGui").RobloxGui.Modules.InGameMenu.Components.Slider
-- Decompile time: 16.49 ms

local UserInputService = game:GetService("UserInputService")
local CorePackages = game:GetService("CorePackages")
local GuiService = game:GetService("GuiService")
local ContextActionService = game:GetService("ContextActionService")
local RunService = game:GetService("RunService")
local InGameMenuDependencies = require(CorePackages.Packages.InGameMenuDependencies)
local Roact = InGameMenuDependencies.Roact
local UIBlox = InGameMenuDependencies.UIBlox
local t = InGameMenuDependencies.t
local Otter = InGameMenuDependencies.Otter
local FocusHandler = require(script.Parent.Connection.FocusHandler)
local withFoundationOrUIBloxStyle = require(CorePackages.Workspace.Packages.CoreGuiCommon).withFoundationOrUIBloxStyle
local Foundation = require(CorePackages.Packages.Foundation)
local FFlagCoreUiMigrateUIBloxToFoundation = require(CorePackages.Workspace.Packages.SharedFlags).FFlagCoreUiMigrateUIBloxToFoundation
local withCursorMigration = if not FFlagCoreUiMigrateUIBloxToFoundation then
    UIBlox.App.SelectionImage.withSelectionCursorProvider
else
    Foundation.UNSTABLE.withCursorMigration
local CursorType = if not FFlagCoreUiMigrateUIBloxToFoundation then
    UIBlox.App.SelectionImage.CursorKind
else
    Foundation.Enums.CursorType
local Parent_2 = script.Parent.Parent
local divideTransparency = require(Parent_2.Utility.divideTransparency)
local AssetImage = require(script.Parent.AssetImage)
local ImageSetButton = UIBlox.Core.ImageSet.ImageSetButton
local u84 = {frequency = 5}

local function isGamepad(a1) -- Line: 50
    local v1 = true

    if a1 ~= Enum.UserInputType.Gamepad1 then
        v1 = true

        if a1 ~= Enum.UserInputType.Gamepad2 then
            v1 = true

            if a1 ~= Enum.UserInputType.Gamepad3 then
                v1 = true

                if a1 ~= Enum.UserInputType.Gamepad4 then
                    v1 = true

                    if a1 ~= Enum.UserInputType.Gamepad5 then
                        v1 = true

                        if a1 ~= Enum.UserInputType.Gamepad6 then
                            v1 = true

                            if a1 ~= Enum.UserInputType.Gamepad7 then
                                v1 = a1 == Enum.UserInputType.Gamepad8
                            end
                        end
                    end
                end
            end
        end
    end

    return v1
end

local u86 = {}

local function getInputObjects() -- Line: 63; upvalues: UserInputService (val), isGamepad (val), u86 (val)
    local LastInputType = UserInputService:GetLastInputType()

    if not isGamepad(LastInputType) then
        return nil
    end

    if u86[LastInputType] == nil then
        local v1 = {}

        for i, v in ipairs((UserInputService:GetGamepadState(LastInputType))) do
            v1[v.KeyCode] = v
        end

        u86[LastInputType] = v1
    end

    return u86[LastInputType]
end

local v1 = Roact.PureComponent:extend("Slider")
v1.validateProps = t.intersection(
    t.strictInterface({
        min = t.number,
        max = t.number,
        stepInterval = t.numberPositive,
        value = t.number,
        valueChanged = t.callback,
        disabled = t.optional(t.boolean),
        width = t.optional(t.UDim),
        AnchorPoint = t.optional(t.Vector2),
        LayoutOrder = t.optional(t.integer),
        Position = t.optional(t.UDim2),
        canCaptureFocus = t.optional(t.boolean),
        isMenuOpen = t.optional(t.boolean),
        onSelectionLost = t.optional(t.callback),
        onSelectionGained = t.optional(t.callback),
        NextSelectionRight = t.optional(t.table),
        sliderDotRef = t.optional(t.union(t.callback, t.table)),
    }),
    function(a1) -- Line: 122
        if a1.max < a1.min then
            return false, "min must be less than or equal to max"
        end

        if not (a1.max < a1.value) and not (a1.value < a1.min) then
            return true
        end

        return false, "value must be within min and max"
    end
)
v1.defaultProps = {disabled = false, width = UDim.new(1, 0)}

function v1.init(a1) -- Line: 140; upvalues: Roact (val), Otter (val)
    a1.state = {dragging = false, hovering = false, entryMode = false}
    a1.totalMoveTime = 0
    a1.isFirstMove = true
    a1.unhandledTime = 0
    a1.rootButtonRef = Roact.createRef()
    a1.hoverRef = Roact.createRef()
    a1.hoverMotor = Otter.createSingleMotor(0)

    a1.hoverMotor:onStep(function(a1_2) -- Line: 155; upvalues: a1 (val)
        local current = a1.hoverRef.current

        if current ~= nil then
            current.Size = UDim2.new(0, a1_2, 0, a1_2)
        end
    end)

    function a1.onInputBegan(a1_2, a2) -- Line: 163; upvalues: a1 (val)
        if a1.props.disabled then
            return
        end

        local UserInputType = a2.UserInputType

        if UserInputType ~= Enum.UserInputType.MouseButton1
            and UserInputType ~= Enum.UserInputType.Touch then
            return
        end

        a1:processDrag(a2.Position.X)
        a1:startListeningForDrag()
    end
end

function v1:renderFocusHandler()
    -- Line: 180
    -- upvalues: Roact (val), FocusHandler (val), GuiService (val), RunService (val), getInputObjects (val)
    -- upvalues: ContextActionService (val)
    local createElement = Roact.createElement
    local v1 = {}
    local entryMode = self.state.entryMode and self.props.canCaptureFocus
    v1.isFocused = entryMode

    function v1.didFocus()
        -- Line: 184
        -- upvalues: GuiService (upval), self (val), RunService (upval), getInputObjects (upval)
        -- upvalues: ContextActionService (upval)
        GuiService.CoreGuiNavigationEnabled = false
        self.joystickListener = RunService.Heartbeat:Connect(function(a1)
            -- Line: 188
            -- upvalues: self (upval), getInputObjects (upval)
            self:onMoveStep(a1, (getInputObjects()))
        end)
        local value = self.props.value
        local v1 = ContextActionService
        local ButtonB = Enum.KeyCode.ButtonB

        v1:BindCoreAction(
            "LeaveEntryMode",
            function(a1, a2) -- Line: 197; upvalues: self (upval), value (val)
                if a2 ~= Enum.UserInputState.End then
                    return Enum.ContextActionResult.Pass
                end

                self:setState({entryMode = false})
                self.props.valueChanged(value)

                return Enum.ContextActionResult.Sink
            end,
            false,
            ButtonB
        )
    end

    function v1.didBlur() -- Line: 207; upvalues: self (val), GuiService (upval), ContextActionService (upval)
        self.joystickListener:Disconnect()

        GuiService.CoreGuiNavigationEnabled = true
        ContextActionService:UnbindCoreAction("LeaveEntryMode")
        self:setState({entryMode = false})
    end

    return createElement(FocusHandler, v1) or nil
end

function v1:renderWithSelectionCursor(a2)
    -- Line: 216
    -- upvalues: withFoundationOrUIBloxStyle (val), Roact (val), ImageSetButton (val), AssetImage (val)
    -- upvalues: divideTransparency (val), CursorType (val)
    local min = self.props.min
    local v1 = self.props.max - min
    local u10 = (self.props.value - min) / v1
    local u13 = math.abs(u10)
    local u14 = u10 / 2
    local entryMode = self.state.entryMode

    if entryMode then
        entryMode = self.props.canCaptureFocus
    end

    return withFoundationOrUIBloxStyle(
        function(a1) -- Line: 227
            return {
                Theme = {
                    UIMuted = {
                        Color = a1.Color.Shift.Shift_100.Color3,
                        Transparency = a1.Color.Shift.Shift_100.Transparency,
                    },
                    ContextualPrimaryDefault = {
                        Color = a1.Color.ActionEmphasis.Background.Color3,
                        Transparency = a1.Color.ActionEmphasis.Background.Transparency,
                    },
                },
            }
        end,
        function(a1)
            -- Line: 234
            -- upvalues: Roact (upval), ImageSetButton (upval), self (val), AssetImage (upval)
            -- upvalues: divideTransparency (upval), u14 (val), u13 (val), u10 (val), a2 (val), entryMode (val)
            -- upvalues: CursorType (upval)
            local createElement = Roact.createElement
            local v1 = ImageSetButton
            local v2 = {
                AnchorPoint = self.props.AnchorPoint,
                BackgroundTransparency = 1,
                Image = "",
                LayoutOrder = self.props.LayoutOrder,
                Position = self.props.Position,
                Size = UDim2.new(self.props.width.Scale, self.props.width.Offset, 0, 36),
            }
            v2[Roact.Ref] = self.rootButtonRef
            v2[Roact.Event.InputBegan] = self.onInputBegan
            v2.Selectable = false
            local v3 = {FocusHandler = self:renderFocusHandler()}
            v3.Gutter = Roact.createElement(
                AssetImage.Label,
                {
                    BackgroundTransparency = 1,
                    imageKey = "SliderCircle",
                    AnchorPoint = Vector2.new(0.5, 0.5),
                    ImageColor3 = a1.Theme.UIMuted.Color,
                    ImageTransparency = a1.Theme.UIMuted.Transparency,
                    Position = UDim2.new(0.5, 0, 0.5, 0),
                    Size = UDim2.new(1, 0, 0, 4),
                },
                {
                    FilledGutter = Roact.createElement(
                        AssetImage.Label,
                        {
                            BackgroundTransparency = 1,
                            imageKey = "SliderCircle",
                            AnchorPoint = Vector2.new(0.5, 0.5),
                            ImageColor3 = a1.Theme.ContextualPrimaryDefault.Color,
                            ImageTransparency = divideTransparency(a1.Theme.ContextualPrimaryDefault.Transparency, if not self.props.disabled then 1 else 2),
                            Position = UDim2.new(u14, 0, 0.5, 0),
                            Size = UDim2.new(u13, 0, 1, 0),
                        }
                    ),
                }
            )
            local createElement_4 = Roact.createElement
            local v4 = {
                BackgroundTransparency = 1,
                ZIndex = 4,
                Selectable = false,
                Size = UDim2.new(1, -12, 1, 0),
                AnchorPoint = Vector2.new(0.5, 0.5),
                Position = UDim2.new(0.5, 0, 0.5, 0),
            }
            local v5 = {}
            local createElement_5 = Roact.createElement
            local Button = AssetImage.Button
            local v6 = {
                AnchorPoint = Vector2.new(0.5, 0.5),
                BackgroundTransparency = 1,
                imageKey = "SliderButton",
                Position = UDim2.new(u10, 0, 0.5, 0),
                Size = UDim2.new(0, 42, 0, 42),
            }
            v6.ImageTransparency = if not self.props.disabled then 0 else 0.5
            v6.ZIndex = 2
            v6.SelectionImageObject = a2(entryMode and CursorType.SelectedKnob or CursorType.UnselectedKnob)

            v6[Roact.Event.Activated] = function(a1, a2) -- Line: 288; upvalues: self (upval)
                if a2.KeyCode == Enum.KeyCode.ButtonA then
                    self:setState({entryMode = not self.state.entryMode})
                end
            end

            v6[Roact.Event.InputBegan] = function(a1, a2) -- Line: 295; upvalues: self (upval)
                if self.props.disabled then
                    return
                end

                if a2.UserInputType == Enum.UserInputType.MouseMovement then
                    self:setState({hovering = true})
                    return
                end

                self.onInputBegan(a1, a2)
            end

            v6[Roact.Event.InputEnded] = function(a1, a2) -- Line: 308; upvalues: self (upval)
                if self.props.disabled then
                    return
                end

                if a2.UserInputType == Enum.UserInputType.MouseMovement then
                    self:setState({hovering = false})
                end
            end

            v6[Roact.Ref] = self.props.sliderDotRef
            v6[Roact.Event.SelectionLost] = self.props.onSelectionLost
            v6[Roact.Event.SelectionGained] = self.props.onSelectionGained
            v6.NextSelectionRight = self.props.NextSelectionRight
            v5.Dot = createElement_5(Button, v6)
            local createElement_6 = Roact.createElement
            local Label_3 = AssetImage.Label
            v6 = {
                AnchorPoint = Vector2.new(0.5, 0.5),
                BackgroundTransparency = 1,
                imageKey = "SliderHover",
                Position = UDim2.new(u10, 0, 0.5, 0),
                Size = UDim2.new(0, 0, 0, 0),
            }
            v6[Roact.Ref] = self.hoverRef
            v5.HoverOverlay = createElement_6(Label_3, v6)
            v3.DotTrack = createElement_4("Frame", v4, v5)

            return createElement(v1, v2, v3)
        end
    )
end

function v1.render(a1) -- Line: 337; upvalues: withCursorMigration (val)
    return withCursorMigration(function(a1_2) -- Line: 338; upvalues: a1 (val)
        return a1:renderWithSelectionCursor(a1_2)
    end)
end

function v1.didMount(a1) -- Line: 343
    local current = a1.rootButtonRef.current
    local u3 = nil
    u3 = (current.AncestryChanged:Connect(function() -- Line: 351; upvalues: current (val), u3 (ref), a1 (val)
        if not current:IsDescendantOf(game) then
            return
        end

        u3:Disconnect()

        a1.canUseUserInputService = current:FindFirstAncestorWhichIsA("PluginGui") == nil
    end))

    a1.hoverMotor:start()
end

function v1.didUpdate(a1) -- Line: 366; upvalues: Otter (val), u84 (val)
    if a1.props.disabled then
        a1:stopListeningForDrag()
    end

    local v1 = 0

    if not a1.props.disabled then
        if a1.state.dragging or a1.state.hovering then
            v1 = 42
        end
    end

    a1.hoverMotor:setGoal((Otter.spring(v1, u84)))
end

function v1.willUnmount(a1) -- Line: 379
    a1.hoverMotor:stop()
    a1:disconnectDragEvents()
end

function v1:startListeningForDrag() -- Line: 384; upvalues: UserInputService (val)
    local current = self.rootButtonRef.current

    if current == nil or self.state.dragging then
        return
    end

    if not self.canUseUserInputService then
        local v1 = current:FindFirstAncestorWhichIsA("PluginGui")
        local ImageButton = Instance.new("ImageButton")
        ImageButton.BackgroundTransparency = 1
        ImageButton.Image = ""
        ImageButton.Name = "SliderPluginGuiInputCapturer"
        ImageButton.Size = UDim2.new(1, 0, 1, 0)
        ImageButton.ZIndex = 100000
        self.moveConnection = ImageButton.MouseMoved:Connect(function(a1) -- Line: 454; upvalues: self (val)
            self:processDrag(a1)
        end)
        self.releaseConnection = ImageButton.MouseButton1Up:Connect(function(a1) -- Line: 458; upvalues: self (val)
            self:stopListeningForDrag()
            self:processDrag(a1)
        end)
        self.focusLostConnection = ImageButton.MouseLeave:Connect(function(a1) -- Line: 463; upvalues: self (val)
            self:stopListeningForDrag()
            self:processDrag(a1)
        end)
        ImageButton.Parent = v1
        self.inputCapturerButton = ImageButton
    else
        self.moveConnection = UserInputService.InputChanged:Connect(function(a1) -- Line: 397; upvalues: self (val)
            if not self.state.dragging then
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
        end)
        self.releaseConnection = UserInputService.InputEnded:Connect(function(a1) -- Line: 419; upvalues: self (val)
            local UserInputType = a1.UserInputType

            if UserInputType ~= Enum.UserInputType.MouseButton1
                and UserInputType ~= Enum.UserInputType.Touch then
                return
            end

            self:stopListeningForDrag()
            self:processDrag(a1.Position.X)
        end)
        self.focusLostConnection = UserInputService.WindowFocusReleased:Connect(function()
            -- Line: 434
            -- upvalues: self (val)
            self:stopListeningForDrag()
        end)
    end

    self:setState({dragging = true})
end

function v1:processDrag(a2) -- Line: 477
    local current = self.rootButtonRef.current

    if current == nil then
        return
    end

    local min = self.props.min
    local max = self.props.max
    local stepInterval = self.props.stepInterval
    local X = current.AbsoluteSize.X
    local v1 = math.floor(((math.clamp(a2 - current.AbsolutePosition.X, 0, X)) / X * (max - min) + min) / stepInterval + 0.5)
        * stepInterval

    if v1 ~= self.props.value then
        self.props.valueChanged(v1)
    end
end

function v1:disconnectDragEvents() -- Line: 500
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
end

function v1:stopListeningForDrag() -- Line: 522
    if not self.state.dragging then
        return
    end

    self:disconnectDragEvents()
    self:setState({dragging = false})
end

function v1:processGamepadInput(a2, a3) -- Line: 534
    local v1 = math.max(math.min(self.props.value + self.props.stepInterval * a2 * a3, self.props.max), self.props.min)

    if v1 ~= self.props.value then
        self.props.valueChanged(v1)
    end
end

function v1:onMoveStep(a2, a3) -- Line: 545
    local v1, v2, v3
    local Position = a3[Enum.KeyCode.Thumbstick1].Position
    local v4 = 0.2 < Position.Magnitude
    local v5 = 0
    self.totalMoveTime = self.totalMoveTime + a2

    if not v4 then
        v2 = (if a3[Enum.KeyCode.DPadLeft].UserInputState
            ~= Enum.UserInputState.Begin then
            0
        else
            -1)
            + (if a3[Enum.KeyCode.DPadRight].UserInputState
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
        local v6 = a2 - math.max(v1 - self.totalMoveTime - a2, 0)
            + self.unhandledTime
        self.unhandledTime = v6 - (math.floor(v3 * v6)) / v3
    end

    if v5 > 0 then
        self:processGamepadInput(v2, v5)
    end
end

function v1.getDerivedStateFromProps(a1) -- Line: 595
    if not a1.isMenuOpen then
        return {entryMode = false}
    end

    return nil
end

return v1