-- Script path: game:GetService("ReplicatedStorage").VehicleModuleScripts.HeliHi.MouseYayHeli
-- Decompile time: 106.75 ms

local UserInputService = game:GetService("UserInputService")
local RunService = game:GetService("RunService")
local u10 = {}
u10.__index = u10
local YokeSystem = require(script.YokeSystem)
local HeliInput = require(script.Parent.HeliInput)
local GyroAim = require((game.ReplicatedStorage:WaitForChild("VehicleModuleScripts")):WaitForChild("GyroAim"))

local function isMobile() -- Line: 11; upvalues: UserInputService (val)
    return shared.isMobile
        or UserInputService.TouchEnabled and not UserInputService.MouseEnabled
end

local function mouseLookLock() -- Line: 15; upvalues: UserInputService (val)
    if not _G.qonsoleshowing and not _G.vehicleselectorshowing then
        local isMobile = shared.isMobile
            or UserInputService.TouchEnabled and not UserInputService.MouseEnabled
        return isMobile and Enum.MouseBehavior.Default or Enum.MouseBehavior.LockCenter
    end

    return Enum.MouseBehavior.Default
end

local HudLine = require(script.Parent.HeliUI.HudLine)

function u10.new(a1) -- Line: 41; upvalues: u10 (val), HeliInput (val), YokeSystem (val); types: a1: table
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
    local input = a1.input or HeliInput.new()
    v1.input = input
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
    v1._freeLookPressTime = 0
    v1._freeLookToggled = false
    v1._freeLookTapMax = 0.25
    v1._connections = {}
    v1._crosshairGui = nil
    v1._mouseAimFrame = nil
    v1._boresightFrame = nil
    v1._velocityVectorFrame = nil
    v1._velocityLine = nil
    v1._rollLine = nil
    v1._sideLineLeft = nil
    v1._sideLineRight = nil
    v1._velocityMarkerRadiusFraction = 0.08333333333333333
    v1._velocityRefSpeed = 50
    v1._rollIndicatorFraction = 0.08333333333333333
    v1._sideLineGapFraction = 0.06
    v1._sideLineLengthFraction = 0.1
    v1._climbIndicator = nil
    v1._studsPerMeter = 3.57
    v1._prevVy = 0
    v1._vertAccel = 0
    v1._accelSmooth = 8
    v1._aimLimitFraction = 0.4
    v1._aimMagnetStrength = 12
    v1._aimMagnetHardness = 3
    v1._manualPitchInput = 0
    v1._manualRollInput = 0
    v1._manualYawInput = 0
    v1._collective = 0
    v1._collectiveRate = 0.5
    v1._yoke = YokeSystem.new({deadzone = 0.05, maxRadius = 0.45, camera = v1.camera})
    v1._yokeFreeLook = false
    v1._yokeFreeLookCF = CFrame.new()
    v1._yokeFreeLookSmoothCF = CFrame.new()
    v1._yokeFreeLookLastTap = 0
    v1._yokeFreeLookDoubleTapWindow = 0.3
    v1._wasInHelicopter = false
    v1._chaseCF = CFrame.new()
    v1._chaseInitialized = false
    v1._cameraShake = nil

    return v1
end

function u10.SetCameraShake(a1, a2) -- Line: 133
    a1._cameraShake = a2
end

function u10:_setCamera(a2) -- Line: 137; types: self: table, a2: userdata
    if self._cameraShake then
        a2 = a2 * self._cameraShake:GetOffset()
    end

    self.camera.CFrame = a2
end

local function dampCFrame(a1, a2, a3, a4) -- Line: 144; types: a1: userdata, a2: userdata, a3: number, a4: number
    return a1:Lerp(a2, 1 - (math.exp(-a3 * a4)))
end

local function dampNumber(a1, a2, a3, a4) -- Line: 148; types: a1: number, a2: number, a3: number, a4: number
    return a1 + (a2 - a1) * (1 - math.exp(-a3 * a4))
end

local function getBankAngle(a1) -- Line: 152; types: a1: userdata
    local RightVector = a1.RightVector
    return (math.atan2(RightVector.Y, (math.sqrt(RightVector.X ^ 2 + RightVector.Z ^ 2))))
end

local function getRollAngle(a1) -- Line: 157; types: a1: userdata
    return (math.atan2(a1.RightVector.Y, a1.UpVector.Y))
end

local function getPitchAngle(a1) -- Line: 161; types: a1: userdata
    local LookVector = a1.LookVector
    return (math.atan2(LookVector.Y, (math.sqrt(LookVector.X ^ 2 + LookVector.Z ^ 2))))
end

local function computeHoverCascade(a1, a2, a3, a4) -- Line: 166
    local v1 = math.rad(a1 and a1.HOVER_WASD_MAX_TILT_DEG or 10)
    local MOUSE_PITCH_TRACK_P = a1 and a1.MOUSE_PITCH_TRACK_P or 2.5
    local MOUSE_PITCH_MAX_RATE = a1 and a1.MOUSE_PITCH_MAX_RATE or 1.5
    local MOUSE_ROLL_TRACK_P = a1 and a1.MOUSE_ROLL_TRACK_P or 2.5
    local MOUSE_ROLL_MAX_RATE = a1 and a1.MOUSE_ROLL_MAX_RATE or 2
    local MOUSE_CYCLIC_RATE_FB = a1 and a1.MOUSE_CYCLIC_RATE_FB or 0.25
    local v2 = (a1 and a1.CYCLIC_DAMPING or 0.7)
        / math.max(a1 and a1.CYCLIC_AUTHORITY or 1.6, 0.1)
    local v3 = math.clamp(a3 * v1, -v1, v1)
    local v4 = math.clamp(a4 * v1, -v1, v1)
    local LookVector = a2.CFrame.LookVector
    v1 = math.atan2(LookVector.Y, (math.sqrt(LookVector.X ^ 2 + LookVector.Z ^ 2)))
    local RightVector = a2.CFrame.RightVector
    local v5 = math.atan2(RightVector.Y, (math.sqrt(RightVector.X ^ 2 + RightVector.Z ^ 2)))
    local v6 = a2.CFrame:VectorToObjectSpace(a2.AssemblyAngularVelocity)
    local v7 = math.clamp((v3 - v1) * MOUSE_PITCH_TRACK_P, -MOUSE_PITCH_MAX_RATE, MOUSE_PITCH_MAX_RATE)
    v3 = math.clamp((v4 - v5) * MOUSE_ROLL_TRACK_P, -MOUSE_ROLL_MAX_RATE, MOUSE_ROLL_MAX_RATE)

    return v7 * v2 + (v7 - v6.X) * MOUSE_CYCLIC_RATE_FB,
        v3 * v2 + (v3 - v6.Z) * MOUSE_CYCLIC_RATE_FB, v6
