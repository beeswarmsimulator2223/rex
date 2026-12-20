-- Script path: game:GetService("ReplicatedStorage").VehicleModuleScripts.HeliHi.MouseYayHeliTest
-- Decompile time: 34.70 ms

local UserInputService = game:GetService("UserInputService")
local RunService = game:GetService("RunService")
local u10 = {}
u10.__index = u10
local YokeSystem = require(script.YokeSystem)
local INDIController = require(script.INDIController)

function u10.new(a1) -- Line: 28; upvalues: u10 (val), YokeSystem (val), INDIController (val); types: a1: table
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
    v1._cockpitHoldReq = 0.4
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
    v1._yoke = YokeSystem.new({deadzone = 0.05, maxRadius = 0.45, camera = v1.camera})
    v1._yokeFreeLook = false
    v1._yokeFreeLookCF = CFrame.new()
    v1._yokeFreeLookLastTap = 0
    v1._yokeFreeLookDoubleTapWindow = 0.3
    v1._wasInHelicopter = false
    local new_2 = INDIController.new
    local v2 = {filterCutoff = v1.CONFIG and v1.CONFIG.INDI_FILTER_CUTOFF or 15}
    v2.effectivenessPitch = v1.CONFIG and v1.CONFIG.INDI_EFFECTIVENESS_PITCH or 8
    v2.effectivenessRoll = v1.CONFIG and v1.CONFIG.INDI_EFFECTIVENESS_ROLL or 10
    v2.effectivenessYaw = v1.CONFIG and v1.CONFIG.INDI_EFFECTIVENESS_YAW or 4
    v2.desiredGainPitch = v1.CONFIG and v1.CONFIG.INDI_GAIN_PITCH or 6
    v2.desiredGainRoll = v1.CONFIG and v1.CONFIG.INDI_GAIN_ROLL or 8
    v2.desiredGainYaw = v1.CONFIG and v1.CONFIG.INDI_GAIN_YAW or 3
    v2.desiredDampPitch = v1.CONFIG and v1.CONFIG.INDI_DAMP_PITCH or 4
    v2.desiredDampRoll = v1.CONFIG and v1.CONFIG.INDI_DAMP_ROLL or 5
    v2.desiredDampYaw = v1.CONFIG and v1.CONFIG.INDI_DAMP_YAW or 3
    v2.pitchClamp = v1.CONFIG and v1.CONFIG.PITCH_CLAMP or 1
    v2.rollClamp = v1.CONFIG and v1.CONFIG.ROLL_CLAMP or 1
    v2.yawClamp = v1.CONFIG and v1.CONFIG.YAW_CLAMP or 1
    v2.autoLevelStrength = v1.autoLevelStrength
    v2.incrementalBlend = v1.CONFIG and v1.CONFIG.INDI_BLEND or 0.85
    v1._indi = new_2(v2)

    return v1
end

local function dampCFrame(a1, a2, a3, a4) -- Line: 112; types: a1: userdata, a2: userdata, a3: number, a4: number
    return a1:Lerp(a2, 1 - (math.exp(-a3 * a4)))
end

local function dampNumber(a1, a2, a3, a4) -- Line: 116; types: a1: number, a2: number, a3: number, a4: number
    return a1 + (a2 - a1) * (1 - math.exp(-a3 * a4))
end

function u10:_createCrosshairs() -- Line: 120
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

function u10:_updateCrosshairs() -- Line: 178
    if self._crosshairGui and self.camera and _G.freecam ~= false then
        local v1, v2, v3, v4

        if self._yoke:IsEnabled() then
            if self._mouseAimFrame then
                self._mouseAimFrame.Visible = false
            end

            if self._boresightFrame then
                self._boresightFrame.Visible = false
            end

            local showSpeed = true

            if self.avionics then
                showSpeed = self.avionics:GetGUICapabilities().showSpeed
            end

            if showSpeed and self._velocityVectorFrame then
                v2, v3 = self.camera:WorldToViewportPoint((self:GetVelocityVectorPos()))
                self._velocityVectorFrame.Visible = v3

                if not v3 then
                    return
                end

                self._velocityVectorFrame.Position = UDim2.new(0, v2.X, 0, v2.Y)

                return
            end

            if self._velocityVectorFrame then
                self._velocityVectorFrame.Visible = false
            end

            return
        end

        v1, v2 = self.camera:WorldToViewportPoint((self:GetMouseAimPos()))

        if not v2 then
            self._mouseAimFrame.Visible = false
        else
            self._mouseAimFrame.Position = UDim2.new(0, v1.X, 0, v1.Y)
            self._mouseAimFrame.Visible = true
        end

        v3, v4 = self.camera:WorldToViewportPoint((self:GetBoresightPos()))

        if not v4 then
            self._boresightFrame.Visible = false
        else
            self._boresightFrame.Position = UDim2.new(0, v3.X, 0, v3.Y)
            self._boresightFrame.Visible = true
        end

        local showSpeed_2 = true

        if self.avionics then
            showSpeed_2 = self.avionics:GetGUICapabilities().showSpeed
        end

        if not showSpeed_2 then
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

