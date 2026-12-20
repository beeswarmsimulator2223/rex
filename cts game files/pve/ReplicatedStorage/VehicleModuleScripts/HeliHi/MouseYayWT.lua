-- Script path: game:GetService("ReplicatedStorage").VehicleModuleScripts.HeliHi.MouseYayWT
-- Decompile time: 54.70 ms

local UserInputService = game:GetService("UserInputService")
local RunService = game:GetService("RunService")
local u10 = {}
u10.__index = u10

function u10.new(a1) -- Line: 24; upvalues: u10 (val); types: a1: table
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
        or v1.CONFIG and v1.CONFIG.CAMERA_OFFSET or Vector3.new(5, 3, 40)
    v1.cameraOffset = cameraOffset
    local cameraSmoothSpeed = a1.cameraSmoothSpeed
        or v1.CONFIG and v1.CONFIG.CAMERA_SMOOTH_SPEED or 5
    v1.cameraSmoothSpeed = cameraSmoothSpeed
    local mouseSensitivity = a1.mouseSensitivity
        or v1.CONFIG and v1.CONFIG.MOUSE_SENSITIVITY or 0.1
    v1.mouseSensitivity = mouseSensitivity
    local freeLookKey = a1.freeLookKey or Enum.KeyCode.C
    v1.freeLookKey = freeLookKey
    local cockpitViewKey = a1.cockpitViewKey or Enum.KeyCode.V
    v1.cockpitViewKey = cockpitViewKey
    local normalFOV = a1.normalFOV or v1.CONFIG and v1.CONFIG.NORMAL_FOV or 70
    v1.normalFOV = normalFOV
    local zoomFOV = a1.zoomFOV or v1.CONFIG and v1.CONFIG.ZOOM_FOV or 20
    v1.zoomFOV = zoomFOV
    local zoomSpeed = a1.zoomSpeed or v1.CONFIG and v1.CONFIG.ZOOM_SPEED or 8
    v1.zoomSpeed = zoomSpeed
    local cockpitViewFOV = a1.cockpitViewFOV
        or v1.CONFIG and v1.CONFIG.COCKPIT_VIEW_FOV or 90
    v1.cockpitViewFOV = cockpitViewFOV
    v1._currentFOV = v1.normalFOV
    v1._targetFOV = v1.normalFOV
    v1._isZoomed = false
    v1._isCockpitView = false
    v1.maxRadius = v1.CONFIG and v1.CONFIG.WT_MAX_RADIUS or 0.35
    v1.returnSpeed = v1.CONFIG and v1.CONFIG.WT_RETURN_SPEED or 0
    v1.pitchGain = v1.CONFIG and v1.CONFIG.WT_PITCH_GAIN or 1
    v1.rollGain = v1.CONFIG and v1.CONFIG.WT_ROLL_GAIN or 1
    v1.yawGain = v1.CONFIG and v1.CONFIG.WT_YAW_GAIN or 0.6
    v1.yawSpeedFloor = v1.CONFIG and v1.CONFIG.WT_YAW_SPEED_KTS or 10
    v1._crosshair = Vector2.new(0, 0)
    v1._freeLookCF = CFrame.new()
    v1._isFreeLook = false
    v1._chaseCF = CFrame.new()
    v1._chaseInitialized = false
    v1._wasInHelicopter = false
    v1._collective = 0
    v1._collectiveRate = 0.5
    v1._connections = {}
    v1._crosshairGui = nil
    v1._crosshairFrame = nil
    v1._boresightFrame = nil
    v1._velocityVectorFrame = nil
    v1._reticleRingFrame = nil

    return v1
end

local function dampCFrame(a1, a2, a3, a4) -- Line: 79; types: a1: userdata, a2: userdata, a3: number, a4: number
    return a1:Lerp(a2, 1 - (math.exp(-a3 * a4)))
end

local function dampNumber(a1, a2, a3, a4) -- Line: 83; types: a1: number, a2: number, a3: number, a4: number
    return a1 + (a2 - a1) * (1 - math.exp(-a3 * a4))