end

function u10:_createCrosshairs() -- Line: 192; upvalues: HudLine (val)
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
    self._velocityLine = HudLine.new(
        ScreenGui,
        {thickness = 2, color = Color3.fromRGB(0, 255, 0)}
    )
    self._rollLine = HudLine.new(
        ScreenGui,
        {name = "RollIndicator", thickness = 2, color = Color3.fromRGB(255, 255, 255)}
    )
    self._sideLineLeft = HudLine.new(
        ScreenGui,
        {name = "RollSideLeft", thickness = 2, color = Color3.fromRGB(255, 255, 255)}
    )
    self._sideLineRight = HudLine.new(
        ScreenGui,
        {name = "RollSideRight", thickness = 2, color = Color3.fromRGB(255, 255, 255)}
    )
end

function u10:_getVelocityMarkerPos() -- Line: 254
    local v1 = self.camera.ViewportSize / 2

    if not self.aircraft then
        return v1, false
    end

    local AssemblyLinearVelocity = self.aircraft.AssemblyLinearVelocity

    if AssemblyLinearVelocity.Magnitude < 0.001 then
        return v1, false
    end

    local v2, v3 = self.camera:WorldToViewportPoint(self.aircraft.Position + AssemblyLinearVelocity.Unit * 10000)

    if v3 and not (v2.Z <= 0) then
        return (Vector2.new(v2.X, v2.Y)), true
    end

    return v1, false
end

function u10:_updateRollIndicator() -- Line: 271
    if not self._rollLine then
        return
    end

    if self.aircraft and self.camera then
        local v1 = self.camera.ViewportSize / 2
        local v2 = self.camera.ViewportSize.Y * self._rollIndicatorFraction
        local CFrame_2 = self.aircraft.CFrame

        self._rollLine:UpdateBar(v1, v2, -(math.deg((math.atan2(CFrame_2.RightVector.Y, CFrame_2.UpVector.Y)))))

        return
    end

    self._rollLine:SetVisible(false)
end

function u10:_updateSideLines() -- Line: 283
    if self._sideLineLeft and self._sideLineRight then
        if not self.camera then
            self._sideLineLeft:SetVisible(false)
            self._sideLineRight:SetVisible(false)

            return
        end

        local v1 = self.camera.ViewportSize / 2
        local Y = self.camera.ViewportSize.Y
        local v2 = Y * self._sideLineLengthFraction
        local v3 = Y * self._sideLineGapFraction + v2 * 0.5

        self._sideLineLeft:UpdateBar(v1 - Vector2.new(v3, 0), v2, 0)
        self._sideLineRight:UpdateBar(v1 + Vector2.new(v3, 0), v2, 0)
    end
end

function u10:_updateCrosshairs() -- Line: 299
    if self._crosshairGui and self.camera and _G.freecam ~= false then
        local v1, v2
        self:_updateRollIndicator()
        self:_updateSideLines()
        self._rollLine:SetVisible(false)
        self._sideLineLeft:SetVisible(false)
        self._sideLineRight:SetVisible(false)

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

            if not showSpeed then
                if self._velocityVectorFrame then
                    self._velocityVectorFrame.Visible = false
                end
            elseif self._velocityVectorFrame then
                v1, v2 = self:_getVelocityMarkerPos()
                self._velocityVectorFrame.Position = UDim2.fromOffset(v1.X, v1.Y)
                self._velocityVectorFrame.Visible = v2
            elseif self._velocityVectorFrame then
                self._velocityVectorFrame.Visible = false
            end

            self._velocityLine:SetVisible(false)

            return
        end

        v1, v2 = self.camera:WorldToViewportPoint((self:GetMouseAimPos()))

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

        local showSpeed_2 = true

        if self.avionics then
            showSpeed_2 = self.avionics:GetGUICapabilities().showSpeed
        end

        if not showSpeed_2 then
            self._velocityVectorFrame.Visible = false
        else
            local v5, v6 = self:_getVelocityMarkerPos()
            self._velocityVectorFrame.Position = UDim2.fromOffset(v5.X, v5.Y)
            self._velocityVectorFrame.Visible = v6
        end

        self._velocityLine:SetVisible(false)

        return
    end

    if self._mouseAimFrame then
        self._mouseAimFrame.Visible = false
        self._boresightFrame.Visible = false
        self._velocityVectorFrame.Visible = false

        self._velocityLine:SetVisible(false)
        self._rollLine:SetVisible(false)
        self._sideLineLeft:SetVisible(false)
        self._sideLineRight:SetVisible(false)
    end
end

function u10:_destroyCrosshairs() -- Line: 371
    if self._crosshairGui then
        if self._velocityLine then
            self._velocityLine:Destroy()

            self._velocityLine = nil
        end

        if self._rollLine then
            self._rollLine:Destroy()

            self._rollLine = nil
        end

        if self._sideLineLeft then
            self._sideLineLeft:Destroy()

            self._sideLineLeft = nil
        end

        if self._sideLineRight then
            self._sideLineRight:Destroy()

            self._sideLineRight = nil
        end

        if self._climbIndicator then
            self._climbIndicator:Destroy()

            self._climbIndicator = nil
        end

        self._crosshairGui:Destroy()

        self._crosshairGui = nil
        self._mouseAimFrame = nil
        self._boresightFrame = nil
        self._velocityVectorFrame = nil
    end
end

function u10:_updateZoom(a2) -- Line: 401; types: self: table, a2: number
    if not self.camera then
        return
    end

    local _currentFOV = self._currentFOV
    self._currentFOV = _currentFOV
        + (self._targetFOV - _currentFOV) * (1 - math.exp(-self.zoomSpeed * a2))
    self.camera.FieldOfView = self._currentFOV
end

