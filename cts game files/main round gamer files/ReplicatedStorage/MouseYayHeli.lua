-- Script path: game:GetService("ReplicatedStorage").MouseYayHeli
-- Decompile time: 47.11 ms

local UserInputService = game:GetService("UserInputService")
local RunService = game:GetService("RunService")
local u10 = {}
u10.__index = u10

function u10.new(a1) -- Line: 25; upvalues: u10 (val); types: a1: table
    local v1 = setmetatable(
        {},
        u10
    )
    v1.aircraft = a1.aircraft
    v1.avionics = a1.avionics
    v1.camPart = a1.camPart
    v1.CONFIG = a1.CONFIG
    v1.hoverMode = a1.hoverMode
    local camera = a1.camera or workspace.CurrentCamera
    v1.camera = camera
    local cameraOffset = a1.cameraOffset
        or v1.CONFIG and v1.CONFIG.CAMERA_OFFSET or Vector3.new(46, 46, 46)
    v1.cameraOffset = cameraOffset
    local cameraSmoothSpeed = a1.cameraSmoothSpeed
        or v1.CONFIG and v1.CONFIG.CAMERA_SMOOTH_SPEED or 5
    v1.cameraSmoothSpeed = cameraSmoothSpeed
    v1.aimDistance = a1.aimDistance or 5000
    local mouseSensitivity = a1.mouseSensitivity
        or v1.CONFIG and v1.CONFIG.MOUSE_SENSITIVITY or 1
    v1.mouseSensitivity = mouseSensitivity
    local freeLookKey = a1.freeLookKey or Enum.KeyCode.C
    v1.freeLookKey = freeLookKey
    local cockpitViewKey = a1.cockpitViewKey or Enum.KeyCode.V
    v1.cockpitViewKey = cockpitViewKey
    local cockpitViewFOV = a1.cockpitViewFOV
        or v1.CONFIG and v1.CONFIG.COCKPIT_VIEW_FOV or 90
    v1.cockpitViewFOV = cockpitViewFOV
    local autoLevelStrength = a1.autoLevelStrength
        or v1.CONFIG and v1.CONFIG.AUTO_LEVEL_STRENGTH or 1
    v1.autoLevelStrength = autoLevelStrength
    v1.crosshairYOffset = a1.crosshairYOffset or 0
    local normalFOV = a1.normalFOV or v1.CONFIG and v1.CONFIG.NORMAL_FOV or 70
    v1.normalFOV = normalFOV
    local zoomFOV = a1.zoomFOV or v1.CONFIG and v1.CONFIG.ZOOM_FOV or 20
    v1.zoomFOV = zoomFOV
    local zoomSpeed = a1.zoomSpeed or v1.CONFIG and v1.CONFIG.ZOOM_SPEED or 8
    v1.zoomSpeed = zoomSpeed
    v1._currentFOV = v1.normalFOV
    v1._targetFOV = v1.normalFOV
    v1._isZoomed = false
    v1._isCockpitView = false
    v1._mouseAimCF = CFrame.new()
    v1._cameraRigCF = CFrame.new()
    v1._isFreeLook = false
    v1._frozenDirection = Vector3.new(0, 0, -1)
    v1._connections = {}
    v1._crosshairGui = nil
    v1._mouseAimFrame = nil
    v1._boresightFrame = nil
    v1._velocityVectorFrame = nil
    v1._manualPitchInput = 0
    v1._manualRollInput = 0
    v1._manualYawInput = 0
    v1._collective = 0
    v1._collectiveRate = 0.5

    return v1
end

local function dampCFrame(a1, a2, a3, a4) -- Line: 78; types: a1: userdata, a2: userdata, a3: number, a4: number
    return a1:Lerp(a2, 1 - (math.exp(-a3 * a4)))
end

local function dampNumber(a1, a2, a3, a4) -- Line: 82; types: a1: number, a2: number, a3: number, a4: number
    return a1 + (a2 - a1) * (1 - math.exp(-a3 * a4))
end

local function getBankAngle(a1) -- Line: 86; types: a1: userdata
    local RightVector = a1.RightVector
    return (math.atan2(RightVector.Y, (math.sqrt(RightVector.X ^ 2 + RightVector.Z ^ 2))))
end

local function applyCurve(a1, a2) -- Line: 91; types: a1: number, a2: number
    return math.sign(a1) * math.abs(a1) ^ a2