end

function u10:_createCrosshairs() -- Line: 87
    local PlayerGui = game.Players.LocalPlayer:WaitForChild("PlayerGui")
    local ScreenGui = Instance.new("ScreenGui")
    ScreenGui.Name = "WTFlightCrosshairs"
    ScreenGui.ResetOnSpawn = false
    ScreenGui.IgnoreGuiInset = true
    ScreenGui.Parent = PlayerGui
    local v1 = Instance.new("Frame")
    v1.Name = "ReticleRing"
    v1.Size = UDim2.new(0, 0, 0, 0)
    v1.AnchorPoint = Vector2.new(0.5, 0.5)
    v1.BackgroundTransparency = 1
    v1.BorderSizePixel = 0
    v1.Parent = ScreenGui
    local UICorner = Instance.new("UICorner")
    UICorner.CornerRadius = UDim.new(1, 0)
    UICorner.Parent = v1
    local UIStroke = Instance.new("UIStroke")
    UIStroke.Color = Color3.fromRGB(255, 255, 255)
    UIStroke.Thickness = 1
    UIStroke.Transparency = 0.6
    UIStroke.Parent = v1
    local Frame = Instance.new("Frame")
    Frame.Name = "Crosshair"
    Frame.Size = UDim2.new(0, 24, 0, 24)
    Frame.AnchorPoint = Vector2.new(0.5, 0.5)
    Frame.BackgroundTransparency = 1
    Frame.BorderSizePixel = 0
    Frame.Parent = ScreenGui
    local UICorner_2 = Instance.new("UICorner")
    UICorner_2.CornerRadius = UDim.new(1, 0)
    UICorner_2.Parent = Frame
    local UIStroke_2 = Instance.new("UIStroke")
    UIStroke_2.Color = Color3.fromRGB(255, 255, 255)
    UIStroke_2.Thickness = 2
    UIStroke_2.Parent = Frame
    local Frame_2 = Instance.new("Frame")
    Frame_2.Name = "Boresight"
    Frame_2.Size = UDim2.new(0, 6, 0, 6)
    Frame_2.AnchorPoint = Vector2.new(0.5, 0.5)
    Frame_2.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
    Frame_2.BorderSizePixel = 0
    Frame_2.Parent = ScreenGui
    local UICorner_3 = Instance.new("UICorner")
    UICorner_3.CornerRadius = UDim.new(1, 0)
    UICorner_3.Parent = Frame_2
    local Frame_3 = Instance.new("Frame")
    Frame_3.Name = "VelocityVector"
    Frame_3.Size = UDim2.new(0, 10, 0, 10)
    Frame_3.AnchorPoint = Vector2.new(0.5, 0.5)
    Frame_3.BackgroundTransparency = 1
    Frame_3.BorderSizePixel = 0
    Frame_3.Parent = ScreenGui
    local UICorner_4 = Instance.new("UICorner")
    UICorner_4.CornerRadius = UDim.new(1, 0)
    UICorner_4.Parent = Frame_3
    local UIStroke_3 = Instance.new("UIStroke")
    UIStroke_3.Color = Color3.fromRGB(0, 255, 0)
    UIStroke_3.Thickness = 2
    UIStroke_3.Parent = Frame_3
    self._crosshairGui = ScreenGui
    self._crosshairFrame = Frame
    self._boresightFrame = Frame_2
    self._velocityVectorFrame = Frame_3
    self._reticleRingFrame = v1
end

function u10:_destroyCrosshairs() -- Line: 160
    if self._crosshairGui then
        self._crosshairGui:Destroy()

        self._crosshairGui = nil
        self._crosshairFrame = nil
        self._boresightFrame = nil
        self._velocityVectorFrame = nil
        self._reticleRingFrame = nil
    end
end