function u10:_updateChaseCamera(a2) -- Line: 407; types: self: table, a2: number
    if self.aircraft and self.camera then
        local Unit, v1
        local CHASE_SMOOTH = self.CONFIG and self.CONFIG.CHASE_SMOOTH or 4
        local CHASE_PITCH_LAG = self.CONFIG and self.CONFIG.CHASE_PITCH_LAG or 0.4
        local CFrame_2 = self.aircraft.CFrame
        local LookVector = CFrame_2.LookVector
        local UpVector = CFrame_2.UpVector
        local v2 = Vector3.new(LookVector.X, 0, LookVector.Z)
        local Magnitude = v2.Magnitude

        if not (Magnitude > 0.01) then
            Unit = LookVector
        else
            v1 = LookVector.Y * CHASE_PITCH_LAG
            Unit = Vector3.new(v2.X / Magnitude, v1, v2.Z / Magnitude).Unit
        end

        local Unit_2 = (Unit:Cross(UpVector).Unit:Cross(Unit)).Unit
        local v3 = CFrame.lookAt(Vector3.new(0, 0, 0), Unit, Unit_2)

        if not self._chaseInitialized then
            self._chaseCF = v3
            self._chaseInitialized = true
        end

        self._chaseCF = self._chaseCF:Lerp(v3, 1 - (math.exp(-CHASE_SMOOTH * a2)))
        local Position = self.aircraft.Position
        v1 = self._chaseCF:VectorToWorldSpace(self.cameraOffset)

        self:_setCamera(self._chaseCF + Position + v1)
    end
end

function u10:_updateCameraMode(a2) -- Line: 444; types: self: table, a2: number
    local v1

    if not self.camera then
        return
    end

    if self._yoke:IsEnabled() and self._yokeFreeLook then
        self._yokeFreeLookSmoothCF = self._yokeFreeLookSmoothCF:Lerp(self._yokeFreeLookCF, 1 - (math.exp(-self.cameraSmoothSpeed * a2)))
    end

    if self._isCockpitView and self.camPart then
        if self._yoke:IsEnabled() then
            local Position = self.camPart.Position
            v1 = self.camPart.CFrame.Rotation * self._yokeFreeLookSmoothCF.Rotation

            self:_setCamera((CFrame.new(Position)) * v1)

            return
        end

        if self._isFreeLook then
            self:_setCamera((CFrame.new(self.camPart.Position)) * self._cameraRigCF.Rotation)
            return
        end

        self:_setCamera(self.camPart.CFrame)

        return
    end

    if not self._yoke:IsEnabled() then
        self:_updateCameraPosition()
        return
    end

    if not self._yokeFreeLook then
        self:_updateChaseCamera(a2)
        return
    end

    local Position_2 = self.aircraft.Position
    v1 = self._yokeFreeLookSmoothCF:VectorToWorldSpace(self.cameraOffset)

    self:_setCamera(self._yokeFreeLookSmoothCF + Position_2 + v1)
end

function u10:_getAimDelta(a2)
    -- Line: 478
    -- upvalues: UserInputService (val), GyroAim (val)
    -- types: self: table, a2: number
    if shared.gunnerSightActive then
        return 0, 0
    end

    local isMobile = shared.isMobile
        or UserInputService.TouchEnabled and not UserInputService.MouseEnabled
    local zero = isMobile and Vector2.zero or UserInputService:GetMouseDelta()
    local AimTouchDelta = self.input:GetAimTouchDelta()
    local MOBILE_AIM_SENSITIVITY = self.CONFIG and self.CONFIG.MOBILE_AIM_SENSITIVITY or 1.5
    local v1 = zero.X + AimTouchDelta.X * MOBILE_AIM_SENSITIVITY
    local v2 = zero.Y + AimTouchDelta.Y * MOBILE_AIM_SENSITIVITY
    local v3 = self.input:GetAimStick()
    local v4 = (self.CONFIG and self.CONFIG.GAMEPAD_AIM_SENSITIVITY or 120) * a2
    local v5 = GyroAim.getDelta()
    local GYRO_AIM_SENSITIVITY = self.CONFIG and self.CONFIG.GYRO_AIM_SENSITIVITY or 1

    return -v1 * self.mouseSensitivity - v3.X * v4
        + math.deg(v5.X) * GYRO_AIM_SENSITIVITY,
        -v2 * self.mouseSensitivity + v3.Y * v4
            + math.deg(v5.Y) * GYRO_AIM_SENSITIVITY
end

function u10:_rotateRig(a2) -- Line: 499; types: self: table, a2: number
    local v1, v2, v3

    if not self.camera then
        return
    end

    if self._yoke:IsEnabled() then
        if not self._yokeFreeLook then
            return
        end

        v1, v2 = self:_getAimDelta(a2)
        v3 = CFrame.fromAxisAngle(self._yokeFreeLookCF.RightVector, (math.rad(v2)))
        self._yokeFreeLookCF = CFrame.fromAxisAngle(Vector3.new(0, 1, 0), (math.rad(v1)))
            * v3
            * self._yokeFreeLookCF

        return
    end

    v1, v2 = self:_getAimDelta(a2)
    v3 = CFrame.fromAxisAngle(self._cameraRigCF.RightVector, (math.rad(v2)))
    self._mouseAimCF = CFrame.fromAxisAngle(self._cameraRigCF.UpVector, (math.rad(v1)))
        * v3
        * self._mouseAimCF
    local UpVector = if not (0.9 < (math.abs(self._mouseAimCF.LookVector.Y))) then
        Vector3.new(0, 1, 0)
    else
        self._cameraRigCF.UpVector
    self._cameraRigCF = self._cameraRigCF:Lerp(CFrame.lookAt(Vector3.new(0, 0, 0), self._mouseAimCF.LookVector, UpVector), 1 - (math.exp(-self.cameraSmoothSpeed * a2)))
end