function u10:_destroyCrosshairs() -- Line: 246
    if self._crosshairGui then
        self._crosshairGui:Destroy()

        self._crosshairGui = nil
        self._mouseAimFrame = nil
        self._boresightFrame = nil
        self._velocityVectorFrame = nil
    end
end

function u10:_updateZoom(a2) -- Line: 256; types: self: table, a2: number
    if not self.camera then
        return
    end

    local _currentFOV = self._currentFOV
    self._currentFOV = _currentFOV
        + (self._targetFOV - _currentFOV) * (1 - math.exp(-self.zoomSpeed * a2))
    self.camera.FieldOfView = self._currentFOV
end

function u10:_updateCameraMode() -- Line: 262
    local v1

    if not self.camera then
        return
    end

    if self._isCockpitView and self.camPart then
        local v2

        if self._yoke:IsEnabled() then
            local Position = self.camPart.Position
            v1 = self.camPart.CFrame.Rotation * self._yokeFreeLookCF.Rotation
            self.camera.CFrame = CFrame.new(Position) * v1

            return
        end

        local CFrame_2 = self.camPart.CFrame
        _, _, v2 = (self.aircraft.CFrame:Inverse() * CFrame_2):ToOrientation()
        local v3 = CFrame.fromEulerAnglesYXZ(0, 0, v2)
        self.camera.CFrame = CFrame.new(self.camPart.Position) * v3
            * self._cameraRigCF.Rotation

        return
    end

    if not self._yoke:IsEnabled() then
        self:_updateCameraPosition()
        return
    end

    local Position_2 = self.aircraft.Position
    v1 = self._yokeFreeLookCF:VectorToWorldSpace(self.cameraOffset)
    self.camera.CFrame = self._yokeFreeLookCF + Position_2 + v1
end

function u10:_rotateRig(a2) -- Line: 289; upvalues: UserInputService (val); types: self: table, a2: number
    local v1, v2

    if not self.camera then
        return
    end

    if self._yoke:IsEnabled() then
        if not self._yokeFreeLook then
            return
        end

        local MouseDelta = UserInputService:GetMouseDelta()
        v2 = -MouseDelta.X * self.mouseSensitivity
        v1 = CFrame.fromAxisAngle(self._yokeFreeLookCF.RightVector, (math.rad(-MouseDelta.Y * self.mouseSensitivity)))
        self._yokeFreeLookCF = CFrame.fromAxisAngle(Vector3.new(0, 1, 0), (math.rad(v2)))
            * v1
            * self._yokeFreeLookCF

        return
    end

    local MouseDelta_2 = UserInputService:GetMouseDelta()
    v2 = -MouseDelta_2.X * self.mouseSensitivity
    v1 = CFrame.fromAxisAngle(self._cameraRigCF.RightVector, (math.rad(-MouseDelta_2.Y * self.mouseSensitivity)))
    self._mouseAimCF = CFrame.fromAxisAngle(self._cameraRigCF.UpVector, (math.rad(v2)))
        * v1
        * self._mouseAimCF
    local UpVector = if not (0.9 < (math.abs(self._mouseAimCF.LookVector.Y))) then
        Vector3.new(0, 1, 0)
    else
        self._cameraRigCF.UpVector
    self._cameraRigCF = self._cameraRigCF:Lerp(CFrame.lookAt(Vector3.new(0, 0, 0), self._mouseAimCF.LookVector, UpVector), 1 - (math.exp(-self.cameraSmoothSpeed * a2)))
end

function u10:_getOffsetAimDirection() -- Line: 320
    local Y = self.camera.ViewportSize.Y
    local v1 = math.rad(self._currentFOV)
    local v2 = self.crosshairYOffset / Y * v1
    local LookVector = self._mouseAimCF.LookVector

    return CFrame.fromAxisAngle(self._mouseAimCF.RightVector, -v2):VectorToWorldSpace(LookVector).Unit