function u10:_updateCrosshairs() -- Line: 171
    if self._crosshairGui and self.camera and _G.freecam ~= false then
        local ViewportSize = self.camera.ViewportSize
        local v1 = ViewportSize.X / 2
        local v2 = ViewportSize.Y / 2
        local v3 = (math.min(ViewportSize.X, ViewportSize.Y)) * self.maxRadius

        if self._reticleRingFrame then
            self._reticleRingFrame.Visible = true
            self._reticleRingFrame.Size = UDim2.new(0, v3 * 2, 0, v3 * 2)
            self._reticleRingFrame.Position = UDim2.new(0, v1, 0, v2)
        end

        if self._crosshairFrame then
            self._crosshairFrame.Visible = true
            self._crosshairFrame.Position = UDim2.new(0, v1 + self._crosshair.X * v3, 0, v2 + self._crosshair.Y * v3)
        end

        if self._boresightFrame then
            self._boresightFrame.Visible = true
            self._boresightFrame.Position = UDim2.new(0, v1, 0, v2)
        end

        if self._velocityVectorFrame and self.aircraft then
            local showSpeed = true

            if self.avionics then
                showSpeed = self.avionics:GetGUICapabilities().showSpeed
            end

            if not showSpeed then
                self._velocityVectorFrame.Visible = false
            else
                local AssemblyLinearVelocity = self.aircraft.AssemblyLinearVelocity
                local v4, v5 = self.camera:WorldToViewportPoint(if not (AssemblyLinearVelocity.Magnitude < 0.1) then self.aircraft.Position + AssemblyLinearVelocity.Unit * 1000 else self.aircraft.Position + self.aircraft.CFrame.LookVector * 1000)
                self._velocityVectorFrame.Visible = v5

                if v5 then
                    self._velocityVectorFrame.Position = UDim2.new(0, v4.X, 0, v4.Y)
                    return
                end
            end
        end

        return
    end

    if self._crosshairFrame then
        self._crosshairFrame.Visible = false
    end

    if self._boresightFrame then
        self._boresightFrame.Visible = false
    end

    if self._velocityVectorFrame then
        self._velocityVectorFrame.Visible = false
    end

    if self._reticleRingFrame then
        self._reticleRingFrame.Visible = false
    end
end

function u10:_updateZoom(a2) -- Line: 228; types: self: table, a2: number
    if not self.camera then
        return
    end

    local _currentFOV = self._currentFOV
    self._currentFOV = _currentFOV
        + (self._targetFOV - _currentFOV) * (1 - math.exp(-self.zoomSpeed * a2))
    self.camera.FieldOfView = self._currentFOV
end

function u10:_updateCrosshairFromMouse(a2)
    -- Line: 234
    -- upvalues: UserInputService (val)
    -- types: self: table, a2: number
    local MouseDelta = UserInputService:GetMouseDelta()
    local ViewportSize = self.camera.ViewportSize
    local v1 = (math.min(ViewportSize.X, ViewportSize.Y)) * self.maxRadius
    local v2 = self._crosshair.X + MouseDelta.X * self.mouseSensitivity / v1 * 60
    local v3 = self._crosshair.Y + MouseDelta.Y * self.mouseSensitivity / v1 * 60
    v1 = math.sqrt(v2 * v2 + v3 * v3)

    if v1 > 1 then
        v2 = v2 / v1
        v3 = v3 / v1
    end

    if 0 < self.returnSpeed then
        local returnSpeed = self.returnSpeed
        v2 = v2 * math.exp(-returnSpeed * a2)
        v3 = v3 * math.exp(-returnSpeed * a2)
    end

    self._crosshair = Vector2.new(v2, v3)
end