function u10:_applyAimMagnet(a2) -- Line: 526; types: self: table, a2: number
    if self._isCockpitView and self.camPart and self.camera then
        if not self._yoke:IsEnabled() and not self._isFreeLook then
            local LookVector = self.camPart.CFrame.LookVector
            local LookVector_2 = self._mouseAimCF.LookVector
            local v1 = LookVector_2:Cross(LookVector)

            if v1.Magnitude < 1e-05 then
                return
            end

            local v2 = math.acos((math.clamp(LookVector_2:Dot(LookVector), -1, 1)))
            local v3 = self.camera.ViewportSize.Y * 0.5
            local v4 = math.atan(self.camera.ViewportSize.Y * self._aimLimitFraction / v3 * (math.tan((math.rad(self._currentFOV)) * 0.5)))

            if v2 <= v4 then
                return
            end

            v3 = v2 - v4
            self._mouseAimCF = (CFrame.fromAxisAngle(v1.Unit, v3 * (1 - (math.exp(-(self._aimMagnetStrength * (1 + v3 / v4 * self._aimMagnetHardness)) * a2)))))
                * self._mouseAimCF
        end
    end
end

function u10:_getOffsetAimDirection() -- Line: 549
    local Y = self.camera.ViewportSize.Y
    local v1 = math.rad(self._currentFOV)
    local v2 = self.crosshairYOffset / Y * v1
    local LookVector = self._mouseAimCF.LookVector

    return CFrame.fromAxisAngle(self._mouseAimCF.RightVector, -v2):VectorToWorldSpace(LookVector).Unit
end

function u10:_updateCameraPosition() -- Line: 560
    if self.aircraft and self.camera then
        local Position = self.aircraft.Position
        local v1 = self._cameraRigCF:VectorToWorldSpace(self.cameraOffset)

        self:_setCamera(self._cameraRigCF + Position + v1)
    end
end

function u10:GetMouseAimPos() -- Line: 567
    if not self.aircraft then
        return (Vector3.new(0, 0, 0))
    end

    if self._isFreeLook then
        return self.aircraft.Position + self._frozenDirection * self.aimDistance
    end

    return self.aircraft.Position + (self:_getOffsetAimDirection()) * self.aimDistance
end

function u10:GetBoresightPos() -- Line: 577
    if not self.aircraft then
        return (Vector3.new(0, 0, 0))
    end

    return self.aircraft.Position
        + self.aircraft.CFrame.LookVector * self.aimDistance
end

function u10.GetVelocityVectorPos(a1) -- Line: 582
    if not a1.aircraft then
        return (Vector3.new(0, 0, 0))
    end

    local AssemblyLinearVelocity = a1.aircraft.AssemblyLinearVelocity

    if AssemblyLinearVelocity.Magnitude < 0.1 then
        return a1.aircraft.Position
            + a1.aircraft.CFrame.LookVector * a1.aimDistance
    end

    return a1.aircraft.Position + AssemblyLinearVelocity.Unit * a1.aimDistance
end

function u10:_updateCollective(a2) -- Line: 591; types: self: table, a2: number
    if _G.freecam == false then
        return
    end

    if self.hoverMode and self.hoverMode:IsEnabled() then
        return
    end

    local collective = self.input:GetAxes().collective

    if collective ~= 0 then
        self._collective = math.clamp(self._collective + collective * self._collectiveRate * a2, 0, 1)
    end
end

function u10.GetCollective(a1) -- Line: 601
    return a1._collective
end