end

function u10:_updateCameraPosition() -- Line: 331
    if self.aircraft and self.camera then
        local Position = self.aircraft.Position
        local v1 = self._cameraRigCF:VectorToWorldSpace(self.cameraOffset)
        self.camera.CFrame = self._cameraRigCF + Position + v1
    end
end

function u10:GetMouseAimPos() -- Line: 338
    if not self.aircraft then
        return (Vector3.new(0, 0, 0))
    end

    if self._isFreeLook then
        return self.aircraft.Position + self._frozenDirection * self.aimDistance
    end

    return self.aircraft.Position + (self:_getOffsetAimDirection()) * self.aimDistance
end

function u10:GetBoresightPos() -- Line: 348
    if not self.aircraft then
        return (Vector3.new(0, 0, 0))
    end

    return self.aircraft.Position
        + self.aircraft.CFrame.LookVector * self.aimDistance
end

function u10:GetVelocityVectorPos() -- Line: 353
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

function u10:_updateCollective(a2) -- Line: 362; upvalues: UserInputService (val); types: self: table, a2: number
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

function u10.GetCollective(a1) -- Line: 376
    return a1._collective
end

function u10.GetControlInput(a1, a2) -- Line: 380; upvalues: UserInputService (val)
    if a1.aircraft and _G.freecam ~= false then
        local v1 = a2 or 0.016666666666666666
        local PITCH_CLAMP = a1.CONFIG and a1.CONFIG.PITCH_CLAMP or 1
        local ROLL_CLAMP = a1.CONFIG and a1.CONFIG.ROLL_CLAMP or 1
        local YAW_CLAMP = a1.CONFIG and a1.CONFIG.YAW_CLAMP or 1
        local MANUAL_PITCH_GAIN = a1.CONFIG and a1.CONFIG.MANUAL_PITCH_GAIN or 2
        local MANUAL_ROLL_GAIN = a1.CONFIG and a1.CONFIG.MANUAL_ROLL_GAIN or 1
        local MANUAL_YAW_GAIN = a1.CONFIG and a1.CONFIG.MANUAL_YAW_GAIN or 1
        local MANUAL_RAMP_UP_SPEED = a1.CONFIG and a1.CONFIG.MANUAL_RAMP_UP_SPEED or 6
        local MANUAL_RAMP_DOWN_SPEED = a1.CONFIG and a1.CONFIG.MANUAL_RAMP_DOWN_SPEED or 100
        local v2 = 0
        local v3 = 0
        local v4 = 0

        if UserInputService:IsKeyDown(Enum.KeyCode.W) then
            v2 = -MANUAL_PITCH_GAIN
        elseif UserInputService:IsKeyDown(Enum.KeyCode.S) then
            v2 = MANUAL_PITCH_GAIN
        end

        if UserInputService:IsKeyDown(Enum.KeyCode.A) then
            v3 = MANUAL_ROLL_GAIN
        elseif UserInputService:IsKeyDown(Enum.KeyCode.D) then
            v3 = -MANUAL_ROLL_GAIN
        end

        if UserInputService:IsKeyDown(Enum.KeyCode.Q) then
            v4 = MANUAL_YAW_GAIN
        elseif UserInputService:IsKeyDown(Enum.KeyCode.E) then
            v4 = -MANUAL_YAW_GAIN
        end

        local v5 = math.abs(v2)
        local v6 = math.abs(a1._manualPitchInput) < v5 and MANUAL_RAMP_UP_SPEED
            or MANUAL_RAMP_DOWN_SPEED
        v5 = math.abs(v3)
        local v7 = math.abs(a1._manualRollInput) < v5 and MANUAL_RAMP_UP_SPEED
            or MANUAL_RAMP_DOWN_SPEED
        v5 = math.abs(v4)
        local v8 = math.abs(a1._manualYawInput) < v5 and MANUAL_RAMP_UP_SPEED
            or MANUAL_RAMP_DOWN_SPEED
        a1._manualPitchInput = a1._manualPitchInput
            + (v2 - a1._manualPitchInput) * math.min(v6 * v1, 1)
        a1._manualRollInput = a1._manualRollInput
            + (v3 - a1._manualRollInput) * math.min(v7 * v1, 1)
        a1._manualYawInput = a1._manualYawInput
            + (v4 - a1._manualYawInput) * math.min(v8 * v1, 1)
        v4 = true

        if not (0.01 < (math.abs(a1._manualPitchInput))) then
            v4 = true

            if not (0.01 < (math.abs(a1._manualRollInput))) then
                v4 = 0.01 < (math.abs(a1._manualYawInput))
            end
        end

        if v4 then
            a1._indi:Reset()
            return (Vector3.new(a1._manualPitchInput, a1._manualYawInput, a1._manualRollInput))
        end

        if not a1._yoke:IsEnabled() then
            return a1._indi:Update(v1, a1.aircraft, a1:GetMouseAimPos(), a1.autoLevelStrength, a1.CONFIG)
        end

        a1._indi:Reset()

        return a1._yoke:GetControlVector(a1.CONFIG, a1.aircraft, PITCH_CLAMP, ROLL_CLAMP, YAW_CLAMP)
    end

    return (Vector3.new(0, 0, 0))