end

function u10:_createCrosshairs() -- Line: 96
    local PlayerGui = game.Players.LocalPlayer:WaitForChild("PlayerGui")
    local ScreenGui = Instance.new("ScreenGui")
    ScreenGui.Name = "FlightCrosshairs"
    ScreenGui.ResetOnSpawn = false
    ScreenGui.IgnoreGuiInset = true
    ScreenGui.Parent = PlayerGui
    local v1 = Instance.new("Frame")
    v1.Name = "MouseAim"
    v1.Size = UDim2.new(0, 30, 0, 30)
    v1.AnchorPoint = Vector2.new(0.5, 0.5)
    v1.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
    v1.BackgroundTransparency = 1
    v1.BorderSizePixel = 0
    v1.Parent = ScreenGui
    local UICorner = Instance.new("UICorner")
    UICorner.CornerRadius = UDim.new(1, 0)
    UICorner.Parent = v1
    local UIStroke = Instance.new("UIStroke")
    UIStroke.Color = Color3.fromRGB(255, 255, 255)
    UIStroke.Thickness = 2
    UIStroke.Parent = v1
    local Frame = Instance.new("Frame")
    Frame.Name = "Boresight"
    Frame.Size = UDim2.new(0, 8, 0, 8)
    Frame.AnchorPoint = Vector2.new(0.5, 0.5)
    Frame.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
    Frame.BorderSizePixel = 0
    Frame.Parent = ScreenGui
    local UICorner_2 = Instance.new("UICorner")
    UICorner_2.CornerRadius = UDim.new(1, 0)
    UICorner_2.Parent = Frame
    local Frame_2 = Instance.new("Frame")
    Frame_2.Name = "VelocityVector"
    Frame_2.Size = UDim2.new(0, 10, 0, 10)
    Frame_2.AnchorPoint = Vector2.new(0.5, 0.5)
    Frame_2.BackgroundColor3 = Color3.fromRGB(0, 255, 0)
    Frame_2.BackgroundTransparency = 1
    Frame_2.BorderSizePixel = 0
    Frame_2.Parent = ScreenGui
    local UICorner_3 = Instance.new("UICorner")
    UICorner_3.CornerRadius = UDim.new(1, 0)
    UICorner_3.Parent = Frame_2
    local UIStroke_2 = Instance.new("UIStroke")
    UIStroke_2.Color = Color3.fromRGB(0, 255, 0)
    UIStroke_2.Thickness = 2
    UIStroke_2.Parent = Frame_2
    self._crosshairGui = ScreenGui
    self._mouseAimFrame = v1
    self._boresightFrame = Frame
    self._velocityVectorFrame = Frame_2
end

function u10:_updateCrosshairs() -- Line: 159
    if self._crosshairGui and self.camera and _G.freecam ~= false then
        local v1, v2 = self.camera:WorldToViewportPoint((self:GetMouseAimPos()))

        if not v2 then
            self._mouseAimFrame.Visible = false
        else
            self._mouseAimFrame.Position = UDim2.new(0, v1.X, 0, v1.Y)
            self._mouseAimFrame.Visible = true
        end

        local v3, v4 = self.camera:WorldToViewportPoint((self:GetBoresightPos()))

        if not v4 then
            self._boresightFrame.Visible = false
        else
            self._boresightFrame.Position = UDim2.new(0, v3.X, 0, v3.Y)
            self._boresightFrame.Visible = true
        end

        local showSpeed = true

        if self.avionics then
            showSpeed = self.avionics:GetGUICapabilities().showSpeed
        end

        if not showSpeed then
            self._velocityVectorFrame.Visible = false
            return
        end

        local v5, v6 = self.camera:WorldToViewportPoint((self:GetVelocityVectorPos()))

        if not v6 then
            self._velocityVectorFrame.Visible = false
            return
        end

        self._velocityVectorFrame.Position = UDim2.new(0, v5.X, 0, v5.Y)
        self._velocityVectorFrame.Visible = true

        return
    end

    if self._mouseAimFrame then
        self._mouseAimFrame.Visible = false
        self._boresightFrame.Visible = false
        self._velocityVectorFrame.Visible = false
    end
end