function u10.GetControlInput(a1, a2) -- Line: 605; upvalues: computeHoverCascade (val)
    if a1.aircraft and _G.freecam ~= false then
        local v1, v2, v3, v4
        local v5 = a2 or 0.016666666666666666
        local PITCH_CLAMP = a1.CONFIG and a1.CONFIG.PITCH_CLAMP or 1
        local ROLL_CLAMP = a1.CONFIG and a1.CONFIG.ROLL_CLAMP or 1
        local YAW_CLAMP = a1.CONFIG and a1.CONFIG.YAW_CLAMP or 1
        local MANUAL_PITCH_GAIN = a1.CONFIG and a1.CONFIG.MANUAL_PITCH_GAIN or 2
        local MANUAL_ROLL_GAIN = a1.CONFIG and a1.CONFIG.MANUAL_ROLL_GAIN or 1
        local MANUAL_YAW_GAIN = a1.CONFIG and a1.CONFIG.MANUAL_YAW_GAIN or 1
        local MANUAL_RAMP_UP_SPEED = a1.CONFIG and a1.CONFIG.MANUAL_RAMP_UP_SPEED or 6
        local MANUAL_RAMP_DOWN_SPEED = a1.CONFIG and a1.CONFIG.MANUAL_RAMP_DOWN_SPEED or 100
        local Axes = a1.input:GetAxes()
        local v6 = Axes.pitch * MANUAL_PITCH_GAIN
        local v7 = Axes.roll * MANUAL_ROLL_GAIN
        local v8 = Axes.yaw * MANUAL_YAW_GAIN
        local v9 = math.abs(v6)
        local v10 = math.abs(a1._manualPitchInput) < v9 and MANUAL_RAMP_UP_SPEED
            or MANUAL_RAMP_DOWN_SPEED
        v9 = math.abs(v7)
        local v11 = math.abs(a1._manualRollInput) < v9 and MANUAL_RAMP_UP_SPEED
            or MANUAL_RAMP_DOWN_SPEED
        local v12 = math.abs(v8)
        v9 = math.abs(a1._manualYawInput) < v12 and MANUAL_RAMP_UP_SPEED
            or MANUAL_RAMP_DOWN_SPEED
        a1._manualPitchInput = a1._manualPitchInput
            + (v6 - a1._manualPitchInput) * math.min(v10 * v5, 1)
        a1._manualRollInput = a1._manualRollInput
            + (v7 - a1._manualRollInput) * math.min(v11 * v5, 1)
        a1._manualYawInput = a1._manualYawInput
            + (v8 - a1._manualYawInput) * math.min(v9 * v5, 1)
        v9 = true

        if not (0.01 < (math.abs(a1._manualPitchInput))) then
            v9 = true

            if not (0.01 < (math.abs(a1._manualRollInput))) then
                v9 = 0.01 < (math.abs(a1._manualYawInput))
            end
        end

        local hoverMode = a1.hoverMode
            and a1.hoverMode.IsAutoHover and a1.hoverMode:IsAutoHover()

        local function computeHoverMouseYaw(a1_2) -- Line: 639; upvalues: a1 (val)
            local MOUSE_YAW_TRACK_P = a1.CONFIG and a1.CONFIG.MOUSE_YAW_TRACK_P or 1.5
            local MOUSE_YAW_MAX_RATE = a1.CONFIG and a1.CONFIG.MOUSE_YAW_MAX_RATE or 1.2
            local MOUSE_YAW_RATE_FB = a1.CONFIG and a1.CONFIG.MOUSE_YAW_RATE_FB or 0
            local YAW_STABILITY = a1.CONFIG and a1.CONFIG.YAW_STABILITY or 0.4
            local TAIL_ROTOR_AUTHORITY = a1.CONFIG and a1.CONFIG.TAIL_ROTOR_AUTHORITY or 1
            local MOUSE_YAW_GAIN_MULTIPLIER = a1.CONFIG and a1.CONFIG.MOUSE_YAW_GAIN_MULTIPLIER
                or 1
            local v1 = a1.aircraft.CFrame:VectorToObjectSpace(((a1:GetMouseAimPos()) - a1.aircraft.Position).Unit)
            v1 = math.clamp(math.atan2(-v1.X, -v1.Z) * MOUSE_YAW_TRACK_P * MOUSE_YAW_GAIN_MULTIPLIER, -MOUSE_YAW_MAX_RATE, MOUSE_YAW_MAX_RATE)

            return v1 * YAW_STABILITY / math.max(TAIL_ROTOR_AUTHORITY, 0.1)
                + (v1 - a1_2.Y) * MOUSE_YAW_RATE_FB
        end

        if v9 then
            if not hoverMode then
                return (Vector3.new(a1._manualPitchInput, a1._manualYawInput, a1._manualRollInput))
            end

            a1.hoverMode:ReleaseHold()

            v12, v1, v2 = computeHoverCascade(a1.CONFIG, a1.aircraft, math.clamp(a1._manualPitchInput / math.max(MANUAL_PITCH_GAIN, 0.001), -1, 1), (math.clamp(a1._manualRollInput / math.max(MANUAL_ROLL_GAIN, 0.001), -1, 1)))

            return (Vector3.new(math.clamp(v12, -PITCH_CLAMP, PITCH_CLAMP), math.clamp((computeHoverMouseYaw(v2)) + a1._manualYawInput, -YAW_CLAMP, YAW_CLAMP), (math.clamp(v1, -ROLL_CLAMP, ROLL_CLAMP))))
        end

        if a1._yoke:IsEnabled() then
            if not hoverMode then
                return a1._yoke:GetControlVector(a1.CONFIG, a1.aircraft, PITCH_CLAMP, ROLL_CLAMP, YAW_CLAMP)
            end

            a1.hoverMode:ReleaseHold()

            v12, v1 = computeHoverCascade(a1.CONFIG, a1.aircraft, math.clamp(-a1._yoke:GetY(), -1, 1), (math.clamp(-a1._yoke:GetX(), -1, 1)))

            return (Vector3.new(math.clamp(v12, -PITCH_CLAMP, PITCH_CLAMP), math.clamp((a1._yoke:GetControlVector(a1.CONFIG, a1.aircraft, PITCH_CLAMP, ROLL_CLAMP, YAW_CLAMP)).Y, -YAW_CLAMP, YAW_CLAMP), (math.clamp(v1, -ROLL_CLAMP, ROLL_CLAMP))))
        end

        v8 = a1.aircraft.CFrame:VectorToObjectSpace(((a1:GetMouseAimPos()) - a1.aircraft.Position).Unit)
        local MOUSE_PITCH_GAIN_MULTIPLIER = a1.CONFIG and a1.CONFIG.MOUSE_PITCH_GAIN_MULTIPLIER
            or 1
        local MOUSE_ROLL_GAIN_MULTIPLIER = a1.CONFIG and a1.CONFIG.MOUSE_ROLL_GAIN_MULTIPLIER
            or 1
        local MOUSE_YAW_GAIN_MULTIPLIER = a1.CONFIG and a1.CONFIG.MOUSE_YAW_GAIN_MULTIPLIER or 1
        local AssemblyLinearVelocity = a1.aircraft.AssemblyLinearVelocity
        v12 = math.clamp((math.abs((a1.aircraft.CFrame:VectorToObjectSpace(AssemblyLinearVelocity)).Z)) / 3.57 * 1.94384 / 10, 0, 1)
        local MOUSE_YAW_TRACK_P = a1.CONFIG and a1.CONFIG.MOUSE_YAW_TRACK_P or 2.5
        local MOUSE_YAW_MAX_RATE = a1.CONFIG and a1.CONFIG.MOUSE_YAW_MAX_RATE or 2
        local MOUSE_YAW_RATE_FB = a1.CONFIG and a1.CONFIG.MOUSE_YAW_RATE_FB or 0.25
        local YAW_STABILITY = a1.CONFIG and a1.CONFIG.YAW_STABILITY or 0.4
        local TAIL_ROTOR_AUTHORITY = a1.CONFIG and a1.CONFIG.TAIL_ROTOR_AUTHORITY or 1
        local MOUSE_PITCH_TRACK_P = a1.CONFIG and a1.CONFIG.MOUSE_PITCH_TRACK_P or 2.5
        local MOUSE_PITCH_MAX_RATE = a1.CONFIG and a1.CONFIG.MOUSE_PITCH_MAX_RATE or 1.5
        local MOUSE_ROLL_TRACK_P = a1.CONFIG and a1.CONFIG.MOUSE_ROLL_TRACK_P or 2.5
        local MOUSE_ROLL_MAX_RATE = a1.CONFIG and a1.CONFIG.MOUSE_ROLL_MAX_RATE or 2
        local MOUSE_CYCLIC_RATE_FB = a1.CONFIG and a1.CONFIG.MOUSE_CYCLIC_RATE_FB or 0.25
        local v13 = (a1.CONFIG and a1.CONFIG.CYCLIC_DAMPING or 0.7)
            / math.max(a1.CONFIG and a1.CONFIG.CYCLIC_AUTHORITY or 1.6, 0.1)
        local v14 = a1.aircraft.CFrame:VectorToObjectSpace(a1.aircraft.AssemblyAngularVelocity)
        local v15 = math.atan2(-v8.X, -v8.Z)
        local v16 = math.clamp(v15 * MOUSE_YAW_TRACK_P * MOUSE_YAW_GAIN_MULTIPLIER, -MOUSE_YAW_MAX_RATE, MOUSE_YAW_MAX_RATE)
        v1 = v16 * YAW_STABILITY / math.max(TAIL_ROTOR_AUTHORITY, 0.1)
            + (v16 - v14.Y) * MOUSE_YAW_RATE_FB
        local v17 = nil
        local v18 = nil

        if a1.hoverMode and a1.hoverMode.IsAutoHover and a1.hoverMode:IsAutoHover() then
            v3, v4 = a1.hoverMode:CalculateTargetTilt(a1.aircraft.Position.X, a1.aircraft.Position.Z, AssemblyLinearVelocity.X, AssemblyLinearVelocity.Z, a1.aircraft.CFrame)
            v17 = v3
            v18 = v4
        end

        if not v18 then
            v3 = math.clamp(math.asin((math.clamp(v8.Y, -1, 1))) * MOUSE_PITCH_TRACK_P * MOUSE_PITCH_GAIN_MULTIPLIER, -MOUSE_PITCH_MAX_RATE, MOUSE_PITCH_MAX_RATE)
        else
            local LookVector = a1.aircraft.CFrame.LookVector
            v3 = math.clamp((v18 - math.atan2(LookVector.Y, (math.sqrt(LookVector.X ^ 2 + LookVector.Z ^ 2)))) * MOUSE_PITCH_TRACK_P, -MOUSE_PITCH_MAX_RATE, MOUSE_PITCH_MAX_RATE)
        end

        local v19 = v3 * v13 + (v3 - v14.X) * MOUSE_CYCLIC_RATE_FB
        local MOUSE_MAX_BANK_DEG = a1.CONFIG and a1.CONFIG.MOUSE_MAX_BANK_DEG or 60
        local MOUSE_BANK_PER_YAW = a1.CONFIG and a1.CONFIG.MOUSE_BANK_PER_YAW or 1
        local RightVector = a1.aircraft.CFrame.RightVector
        v2 = math.atan2(RightVector.Y, (math.sqrt(RightVector.X ^ 2 + RightVector.Z ^ 2)))
        local v20 = math.abs(v2)
        v11 = math.rad(MOUSE_MAX_BANK_DEG)
        v17 = math.clamp(((if not v17 then math.clamp(v15 * MOUSE_BANK_PER_YAW, -v11, v11) * v12 else v17) - v2) * MOUSE_ROLL_TRACK_P * MOUSE_ROLL_GAIN_MULTIPLIER, -MOUSE_ROLL_MAX_RATE, MOUSE_ROLL_MAX_RATE)
        v4 = v17 * v13 + (v17 - v14.Z) * MOUSE_CYCLIC_RATE_FB
        local MOUSE_MAX_PITCH_DEG = a1.CONFIG and a1.CONFIG.MOUSE_MAX_PITCH_DEG or 8
        local MOUSE_PITCH_LIMIT_SOFTNESS = a1.CONFIG and a1.CONFIG.MOUSE_PITCH_LIMIT_SOFTNESS
            or 2
        local MOUSE_PITCH_LIMIT_BANK_DEG = a1.CONFIG and a1.CONFIG.MOUSE_PITCH_LIMIT_BANK_DEG
            or 8
        v15 = math.clamp((math.deg(v20) - MOUSE_PITCH_LIMIT_BANK_DEG) / math.max(MOUSE_MAX_BANK_DEG - MOUSE_PITCH_LIMIT_BANK_DEG, 1), 0, 1)

        if v15 > 0 and not v18 then
            local LookVector_2 = a1.aircraft.CFrame.LookVector
            v3 = math.atan2(LookVector_2.Y, (math.sqrt(LookVector_2.X ^ 2 + LookVector_2.Z ^ 2)))
            local v21 = math.rad(MOUSE_MAX_PITCH_DEG)
            local v22 = math.rad((math.max(MOUSE_MAX_PITCH_DEG - MOUSE_PITCH_LIMIT_SOFTNESS, 0)))
            local v23 = math.abs(v3)

            if v22 < v23 then
                local v24 = math.sign(v3)

                if 0 < v19 * v24 then
                    v19 = v19
                        * (1
                            - math.clamp((v23 - v22) / math.max(v21 - v22, 0.0001), 0, 1)
                                * v15)

                    if v21 <= v23 then
                        v19 = v19 + math.clamp(-(v23 - v21) * v24 * 4 * v15, -1, 1)
                    end
                end
            end
        end

        return (Vector3.new(math.clamp(v19, -PITCH_CLAMP, PITCH_CLAMP), math.clamp(v1, -YAW_CLAMP, YAW_CLAMP), (math.clamp(v4, -ROLL_CLAMP, ROLL_CLAMP))))
    end

    return (Vector3.new(0, 0, 0))