function u10:_updateChaseCamera(a2) -- Line: 257; types: self: table, a2: number
    if self.aircraft and self.camera then
        local Unit
        local CHASE_SMOOTH = self.CONFIG and self.CONFIG.CHASE_SMOOTH or 4
        local CHASE_PITCH_LAG = self.CONFIG and self.CONFIG.CHASE_PITCH_LAG or 0.4
        local CFrame_2 = self.aircraft.CFrame
        local LookVector = CFrame_2.LookVector
        local UpVector = CFrame_2.UpVector
        local v1 = Vector3.new(LookVector.X, 0, LookVector.Z)
        local Magnitude = v1.Magnitude

        if not (Magnitude > 0.01) then
            Unit = LookVector
        else
            local v2 = LookVector.Y * CHASE_PITCH_LAG
            Unit = Vector3.new(v1.X / Magnitude, v2, v1.Z / Magnitude).Unit
        end

        local Unit_2 = (Unit:Cross(UpVector).Unit:Cross(Unit)).Unit
        local v3 = CFrame.lookAt(Vector3.new(0, 0, 0), Unit, Unit_2)

        if not self._chaseInitialized then
            self._chaseCF = v3
            self._chaseInitialized = true
        end

        self._chaseCF = self._chaseCF:Lerp(v3, 1 - (math.exp(-CHASE_SMOOTH * a2)))
        local Position = self.aircraft.Position
        v3 = self._chaseCF:VectorToWorldSpace(self.cameraOffset)
        self.camera.CFrame = self._chaseCF + Position + v3
    end
end

function u10:_updateFreeLookCamera(a2)
    -- Line: 294
    -- upvalues: UserInputService (val)
    -- types: self: table, a2: number
    if self.aircraft and self.camera then
        local MouseDelta = UserInputService:GetMouseDelta()
        local v1 = -MouseDelta.X * self.mouseSensitivity
        local v2 = CFrame.fromAxisAngle(self._freeLookCF.RightVector, (math.rad(-MouseDelta.Y * self.mouseSensitivity)))
        self._freeLookCF = CFrame.fromAxisAngle(Vector3.new(0, 1, 0), (math.rad(v1)))
            * v2
            * self._freeLookCF
        local Position = self.aircraft.Position
        v1 = self._freeLookCF:VectorToWorldSpace(self.cameraOffset)
        self.camera.CFrame = self._freeLookCF + Position + v1
    end
end

function u10:_updateCameraMode(a2) -- Line: 308; types: self: table, a2: number
    if not self.camera then
        return
    end

    if self._isCockpitView and self.camPart then
        local v1
        local CFrame_2 = self.camPart.CFrame
        _, _, v1 = (self.aircraft.CFrame:Inverse() * CFrame_2):ToOrientation()
        local v2 = CFrame.fromEulerAnglesYXZ(0, 0, v1)
        self.camera.CFrame = CFrame.new(self.camPart.Position) * v2

        return
    end

    if self._isFreeLook then
        self:_updateFreeLookCamera(a2)
        return
    end

    self:_updateChaseCamera(a2)
end

function u10:_updateCollective(a2) -- Line: 325; upvalues: UserInputService (val); types: self: table, a2: number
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

function u10.GetCollective(a1) -- Line: 339
    return a1._collective
end

function u10.SetCollective(a1, a2) -- Line: 343; types: a1: table, a2: number
    a1._collective = math.clamp(a2, 0, 1)
end

function u10.GetControlInput(a1, a2) -- Line: 347
    if a1.aircraft and _G.freecam ~= false then
        local PITCH_CLAMP = a1.CONFIG and a1.CONFIG.PITCH_CLAMP or 1
        local ROLL_CLAMP = a1.CONFIG and a1.CONFIG.ROLL_CLAMP or 1
        local YAW_CLAMP = a1.CONFIG and a1.CONFIG.YAW_CLAMP or 1
        local v1 = math.clamp(math.abs((a1.aircraft.CFrame:VectorToObjectSpace(a1.aircraft.AssemblyLinearVelocity)).Z) / 3.57 * 1.94384 / a1.yawSpeedFloor, 0, 1)
        local X = a1._crosshair.X

        return (Vector3.new(math.clamp(-a1._crosshair.Y * a1.pitchGain, -PITCH_CLAMP, PITCH_CLAMP), math.clamp(-X * a1.yawGain * v1, -YAW_CLAMP, YAW_CLAMP), (math.clamp(-X * a1.rollGain, -ROLL_CLAMP, ROLL_CLAMP))))
    end

    return (Vector3.new(0, 0, 0))