function u10:_destroyCrosshairs() -- Line: 210
    if self._crosshairGui then
        self._crosshairGui:Destroy()

        self._crosshairGui = nil
        self._mouseAimFrame = nil
        self._boresightFrame = nil
        self._velocityVectorFrame = nil
    end
end

function u10:_updateZoom(a2) -- Line: 220; types: self: table, a2: number
    if not self.camera then
        return
    end

    local _currentFOV = self._currentFOV
    self._currentFOV = _currentFOV
        + (self._targetFOV - _currentFOV) * (1 - math.exp(-self.zoomSpeed * a2))
    self.camera.FieldOfView = self._currentFOV
end

function u10:_updateCameraMode() -- Line: 226
    if not self.camera then
        return
    end

    if self._isCockpitView and self.camPart then
        local v1
        local CFrame_2 = self.camPart.CFrame
        _, _, v1 = (self.aircraft.CFrame:Inverse() * CFrame_2):ToOrientation()
        local v2 = CFrame.fromEulerAnglesYXZ(0, 0, v1)
        self.camera.CFrame = CFrame.new(self.camPart.Position) * v2
            * self._cameraRigCF.Rotation

        return
    end

    self:_updateCameraPosition()
end

function u10:_rotateRig(a2) -- Line: 241; upvalues: UserInputService (val); types: self: table, a2: number
    if not self.camera then
        return
    end

    local MouseDelta = UserInputService:GetMouseDelta()
    local v1 = -MouseDelta.X * self.mouseSensitivity
    local v2 = CFrame.fromAxisAngle(self._cameraRigCF.RightVector, (math.rad(-MouseDelta.Y * self.mouseSensitivity)))
    self._mouseAimCF = CFrame.fromAxisAngle(self._cameraRigCF.UpVector, (math.rad(v1)))
        * v2
        * self._mouseAimCF
    local UpVector = if not (0.9 < (math.abs(self._mouseAimCF.LookVector.Y))) then
        Vector3.new(0, 1, 0)
    else
        self._cameraRigCF.UpVector
    self._cameraRigCF = self._cameraRigCF:Lerp(CFrame.lookAt(Vector3.new(0, 0, 0), self._mouseAimCF.LookVector, UpVector), 1 - (math.exp(-self.cameraSmoothSpeed * a2)))
end

function u10:_getOffsetAimDirection() -- Line: 261
    local Y = self.camera.ViewportSize.Y
    local v1 = math.rad(self._currentFOV)
    local v2 = self.crosshairYOffset / Y * v1
    local LookVector = self._mouseAimCF.LookVector

    return CFrame.fromAxisAngle(self._mouseAimCF.RightVector, -v2):VectorToWorldSpace(LookVector).Unit
end

function u10:_updateCameraPosition() -- Line: 272
    if self.aircraft and self.camera then
        local Position = self.aircraft.Position
        local v1 = self._cameraRigCF:VectorToWorldSpace(self.cameraOffset)
        self.camera.CFrame = self._cameraRigCF + Position + v1
    end
end

function u10:GetMouseAimPos() -- Line: 279
    if not self.aircraft then
        return (Vector3.new(0, 0, 0))
    end

    if self._isFreeLook then
        return self.aircraft.Position + self._frozenDirection * self.aimDistance
    end

    return self.aircraft.Position + (self:_getOffsetAimDirection()) * self.aimDistance
end

function u10:GetBoresightPos() -- Line: 290
    if not self.aircraft then
        return (Vector3.new(0, 0, 0))
    end

    return self.aircraft.Position
        + self.aircraft.CFrame.LookVector * self.aimDistance
end

function u10:GetVelocityVectorPos() -- Line: 295
    if not self.aircraft then
        return (Vector3.new(0, 0, 0))
    end

    local AssemblyLinearVelocity = self.aircraft.AssemblyLinearVelocity

    if AssemblyLinearVelocity.Magnitude < 0.1 then
        return self.aircraft.Position
            + self.aircraft.CFrame.LookVector * self.aimDistance
    end

    return self.aircraft.Position + AssemblyLinearVelocity.Unit * self.aimDistance
end