end

function u10:_update(a2, a3)
    -- Line: 791
    -- upvalues: UserInputService (val)
    -- types: self: table, a2: number, a3: boolean?
    self.input:Update()

    local v1 = _G.freecam == true

    if not self._wasInHelicopter and v1 then
        local Default_2, isMobile_2
        self._isZoomed = false
        local cockpitViewFOV = self._isCockpitView and self.cockpitViewFOV or self.normalFOV
        self._targetFOV = cockpitViewFOV
        self._prevVy = self.aircraft and self.aircraft.AssemblyLinearVelocity.Y or 0
        self._vertAccel = 0
        self.camera.CameraType = Enum.CameraType.Scriptable

        if not self._yoke:IsEnabled() then
            if not self._yoke:IsEnabled() then
                if _G.qonsoleshowing then
                    Default_2 = Enum.MouseBehavior.Default
                elseif not _G.vehicleselectorshowing then
                    isMobile_2 = shared.isMobile
                        or UserInputService.TouchEnabled and not UserInputService.MouseEnabled
                    Default_2 = isMobile_2 and Enum.MouseBehavior.Default
                        or Enum.MouseBehavior.LockCenter
                else
                    Default_2 = Enum.MouseBehavior.Default
                end

                UserInputService.MouseBehavior = Default_2
            end
        elseif not self._yokeFreeLook then
            local Default

            if _G.qonsoleshowing then
                Default = Enum.MouseBehavior.Default
            elseif not _G.vehicleselectorshowing then
                local isMobile = shared.isMobile
                    or UserInputService.TouchEnabled and not UserInputService.MouseEnabled
                Default = isMobile and Enum.MouseBehavior.Default
                    or Enum.MouseBehavior.LockCenter
            else
                Default = Enum.MouseBehavior.Default
            end

            UserInputService.MouseBehavior = Default
        elseif not self._yoke:IsEnabled() then
            if _G.qonsoleshowing then
                Default_2 = Enum.MouseBehavior.Default
            elseif not _G.vehicleselectorshowing then
                isMobile_2 = shared.isMobile
                    or UserInputService.TouchEnabled and not UserInputService.MouseEnabled
                Default_2 = isMobile_2 and Enum.MouseBehavior.Default
                    or Enum.MouseBehavior.LockCenter
            else
                Default_2 = Enum.MouseBehavior.Default
            end

            UserInputService.MouseBehavior = Default_2
        end
    end

    self._wasInHelicopter = v1

    if _G.freecam == false then
        return
    end

    self:_updateCollective(a2)
    self._yoke:Update(a2, self.CONFIG)
    self:_rotateRig(a2)
    self:_applyAimMagnet(a2)

    if not a3 then
        self:_updateCameraMode(a2)
        self:_updateZoom(a2)
    end

    self:_updateCrosshairs()