end

function u10:_update(a2) -- Line: 441; upvalues: UserInputService (val); types: self: table, a2: number
    local v1 = _G.freecam == true

    if not self._wasInHelicopter and v1 then
        self.camera.CameraType = Enum.CameraType.Scriptable
        self._isZoomed = false
        local cockpitViewFOV = self._isCockpitView and self.cockpitViewFOV or self.normalFOV
        self._targetFOV = cockpitViewFOV

        if not self._yoke:IsEnabled() then
            if not self._yoke:IsEnabled() then
                UserInputService.MouseBehavior = Enum.MouseBehavior.LockCenter
            end
        elseif not self._yokeFreeLook or not self._yoke:IsEnabled() then
            UserInputService.MouseBehavior = Enum.MouseBehavior.LockCenter
        end

        self._indi:Reset()
    end

    self._wasInHelicopter = v1

    if _G.freecam == false then
        return
    end

    self:_updateCollective(a2)
    self._yoke:Update(a2, self.CONFIG)
    self:_rotateRig(a2)
    self:_updateCameraMode()
    self:_updateZoom(a2)
    self:_updateCrosshairs()
end

function u10:_onInputBegan(a2, a3)
    -- Line: 468
    -- upvalues: UserInputService (val)
    -- types: self: table, a2: userdata, a3: boolean
    local v1

    if a3 then
        return
    end

    if a2.KeyCode == self.freeLookKey then
        if not self._yoke:IsEnabled() then
            self._isFreeLook = true
            self._frozenDirection = self._mouseAimCF.LookVector
        else
            v1 = tick()
            local v2 = v1 - self._yokeFreeLookLastTap
            self._yokeFreeLookLastTap = v1

            if v2 < self._yokeFreeLookDoubleTapWindow then
                self._yokeFreeLookCF = CFrame.new()
                self._yokeFreeLook = false

                return
            end

            self._yokeFreeLook = true
            self._yoke:Freeze()

            UserInputService.MouseBehavior = Enum.MouseBehavior.LockCenter
        end
    end

    if a2.UserInputType == Enum.UserInputType.MouseButton2 then
        self._isZoomed = true
        self._targetFOV = self.zoomFOV
    end

    if a2.KeyCode == self.cockpitViewKey then
        self._cockpitHoldThread = task.delay(
            self._cockpitHoldReq,
            function() -- Line: 494; upvalues: self (val)
                self._cockpitHoldThread = nil
                self._isCockpitView = not self._isCockpitView

                if self._isCockpitView then
                    local zoomFOV = self._isZoomed and self.zoomFOV or self.cockpitViewFOV
                    self._targetFOV = zoomFOV

                    return
                end

                local zoomFOV_2 = self._isZoomed and self.zoomFOV or self.normalFOV
                self._targetFOV = zoomFOV_2
            end
        )
    end

    if a2.KeyCode == Enum.KeyCode.H and self.hoverMode and self.aircraft then
        local v3, v4 = self.hoverMode:Toggle(self.aircraft.Position.Y, self.aircraft.Position.X, self.aircraft.Position.Z)

        if not v3 and v4 then
            self._collective = v4
        end
    end

    if a2.KeyCode == Enum.KeyCode.Y and _G.freecam ~= false then
        if not self._yoke:IsEnabled() then
            self._yokeFreeLookCF = CFrame.new()
            self._yokeFreeLook = false

            self._yoke:Enable()
        else
            self._yokeFreeLook = false
            self._yokeFreeLookCF = CFrame.new()
            self._yokeFreeLookLastTap = 0

            self._yoke:Unfreeze()
            self._yoke:Disable()

            v1 = CFrame.lookAt(Vector3.new(0, 0, 0), self.aircraft.CFrame.LookVector)
            self._mouseAimCF = v1
            self._cameraRigCF = v1
        end

        self._indi:Reset()
    end

    if a2.KeyCode == Enum.KeyCode.LeftAlt
        or a2.KeyCode == Enum.KeyCode.RightAlt then
        UserInputService.MouseBehavior = Enum.MouseBehavior.Default
        self.camera.CameraType = Enum.CameraType.Scriptable
    end