function u10:_updateCollective(a2) -- Line: 304; upvalues: UserInputService (val); types: self: table, a2: number
    if _G.freecam == false then
        return
    end

    if self.hoverMode and self.hoverMode:IsEnabled() then
        return
    end

    local v1 = UserInputService:IsKeyDown(Enum.KeyCode.LeftShift)
    local v2 = UserInputService:IsKeyDown(Enum.KeyCode.LeftControl)

    if v1 then
        self._collective = math.min(1, self._collective + self._collectiveRate * a2)
        return
    end

    if v2 then
        self._collective = math.max(0, self._collective - self._collectiveRate * a2)
    end
end

function u10.GetCollective(a1) -- Line: 318
    return a1._collective
end

function u10.GetControlInput(a1, a2) -- Line: 322; upvalues: UserInputService (val)
    if a1.aircraft and _G.freecam ~= false then
        local v1 = a2 or 0.016666666666666666
        local v2 = a1.aircraft.CFrame:VectorToObjectSpace(((a1:GetMouseAimPos()) - a1.aircraft.Position).Unit)
        local GAIN_MULT = a1.CONFIG and a1.CONFIG.GAIN_MULT or 1
        local BASE_PITCH_GAIN = a1.CONFIG and a1.CONFIG.BASE_PITCH_GAIN or 2
        local BASE_ROLL_GAIN = a1.CONFIG and a1.CONFIG.BASE_ROLL_GAIN or 1
        local BASE_YAW_GAIN = a1.CONFIG and a1.CONFIG.BASE_YAW_GAIN or 1
        local MOUSE_PITCH_GAIN_MULTIPLIER = a1.CONFIG and a1.CONFIG.MOUSE_PITCH_GAIN_MULTIPLIER
            or 1
        local MOUSE_ROLL_GAIN_MULTIPLIER = a1.CONFIG and a1.CONFIG.MOUSE_ROLL_GAIN_MULTIPLIER
            or 1
        local MOUSE_YAW_GAIN_MULTIPLIER = a1.CONFIG and a1.CONFIG.MOUSE_YAW_GAIN_MULTIPLIER or 1
        local MANUAL_PITCH_GAIN = a1.CONFIG and a1.CONFIG.MANUAL_PITCH_GAIN or 2
        local MANUAL_ROLL_GAIN = a1.CONFIG and a1.CONFIG.MANUAL_ROLL_GAIN or 1
        local MANUAL_YAW_GAIN = a1.CONFIG and a1.CONFIG.MANUAL_YAW_GAIN or 1
        local PITCH_CLAMP = a1.CONFIG and a1.CONFIG.PITCH_CLAMP or 1
        local ROLL_CLAMP = a1.CONFIG and a1.CONFIG.ROLL_CLAMP or 1
        local YAW_CLAMP = a1.CONFIG and a1.CONFIG.YAW_CLAMP or 1
        local MANUAL_RAMP_UP_SPEED = a1.CONFIG and a1.CONFIG.MANUAL_RAMP_UP_SPEED or 6
        local MANUAL_RAMP_DOWN_SPEED = a1.CONFIG and a1.CONFIG.MANUAL_RAMP_DOWN_SPEED or 100
        local MOUSE_CURVE = a1.CONFIG and a1.CONFIG.MOUSE_CURVE or 0.6
        local v3 = math.abs((a1.aircraft.CFrame:VectorToObjectSpace(a1.aircraft.AssemblyLinearVelocity)).Z)
            / 3.57
            * 1.94384
        local v4 = math.clamp(v3 / 10, 0, 1)
        local v5 = 1

        if v3 < 10 then
            v5 = (1 - v3 / 10) * 0.5 + 1
        end

        local v6 = math.exp(-((math.acos((math.clamp(v2.Z, -1, 1)))) / 3.141592653589793) * 1.2)
        local v7 = BASE_PITCH_GAIN * GAIN_MULT * v6 * MOUSE_PITCH_GAIN_MULTIPLIER
        local v8 = BASE_ROLL_GAIN * GAIN_MULT * v6 * MOUSE_ROLL_GAIN_MULTIPLIER
        local v9 = BASE_YAW_GAIN * GAIN_MULT * v6 * MOUSE_YAW_GAIN_MULTIPLIER
        local RightVector = a1.aircraft.CFrame.RightVector
        v6 = math.atan2(RightVector.Y, (math.sqrt(RightVector.X ^ 2 + RightVector.Z ^ 2)))
        local Y_2 = v2.Y
        local v10 = (math.sign(Y_2)) * math.abs(Y_2) ^ MOUSE_CURVE
        local v11 = -v2.X
        local v12 = (math.sign(v11)) * math.abs(v11) ^ MOUSE_CURVE
        local v13 = -v2.X
        v11 = (math.sign(v13)) * math.abs(v13) ^ MOUSE_CURVE
        local v14 = v12 * v8 * v4 * v5
        v4 = v10 * v7 * v5
        v7 = v11 * v9 * v5
        v11 = v4
        v5 = v14
        v4 = v7

        if v3 > 20 then
            v14 = 1 - math.clamp((v3 - 20) / 200, 0, 1) * 0.05
            v11 = v11 * v14
            v5 = v5 * v14
            v4 = v4 * v14
        end

        if (math.abs(v2.X)) < 0.3 and v3 > 10 then
            v8 = a1.autoLevelStrength * (math.clamp((v3 - 10) / 100, 0, 1) * 0.5 + 1)
            v12 = math.abs(v6) * 2 + 1
            v5 = v5 + math.clamp(-v6 * v8 * v12, -1, 1)
        end

        v6 = 0
        v3 = 0
        v9 = 0

        if UserInputService:IsKeyDown(Enum.KeyCode.W) then
            v6 = -MANUAL_PITCH_GAIN
        elseif UserInputService:IsKeyDown(Enum.KeyCode.S) then
            v6 = MANUAL_PITCH_GAIN
        end

        if UserInputService:IsKeyDown(Enum.KeyCode.A) then
            v3 = MANUAL_ROLL_GAIN
        elseif UserInputService:IsKeyDown(Enum.KeyCode.D) then
            v3 = -MANUAL_ROLL_GAIN
        end

        if UserInputService:IsKeyDown(Enum.KeyCode.Q) then
            v9 = MANUAL_YAW_GAIN
        elseif UserInputService:IsKeyDown(Enum.KeyCode.E) then
            v9 = -MANUAL_YAW_GAIN
        end

        v13 = math.abs(v6)
        local v15 = math.abs(a1._manualPitchInput) < v13 and MANUAL_RAMP_UP_SPEED
            or MANUAL_RAMP_DOWN_SPEED
        v13 = math.abs(v3)
        local v16 = math.abs(a1._manualRollInput) < v13 and MANUAL_RAMP_UP_SPEED
            or MANUAL_RAMP_DOWN_SPEED
        v13 = math.abs(v9)
        local v17 = math.abs(a1._manualYawInput) < v13 and MANUAL_RAMP_UP_SPEED
            or MANUAL_RAMP_DOWN_SPEED
        a1._manualPitchInput = a1._manualPitchInput
            + (v6 - a1._manualPitchInput) * math.min(v15 * v1, 1)
        a1._manualRollInput = a1._manualRollInput
            + (v3 - a1._manualRollInput) * math.min(v16 * v1, 1)
        a1._manualYawInput = a1._manualYawInput
            + (v9 - a1._manualYawInput) * math.min(v17 * v1, 1)
        v6 = true

        if not (0.01 < (math.abs(a1._manualPitchInput))) then
            v6 = true

            if not (0.01 < (math.abs(a1._manualRollInput))) then
                v6 = 0.01 < (math.abs(a1._manualYawInput))
            end
        end

        if v6 then
            return (Vector3.new(a1._manualPitchInput, a1._manualYawInput, a1._manualRollInput))
        end

        return (Vector3.new(math.clamp(v11, -PITCH_CLAMP, PITCH_CLAMP), math.clamp(v4, -YAW_CLAMP, YAW_CLAMP), (math.clamp(v5, -ROLL_CLAMP, ROLL_CLAMP))))
    end

    return (Vector3.new(0, 0, 0))
