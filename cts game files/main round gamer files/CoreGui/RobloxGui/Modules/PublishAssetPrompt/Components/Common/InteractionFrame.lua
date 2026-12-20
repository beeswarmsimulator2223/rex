-- Script path: game:GetService("CoreGui").RobloxGui.Modules.PublishAssetPrompt.Components.Common.InteractionFrame
-- Decompile time: 11.18 ms

local CorePackages = game:GetService("CorePackages")
local RunService = game:GetService("RunService")
local UserInputService = game:GetService("UserInputService")
local Cryo = require(CorePackages.Packages.Cryo)
local Roact = require(CorePackages.Packages.Roact)
local t = require(CorePackages.Packages.t)

local function splitInputType(a1) -- Line: 15
    local v1 = a1.UserInputType == Enum.UserInputType.Touch
    local v2 = a1.UserInputType == Enum.UserInputType.MouseButton1
    local v3 = a1.UserInputType == Enum.UserInputType.MouseButton2

    return v1, v2 or v3, v2, v3
end

local v1 = Roact.PureComponent:extend("InteractionFrame")
v1.defaultProps = {Visible = true}
v1.validateProps = t.interface({
    panByPixels = t.callback,
    rotateByPixels = t.callback,
    setAngularVelocityByPixels = t.callback,
    zoomToPoint = t.callback,
    doubleTap = t.optional(t.callback),
    Size = t.optional(t.UDim2),
    Position = t.optional(t.UDim2),
    Visible = t.optional(t.boolean),
    ZIndex = t.optional(t.number),
})

function v1:disconnectEvents() -- Line: 43
    self.inputChangedConnection:Disconnect()
    self.inputEndedConnection:Disconnect()
    self.renderSteppedConnection:Disconnect()

    self.inputChangedConnection = nil
    self.inputEndedConnection = nil
    self.renderSteppedConnection = nil
end

function v1:getActiveInput(a2) -- Line: 52
    local v1 = a2.UserInputType == Enum.UserInputType.Touch
    local v2 = a2.UserInputType == Enum.UserInputType.MouseButton1
    local v3 = a2.UserInputType == Enum.UserInputType.MouseButton2
    local v4 = v1
    v2 = a2.UserInputType == Enum.UserInputType.MouseMovement or v2 or v3

    if not v2 and not v4 then
        return
    end

    v3 = nil

    if v2 then
        return self.activeMouseInput
    end

    if v4 then
        v3 = self.activeTouchInputs[a2]
    end

    return v3
end

function v1:removeActivePointerInput(a2, a3) -- Line: 71; upvalues: UserInputService (val)
    if not a3 then
        self.activeTouchInputs[a2] = nil
        self.numActiveTouchInputs = self.numActiveTouchInputs - 1
        self.numActiveInputs = self.numActiveInputs - 1

        if self.numActiveInputs == 0 then
            self:disconnectEvents()
        end

        return
    end

    local v1 = UserInputService:IsMouseButtonPressed(Enum.UserInputType.MouseButton1)
        or UserInputService:IsMouseButtonPressed(Enum.UserInputType.MouseButton2)

    if v1 then
        return
    end

    self.activeMouseInput = nil
    self.numActiveInputs = self.numActiveInputs - 1

    if self.numActiveInputs == 0 then
        self:disconnectEvents()
    end
end

function v1:handleDoubleTap(a2, a3) -- Line: 94
    if self.lastPrimaryPointerInputBeganPosition then
        local v1 = self.lastPrimaryPointerInputBeganPosition - a2.Position
        local v2 = a3 - self.lastPrimaryPointerInputBeganTime

        if self.props.doubleTap and v1.Magnitude < 30 and v2 < 0.25 then
            self.props.doubleTap()
        end
    end

    self.lastPrimaryPointerInputBeganPosition = a2.Position
    self.lastPrimaryPointerInputBeganTime = a3
end