end

function u10:_update(a2) -- Line: 374; upvalues: UserInputService (val); types: self: table, a2: number
    local v1 = _G.freecam == true

    if not self._wasInHelicopter and v1 then
        self.camera.CameraType = Enum.CameraType.Scriptable
        self._isZoomed = false
        local cockpitViewFOV = self._isCockpitView and self.cockpitViewFOV or self.normalFOV
        self._targetFOV = cockpitViewFOV
        UserInputService.MouseBehavior = Enum.MouseBehavior.LockCenter
        self._crosshair = Vector2.new(0, 0)
        self._chaseInitialized = false
    end

    self._wasInHelicopter = v1

    if _G.freecam == false then
        return
    end

    self:_updateCollective(a2)

    if not self._isFreeLook then
        self:_updateCrosshairFromMouse(a2)
    end

    self:_updateCameraMode(a2)
    self:_updateZoom(a2)
    self:_updateCrosshairs()
end

function u10:_onInputBegan(a2, a3)
    -- Line: 401
    -- upvalues: UserInputService (val)
    -- types: self: table, a2: userdata, a3: boolean
    if a3 then
        return
    end

    if a2.KeyCode == self.freeLookKey then
        self._isFreeLook = true
        local CFrame_2 = self.aircraft and self.aircraft.CFrame or CFrame.new()
        self._freeLookCF = CFrame.lookAt(Vector3.new(0, 0, 0), CFrame_2.LookVector)
    end

    if a2.UserInputType == Enum.UserInputType.MouseButton2 then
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
        local v1, v2 = self.hoverMode:Toggle(self.aircraft.Position.Y, self.aircraft.Position.X, self.aircraft.Position.Z)

        if not v1 and v2 then
            self._collective = v2
        end
    end

    if a2.KeyCode == Enum.KeyCode.LeftAlt
        or a2.KeyCode == Enum.KeyCode.RightAlt then
        UserInputService.MouseBehavior = Enum.MouseBehavior.Default
        self.camera.CameraType = Enum.CameraType.Scriptable
    end
end

function u10:_onInputEnded(a2, a3)
    -- Line: 438
    -- upvalues: UserInputService (val)
    -- types: self: table, a2: userdata, a3: boolean
    if a2.KeyCode == self.freeLookKey then
        self._isFreeLook = false
    end

    if a2.UserInputType == Enum.UserInputType.MouseButton2 then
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

function u10.Start(a1) -- Line: 452; upvalues: UserInputService (val), RunService (val)
    UserInputService.MouseBehavior = Enum.MouseBehavior.LockCenter
    a1.camera.CameraType = Enum.CameraType.Scriptable

    if a1.camera then
        a1.camera.FieldOfView = a1.normalFOV
    end

    a1:_createCrosshairs()

    table.insert(
        a1._connections,
        (UserInputService.InputBegan:Connect(function(a1_2, a2) -- Line: 462; upvalues: a1 (val)
            a1:_onInputBegan(a1_2, a2)
        end))
    )

    table.insert(
        a1._connections,
        (UserInputService.InputEnded:Connect(function(a1_2, a2) -- Line: 465; upvalues: a1 (val)
            a1:_onInputEnded(a1_2, a2)
        end))
    )

    table.insert(
        a1._connections,
        (UserInputService.WindowFocused:Connect(function() -- Line: 468; upvalues: UserInputService (upval)
            UserInputService.MouseBehavior = Enum.MouseBehavior.LockCenter
        end))
    )

    table.insert(
        a1._connections,
        (RunService.RenderStepped:Connect(function(a1_2) -- Line: 471; upvalues: UserInputService (upval), a1 (val)
            UserInputService.MouseIconEnabled = UserInputService:IsKeyDown(Enum.KeyCode.LeftAlt)
            a1:_update(a1_2)
        end))
    )
end

function u10:Stop() -- Line: 477; upvalues: UserInputService (val)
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

function u10:Destroy() -- Line: 492
    self:Stop()
end

return u10