end

function u10:_update(a2) -- Line: 458; types: self: table, a2: number
    local v1

    if _G.freecam == false then
        return
    end

    if _G.freecam == true and not self._wasFreecam then
        self._isZoomed = false
        local cockpitViewFOV = self._isCockpitView and self.cockpitViewFOV or self.normalFOV
        self._targetFOV = cockpitViewFOV
    end

    self._wasFreecam = v1
    self:_updateCollective(a2)
    self:_rotateRig(a2)
    self:_updateCameraMode()
    self:_updateZoom(a2)
    self:_updateCrosshairs()
end

function u10:_onInputBegan(a2, a3)
    -- Line: 475
    -- upvalues: UserInputService (val)
    -- types: self: table, a2: userdata, a3: boolean
    if a3 then
        return
    end

    if a2.KeyCode == self.freeLookKey then
        self._isFreeLook = true
        self._frozenDirection = self._mouseAimCF.LookVector
    end

    if a2.UserInputType == Enum.UserInputType.MouseButton2 and _G.freecam ~= true then
        self._isZoomed = true
        self._targetFOV = self.zoomFOV
    end

    if a2.KeyCode == self.cockpitViewKey then
        self._isCockpitView = not self._isCockpitView

        if not self._isCockpitView then
            local zoomFOV_2 = self._isZoomed and self.zoomFOV or self.normalFOV
            self._targetFOV = zoomFOV_2
        else
            local zoomFOV = self._isZoomed and self.zoomFOV or self.cockpitViewFOV
            self._targetFOV = zoomFOV
        end
    end

    if a2.KeyCode == Enum.KeyCode.H and self.hoverMode and self.aircraft then
        local v1, v2 = self.hoverMode:Toggle(self.aircraft.Position.Y)

        if not v1 and v2 then
            self._collective = v2
        end
    end

    if a2.KeyCode == Enum.KeyCode.LeftAlt
        or a2.KeyCode == Enum.KeyCode.RightAlt then
        UserInputService.MouseBehavior = Enum.MouseBehavior.Default
        self.camera.CameraType = Enum.CameraType.Custom
    end