function v1:addActivePointerInput(a2, a3, a4)
    -- Line: 112
    -- upvalues: Cryo (val), UserInputService (val), RunService (val)
    if self:getActiveInput(a2) then
        return
    end

    local v1 = {lastPosition = a2.Position, lastTime = a4}

    if not a3 then
        local v2 = {lastDeltaTime = 0, lastDeltaPosition = Vector3.new(0, 0, 0)}
        self.activeTouchInputs[a2] = (Cryo.Dictionary.join(v1, v2))
        self.numActiveTouchInputs = self.numActiveTouchInputs + 1
    else
        self.activeMouseInput = v1
    end

    self.numActiveInputs = self.numActiveInputs + 1

    if self.numActiveInputs == 1 then
        self.props.setAngularVelocityByPixels(0)

        self.inputChangedConnection = UserInputService.InputChanged:Connect(self.onInputChanged)
        self.inputEndedConnection = UserInputService.InputEnded:Connect(self.onInputEnded)
        self.renderSteppedConnection = RunService.RenderStepped:Connect(self.setInputNotChanged)
    end
end

function v1.init(a1) -- Line: 141; upvalues: UserInputService (val)
    a1.inputChangedConnection = nil
    a1.inputEndedConnection = nil
    a1.lastPinchDistance = 1
    a1.lastPanTime = 0
    a1.lastPrimaryPointerInputBeganTime = 0
    a1.lastPrimaryPointerInputBeganPosition = nil
    a1.activeTouchInputs = {}
    a1.numActiveTouchInputs = 0
    a1.activeMouseInput = nil
    a1.numActiveInputs = 0

    function a1.handleScroll(a1_2, a2) -- Line: 156; upvalues: a1 (val), UserInputService (upval)
        if a2.UserInputType == Enum.UserInputType.MouseWheel then
            a1.props.zoomToPoint(-a2.Position.Z, UserInputService:GetMouseLocation())
        end
    end

    function a1.setInputNotChanged(a1_2) -- Line: 163; upvalues: a1 (val)
        for i, j in a1.activeTouchInputs do
            j.changedThisFrame = false
        end
    end

    function a1.onInputChanged(a1_2, a2) -- Line: 169; upvalues: a1 (val), UserInputService (upval)
        local v1 = a1_2.UserInputType == Enum.UserInputType.MouseMovement
        local v2 = a1_2.UserInputType == Enum.UserInputType.Touch

        if not v1 and not v2 then
            return
        end

        local v3 = a1:getActiveInput(a1_2)

        if not v3 then
            return
        end

        local v4 = tick()
        local v5 = v4 - v3.lastTime
        local v6 = a1_2.Position - v3.lastPosition
        local v7 = (Vector2.new(v6.X, v6.Y)) * Vector2.new(-1, 1)
        local v8 = UserInputService:IsMouseButtonPressed(Enum.UserInputType.MouseButton1)
        local v9 = UserInputService:IsMouseButtonPressed(Enum.UserInputType.MouseButton2)
        local v10 = 0.1 < v4 - a1.lastPanTime

        if not v1 then
            if v2 and a1.numActiveTouchInputs == 1 and v10 then
                a1.props.rotateByPixels(-v7)
            end
        elseif v8 then
            if v10 then
                a1.props.rotateByPixels(-v7)
            end
        elseif v2 and a1.numActiveTouchInputs == 1 and v10 then
            a1.props.rotateByPixels(-v7)
        end

        if not v1 then
            if v2 and a1.numActiveTouchInputs == 2 then
                a1.props.panByPixels(v7 / a1.numActiveInputs)

                a1.lastPanTime = v4
            end
        elseif v9 or v2 and a1.numActiveTouchInputs == 2 then
            a1.props.panByPixels(v7 / a1.numActiveInputs)

            a1.lastPanTime = v4
        end

        v3.lastPosition = a1_2.Position
        v3.lastTime = v4

        if v2 then
            if v3.changedThisFrame then
                v3.lastDeltaPosition = v6 + v3.lastDeltaPosition
                v3.lastDeltaTime = v5 + v3.lastDeltaTime

                return
            end

            v3.lastDeltaPosition = v6
            v3.lastDeltaTime = v5
            v3.changedThisFrame = true
        end
    end

    function a1.onInputEnded(a1_2, a2) -- Line: 221; upvalues: a1 (val)
        local lastDeltaPosition, lastDeltaTime
        local v1 = a1_2.UserInputType == Enum.UserInputType.Touch
        local v2 = a1_2.UserInputType == Enum.UserInputType.MouseButton1
        local v3 = a1_2.UserInputType == Enum.UserInputType.MouseButton2
        local v4 = v1
        local v5 = v2 or v3
        local v6 = v2

        if not v4 and not v5 then
            return
        end

        v2 = a1:getActiveInput(a1_2)

        if not v2 then
            return
        end

        v3 = tick()
        local v7 = v3 - a1.lastPanTime
        local changedThisFrame = v4 and v2.changedThisFrame
        local v8 = false

        if a1.numActiveInputs == 1 then
            v8 = v7 > 0.1
        end

        if changedThisFrame then
            if v8 then
                if not v6 then
                    lastDeltaPosition = v2.lastDeltaPosition
                    lastDeltaTime = v2.lastDeltaTime
                else
                    lastDeltaPosition = a1_2.Position - v2.lastPosition
                    lastDeltaTime = v3 - v2.lastTime
                end

                a1.props.setAngularVelocityByPixels(lastDeltaPosition.X / lastDeltaTime)
            end
        elseif v6 and v8 then
            if not v6 then
                lastDeltaPosition = v2.lastDeltaPosition
                lastDeltaTime = v2.lastDeltaTime
            else
                lastDeltaPosition = a1_2.Position - v2.lastPosition
                lastDeltaTime = v3 - v2.lastTime
            end

            a1.props.setAngularVelocityByPixels(lastDeltaPosition.X / lastDeltaTime)
        end

        a1:removeActivePointerInput(a1_2, v5)
    end

    function a1.onInputBegan(a1_2, a2) -- Line: 259; upvalues: a1 (val)
        a1.handleScroll(a1_2, a2)

        local v1 = a2.UserInputType == Enum.UserInputType.Touch
        local v2 = a2.UserInputType == Enum.UserInputType.MouseButton1
        local v3 = a2.UserInputType == Enum.UserInputType.MouseButton2
        local v4 = v1
        local v5 = v2 or v3

        if not v4 and not v5 then
            return
        end

        v3 = tick()

        if v4 or v2 then
            a1:handleDoubleTap(a2, v3)
        end

        a1:addActivePointerInput(a2, v5, v3)
    end

    function a1.onTouchPinch(a1_2, a2, a3, a4, a5) -- Line: 279; upvalues: a1 (val)
        if a2[2] == nil then
            return
        end

        if a5 == Enum.UserInputState.Begin then
            a1.lastPinchDistance = (a2[1] - a2[2]).Magnitude
            return
        end

        local Magnitude = (a2[1] - a2[2]).Magnitude
        local v1 = Magnitude - a1.lastPinchDistance
        a1.lastPinchDistance = Magnitude

        a1.props.zoomToPoint(v1 * -0.05, (a2[1] + a2[2]) / 2)
    end
end

function v1.willUnmount(a1) -- Line: 296
    if a1.inputChangedConnection then
        a1:disconnectEvents()
    end
end

function v1.render(a1) -- Line: 302; upvalues: Roact (val)
    local Visible = a1.props.Visible
    local Size = a1.props.Size or UDim2.new(1, 0, 1, 0)
    local Position = a1.props.Position
    local ZIndex = a1.props.ZIndex
    local createElement = Roact.createElement
    local v1 = {
        BackgroundTransparency = 1,
        Size = Size,
        Position = Position,
        ZIndex = ZIndex,
        Visible = Visible,
        Active = true,
    }
    v1[Roact.Event.InputBegan] = a1.onInputBegan
    v1[Roact.Event.InputChanged] = a1.handleScroll
    v1[Roact.Event.TouchPinch] = a1.onTouchPinch

    return createElement("Frame", v1, a1.props[Roact.Children])
end

return v1