end

function u10:_onFreeLookPressed() -- Line: 827; upvalues: UserInputService (val)
    local Default

    if not self._yoke:IsEnabled() then
        self._freeLookPressTime = tick()

        if self._freeLookToggled then
            self._freeLookToggled = false
            self._isFreeLook = false
            self._mouseAimCF = CFrame.lookAt(Vector3.new(0, 0, 0), self._frozenDirection)

            return
        end

        self._isFreeLook = true
        self._frozenDirection = self._mouseAimCF.LookVector

        return
    end

    local v1 = tick()
    local v2 = v1 - self._yokeFreeLookLastTap
    self._yokeFreeLookLastTap = v1

    if v2 < self._yokeFreeLookDoubleTapWindow then
        self._yokeFreeLookCF = CFrame.new()
        self._yokeFreeLookSmoothCF = CFrame.new()
        self._yokeFreeLook = false

        return
    end

    self._yokeFreeLook = true
    self._yokeFreeLookSmoothCF = self._yokeFreeLookCF

    self._yoke:Freeze()

    if _G.qonsoleshowing then
        Default = Enum.MouseBehavior.Default
    elseif not _G.vehicleselectorshowing then
        local isMobile = shared.isMobile
            or UserInputService.TouchEnabled and not UserInputService.MouseEnabled
        Default = isMobile and Enum.MouseBehavior.Default or Enum.MouseBehavior.LockCenter
    else
        Default = Enum.MouseBehavior.Default
    end

    UserInputService.MouseBehavior = Default
end

function u10:_onFreeLookReleased() -- Line: 855; upvalues: UserInputService (val)
    local Default

    if not self._yoke:IsEnabled() then
        if tick() - self._freeLookPressTime < self._freeLookTapMax then
            if not self._isFreeLook then
                return
            end

            self._freeLookToggled = true

            return
        end

        self._isFreeLook = false
        self._freeLookToggled = false
        self._mouseAimCF = CFrame.lookAt(Vector3.new(0, 0, 0), self._frozenDirection)

        return
    end

    self._yokeFreeLook = false
    self._yoke:Unfreeze()

    if _G.qonsoleshowing then
        Default = Enum.MouseBehavior.Default
    elseif not _G.vehicleselectorshowing then
        local isMobile = shared.isMobile
            or UserInputService.TouchEnabled and not UserInputService.MouseEnabled
        Default = isMobile and Enum.MouseBehavior.Default or Enum.MouseBehavior.LockCenter
    else
        Default = Enum.MouseBehavior.Default
    end

    UserInputService.MouseBehavior = Default
end

function u10:_onZoomPressed() -- Line: 874
    self._isZoomed = true
    self._targetFOV = self.zoomFOV
end

function u10:_onZoomReleased() -- Line: 879
    self._isZoomed = false
    local cockpitViewFOV = self._isCockpitView and self.cockpitViewFOV or self.normalFOV
    self._targetFOV = cockpitViewFOV
end