end

function u10:_onInputEnded(a2, a3)
    -- Line: 513
    -- upvalues: UserInputService (val)
    -- types: self: table, a2: userdata, a3: boolean
    if a2.KeyCode == self.freeLookKey then
        self._isFreeLook = false
        self._mouseAimCF = CFrame.lookAt(Vector3.new(0, 0, 0), self._frozenDirection)
    end

    if a2.UserInputType == Enum.UserInputType.MouseButton2 and _G.freecam ~= true then
        self._isZoomed = false
        local cockpitViewFOV = self._isCockpitView and self.cockpitViewFOV or self.normalFOV
        self._targetFOV = cockpitViewFOV
    end

    if a2.KeyCode == Enum.KeyCode.LeftAlt
        or a2.KeyCode == Enum.KeyCode.RightAlt then
        UserInputService.MouseBehavior = Enum.MouseBehavior.LockCenter
        self.camera.CameraType = Enum.CameraType.Scriptable
    end
end

function u10.Start(a1) -- Line: 530; upvalues: UserInputService (val), RunService (val)
    if a1.aircraft then
        a1._mouseAimCF = CFrame.lookAt(Vector3.new(0, 0, 0), a1.aircraft.CFrame.LookVector)
        a1._cameraRigCF = a1._mouseAimCF
    end

    UserInputService.MouseBehavior = Enum.MouseBehavior.LockCenter
    a1.camera.CameraType = Enum.CameraType.Scriptable

    if a1.camera then
        a1.camera.FieldOfView = a1.normalFOV
    end

    a1:_createCrosshairs()

    table.insert(
        a1._connections,
        (UserInputService.InputBegan:Connect(function(a1_2, a2) -- Line: 545; upvalues: a1 (val)
            a1:_onInputBegan(a1_2, a2)
        end))
    )

    table.insert(
        a1._connections,
        (UserInputService.InputEnded:Connect(function(a1_2, a2) -- Line: 549; upvalues: a1 (val)
            a1:_onInputEnded(a1_2, a2)
        end))
    )

    table.insert(
        a1._connections,
        (RunService.RenderStepped:Connect(function(a1_2) -- Line: 553; upvalues: a1 (val)
            a1:_update(a1_2)
        end))
    )
end

function u10.SetCollective(a1, a2) -- Line: 558; types: a1: table, a2: number
    a1._collective = math.clamp(a2, 0, 1)
end

function u10:Stop() -- Line: 562; upvalues: UserInputService (val)
    for i, j in self._connections do
        j:Disconnect()
    end

    table.clear(self._connections)

    UserInputService.MouseBehavior = Enum.MouseBehavior.Default

    if self.camera then
        self.camera.FieldOfView = 70
    end

    self:_destroyCrosshairs()
end

function u10:Destroy() -- Line: 577
    self:Stop()
end

return u10