end

function u10:_onInputEnded(a2, a3)
    -- Line: 539
    -- upvalues: UserInputService (val)
    -- types: self: table, a2: userdata, a3: boolean
    if a2.KeyCode == self.freeLookKey then
        if not self._yoke:IsEnabled() then
            self._isFreeLook = false
            self._mouseAimCF = CFrame.lookAt(Vector3.new(0, 0, 0), self._frozenDirection)
        else
            self._yokeFreeLook = false
            self._yoke:Unfreeze()

            UserInputService.MouseBehavior = Enum.MouseBehavior.LockCenter
        end
    end

    if a2.UserInputType == Enum.UserInputType.MouseButton2 then
        self._isZoomed = false
        local cockpitViewFOV = self._isCockpitView and self.cockpitViewFOV or self.normalFOV
        self._targetFOV = cockpitViewFOV
    end

    if a2.KeyCode == Enum.KeyCode.LeftAlt
        or a2.KeyCode == Enum.KeyCode.RightAlt then
        if not self._yoke:IsEnabled() then
            UserInputService.MouseBehavior = Enum.MouseBehavior.LockCenter
        end

        self.camera.CameraType = Enum.CameraType.Scriptable
    end

    if a2.KeyCode == self.cockpitViewKey and self._cockpitHoldThread then
        game.ReplicatedStorage.heliscout:Fire()
        task.cancel(self._cockpitHoldThread)

        self._cockpitHoldThread = nil
    end
end

function u10:Start() -- Line: 569; upvalues: UserInputService (val), RunService (val)
    if self.aircraft then
        self._mouseAimCF = CFrame.lookAt(Vector3.new(0, 0, 0), self.aircraft.CFrame.LookVector)
        self._cameraRigCF = self._mouseAimCF
    end

    UserInputService.MouseBehavior = Enum.MouseBehavior.LockCenter
    self.camera.CameraType = Enum.CameraType.Scriptable

    if self.camera then
        self.camera.FieldOfView = self.normalFOV
    end

    self._indi:Reset()
    self:_createCrosshairs()
    self._yoke:Start()

    table.insert(
        self._connections,
        (UserInputService.InputBegan:Connect(function(a1, a2) -- Line: 586; upvalues: self (val)
            self:_onInputBegan(a1, a2)
        end))
    )

    table.insert(
        self._connections,
        (UserInputService.InputEnded:Connect(function(a1, a2) -- Line: 589; upvalues: self (val)
            self:_onInputEnded(a1, a2)
        end))
    )

    table.insert(
        self._connections,
        (UserInputService.WindowFocused:Connect(function() -- Line: 592; upvalues: self (val), UserInputService (upval)
            if self._yoke:IsEnabled() and not self._yokeFreeLook then
                UserInputService.MouseBehavior = Enum.MouseBehavior.LockCenter
                return
            end

            if not self._yoke:IsEnabled() then
                UserInputService.MouseBehavior = Enum.MouseBehavior.LockCenter
            end
        end))
    )

    table.insert(
        self._connections,
        (RunService.RenderStepped:Connect(function(a1) -- Line: 599; upvalues: UserInputService (upval), self (val)
            UserInputService.MouseIconEnabled = UserInputService:IsKeyDown(Enum.KeyCode.LeftAlt)
            self:_update(a1)
        end))
    )
end

function u10.SetCollective(a1, a2) -- Line: 605; types: a1: table, a2: number
    a1._collective = math.clamp(a2, 0, 1)
end

function u10:Stop() -- Line: 609; upvalues: UserInputService (val)
    for i, j in self._connections do
        j:Disconnect()
    end

    table.clear(self._connections)

    if not self._yoke:IsEnabled() then
        UserInputService.MouseBehavior = Enum.MouseBehavior.Default
    else
        self._yoke:Disable()
    end

    if self.camera then
        self.camera.FieldOfView = 70
    end

    self:_destroyCrosshairs()
    self._yoke:Destroy()
end

function u10:Destroy() -- Line: 629
    self:Stop()
end

return u10