function u10:_onCockpitPressed() -- Line: 884
    self._cockpitHoldThread = task.delay(
        self._cockpitHoldReq,
        function() -- Line: 885; upvalues: self (val)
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

function u10:_onCockpitReleased() -- Line: 896
    if self._cockpitHoldThread then
        game.ReplicatedStorage.heliscout:Fire()
        task.cancel(self._cockpitHoldThread)

        self._cockpitHoldThread = nil
    end
end

function u10:_onHoverCycle() -- Line: 904
    if self.hoverMode and self.aircraft then
        local Position = self.aircraft.Position
        local v1, v2 = self.hoverMode:CycleMode(Position.Y, Position.X, Position.Z)

        if not v1 and v2 then
            self._collective = v2
        end
    end
end

function u10:_onYokeToggle() -- Line: 914
    if _G.freecam == false then
        return
    end

    if not self._yoke:IsEnabled() then
        self._yokeFreeLookCF = CFrame.new()
        self._yokeFreeLookSmoothCF = CFrame.new()
        self._yokeFreeLook = false

        self._yoke:Enable()

        return
    end

    self._yokeFreeLook = false
    self._yokeFreeLookCF = CFrame.new()
    self._yokeFreeLookSmoothCF = CFrame.new()
    self._yokeFreeLookLastTap = 0

    self._yoke:Unfreeze()
    self._yoke:Disable()

    self._chaseInitialized = false
    local v1 = CFrame.lookAt(Vector3.new(0, 0, 0), self.aircraft.CFrame.LookVector)
    self._mouseAimCF = v1
    self._cameraRigCF = v1
end

function u10:_onInputBegan(a2, a3)
    -- Line: 935
    -- upvalues: UserInputService (val)
    -- types: self: table, a2: userdata, a3: boolean
    if a3 then
        return
    end

    if a2.KeyCode == Enum.KeyCode.LeftAlt
        or a2.KeyCode == Enum.KeyCode.RightAlt then
        UserInputService.MouseBehavior = Enum.MouseBehavior.Default
        self.camera.CameraType = Enum.CameraType.Scriptable
    end
end

function u10:_onInputEnded(a2, a3)
    -- Line: 944
    -- upvalues: UserInputService (val)
    -- types: self: table, a2: userdata, a3: boolean
    if a2.KeyCode == Enum.KeyCode.LeftAlt
        or a2.KeyCode == Enum.KeyCode.RightAlt then
        if not self._yoke:IsEnabled() then
            local Default

            if _G.qonsoleshowing then
                Default = Enum.MouseBehavior.Default
            elseif not _G.vehicleselectorshowing then
                local isMobile = shared.isMobile
                    or UserInputService.TouchEnabled and not UserInputService.MouseEnabled
                Default = isMobile and Enum.MouseBehavior.Default
                    or Enum.MouseBehavior.LockCenter
            else
                Default = Enum.MouseBehavior.Default
            end

            UserInputService.MouseBehavior = Default
        end

        self.camera.CameraType = Enum.CameraType.Scriptable
    end
end

function u10:Start() -- Line: 953; upvalues: UserInputService (val), RunService (val)
    local Default

    if self.aircraft then
        self._mouseAimCF = CFrame.lookAt(Vector3.new(0, 0, 0), self.aircraft.CFrame.LookVector)
        self._cameraRigCF = self._mouseAimCF
    end

    local v1 = UserInputService

    if _G.qonsoleshowing then
        Default = Enum.MouseBehavior.Default
    elseif not _G.vehicleselectorshowing then
        local isMobile = shared.isMobile
            or UserInputService.TouchEnabled and not UserInputService.MouseEnabled
        Default = isMobile and Enum.MouseBehavior.Default or Enum.MouseBehavior.LockCenter
    else
        Default = Enum.MouseBehavior.Default
    end

    v1.MouseBehavior = Default
    self.camera.CameraType = Enum.CameraType.Scriptable

    if self.camera then
        self.camera.FieldOfView = self.normalFOV
    end

    self:_createCrosshairs()
    self._yoke:Start()

    self.input:OnPressed(
        "helihover",
        function() -- Line: 969; upvalues: self (val)
            self:_onHoverCycle()
        end
    )

    self.input:OnPressed(
        "heliyoke",
        function() -- Line: 970; upvalues: self (val)
            self:_onYokeToggle()
        end
    )

    function self._sharedHoverCycle() -- Line: 972; upvalues: self (val)
        self:_onHoverCycle()
    end

    shared.cycleHeliHover = self._sharedHoverCycle

    self.input:OnPressed(
        "helifreelook",
        function() -- Line: 976; upvalues: self (val)
            self:_onFreeLookPressed()
        end
    )

    self.input:OnReleased(
        "helifreelook",
        function() -- Line: 977; upvalues: self (val)
            self:_onFreeLookReleased()
        end
    )

    self.input:OnPressed(
        "helicockpit",
        function() -- Line: 978; upvalues: self (val)
            self:_onCockpitPressed()
        end
    )

    self.input:OnReleased(
        "helicockpit",
        function() -- Line: 979; upvalues: self (val)
            self:_onCockpitReleased()
        end
    )

    self.input:OnPressed(
        "helizoom",
        function() -- Line: 980; upvalues: self (val)
            self:_onZoomPressed()
        end
    )

    self.input:OnReleased(
        "helizoom",
        function() -- Line: 981; upvalues: self (val)
            self:_onZoomReleased()
        end
    )

    table.insert(
        self._connections,
        (UserInputService.InputBegan:Connect(function(a1, a2) -- Line: 983; upvalues: self (val)
            self:_onInputBegan(a1, a2)
        end))
    )

    table.insert(
        self._connections,
        (UserInputService.InputEnded:Connect(function(a1, a2) -- Line: 986; upvalues: self (val)
            self:_onInputEnded(a1, a2)
        end))
    )

    table.insert(
        self._connections,
        (UserInputService.WindowFocused:Connect(function() -- Line: 989; upvalues: self (val), UserInputService (upval)
            local v1

            if self._yoke:IsEnabled() and not self._yokeFreeLook then
                local Default
                v1 = UserInputService

                if _G.qonsoleshowing then
                    Default = Enum.MouseBehavior.Default
                elseif not _G.vehicleselectorshowing then
                    local isMobile = shared.isMobile
                        or UserInputService.TouchEnabled and not UserInputService.MouseEnabled
                    Default = isMobile and Enum.MouseBehavior.Default
                        or Enum.MouseBehavior.LockCenter
                else
                    Default = Enum.MouseBehavior.Default
                end

                v1.MouseBehavior = Default

                return
            end

            if not self._yoke:IsEnabled() then
                local Default_2
                v1 = UserInputService

                if _G.qonsoleshowing then
                    Default_2 = Enum.MouseBehavior.Default
                elseif not _G.vehicleselectorshowing then
                    local isMobile_2 = shared.isMobile
                        or UserInputService.TouchEnabled and not UserInputService.MouseEnabled
                    Default_2 = isMobile_2 and Enum.MouseBehavior.Default
                        or Enum.MouseBehavior.LockCenter
                else
                    Default_2 = Enum.MouseBehavior.Default
                end

                v1.MouseBehavior = Default_2
            end
        end))
    )

    table.insert(
        self._connections,
        (RunService.RenderStepped:Connect(function(a1) -- Line: 996; upvalues: self (val), UserInputService (upval)
            if shared.gunnerSightActive then
                self:_update(a1, true)
                return
            end

            local v1 = UserInputService
            local qonsoleshowing = _G.qonsoleshowing
                or _G.vehicleselectorshowing
                    or UserInputService:IsKeyDown(Enum.KeyCode.LeftAlt)
            v1.MouseIconEnabled = qonsoleshowing

            self:_update(a1)
        end))
    )
end

function u10.SetCollective(a1, a2) -- Line: 1007; types: a1: table, a2: number
    a1._collective = math.clamp(a2, 0, 1)
end

function u10:Stop() -- Line: 1011; upvalues: UserInputService (val)
    for i, j in self._connections do
        j:Disconnect()
    end

    table.clear(self._connections)

    if shared.cycleHeliHover == self._sharedHoverCycle then
        shared.cycleHeliHover = nil
    end

    self.input:Destroy()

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

function u10:Destroy() -- Line: 1036
    self:Stop()
end

return u10