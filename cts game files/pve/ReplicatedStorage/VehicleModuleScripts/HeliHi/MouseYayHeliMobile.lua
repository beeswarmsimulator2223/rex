-- Script path: game:GetService("ReplicatedStorage").VehicleModuleScripts.HeliHi.MouseYayHeliMobile
-- Decompile time: 96.24 ms

local UserInputService = game:GetService("UserInputService")
local RunService = game:GetService("RunService")
local u10 = {}
u10.__index = u10
local YokeSystem = require(script.YokeSystem)

function u10.new(a1) -- Line: 27; upvalues: u10 (val), YokeSystem (val); types: a1: table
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
    v1._gpAimX = 0
    v1._gpAimY = 0
    v1._gpAimSensitivity = v1.CONFIG and v1.CONFIG.GAMEPAD_AIM_SENSITIVITY or 120
    v1._gpFreeLookHeld = false
    v1._mobileGui = nil
    v1._mobileCollectiveUp = false
    v1._mobileCollectiveDown = false
    v1._mobileControls = nil

    return v1
end

local function dampCFrame(a1, a2, a3, a4) -- Line: 103; types: a1: userdata, a2: userdata, a3: number, a4: number
    return a1:Lerp(a2, 1 - (math.exp(-a3 * a4)))
end

local function dampNumber(a1, a2, a3, a4) -- Line: 107; types: a1: number, a2: number, a3: number, a4: number
    return a1 + (a2 - a1) * (1 - math.exp(-a3 * a4))
end

local function getBankAngle(a1) -- Line: 111; types: a1: userdata
    local RightVector = a1.RightVector
    return (math.atan2(RightVector.Y, (math.sqrt(RightVector.X ^ 2 + RightVector.Z ^ 2))))
end

local function applyCurve(a1, a2) -- Line: 116; types: a1: number, a2: number
    return math.sign(a1) * math.abs(a1) ^ a2
end

local function getGamepadAxis(a1) -- Line: 121; upvalues: UserInputService (val)
    for i, j in (UserInputService:GetGamepadState(Enum.UserInputType.Gamepad1)) do
        if j.KeyCode == a1 then
            return j.Position
        end
    end

    return (Vector3.new(0, 0, 0))
end

local function applyDeadzone(a1, a2) -- Line: 131; types: a1: number, a2: number
    if math.abs(a1) < a2 then
        return 0
    end

    return (a1 - math.sign(a1) * a2) / (1 - a2)
end

function u10:_createCrosshairs() -- Line: 136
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

function u10:_updateCrosshairs() -- Line: 194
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

function u10:_destroyCrosshairs() -- Line: 262
    if self._crosshairGui then
        self._crosshairGui:Destroy()

        self._crosshairGui = nil
        self._mouseAimFrame = nil
        self._boresightFrame = nil
        self._velocityVectorFrame = nil
    end
end

function u10:_initMobileControls() -- Line: 272
    local LocalPlayer = game.Players.LocalPlayer
    self._mobileControls = require((LocalPlayer:WaitForChild("PlayerScripts")):WaitForChild("PlayerModule")):GetControls()
end

function u10:_getMobileVector() -- Line: 278
    if not self._mobileControls then
        return Vector2.zero
    end

    local success, err = pcall(function() -- Line: 280; upvalues: self (val)
        return self._mobileControls:GetMoveVector()
    end)

    if success and err then
        local v1 = Vector2.new(err.X, err.Z)
        local Magnitude = v1.Magnitude

        if Magnitude > 1 then
            v1 = v1 / Magnitude
        end

        return v1
    end

    return Vector2.zero
end

function u10:_createMobileGui() -- Line: 288
    local PlayerGui = game.Players.LocalPlayer:WaitForChild("PlayerGui")
    local ScreenGui = Instance.new("ScreenGui")
    ScreenGui.Name = "FlightMobileControls"
    ScreenGui.ResetOnSpawn = false
    ScreenGui.IgnoreGuiInset = true
    ScreenGui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
    ScreenGui.Parent = PlayerGui
    local v1 = Instance.new("TextButton")
    v1.Name = "ColUp"
    v1.Size = UDim2.new(0, 70, 0, 70)
    v1.AnchorPoint = Vector2.new(1, 1)
    v1.Position = UDim2.new(1, -20, 1, -130)
    v1.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
    v1.BackgroundTransparency = 0.6
    v1.BorderSizePixel = 0
    v1.Text = "▲"
    v1.TextColor3 = Color3.fromRGB(255, 255, 255)
    v1.TextSize = 28
    v1.Font = Enum.Font.GothamBold
    v1.Parent = ScreenGui
    local v2 = Instance.new("UICorner", v1)
    v2.CornerRadius = UDim.new(0.2, 0)
    local TextButton = Instance.new("TextButton")
    TextButton.Name = "ColDown"
    TextButton.Size = UDim2.new(0, 70, 0, 70)
    TextButton.AnchorPoint = Vector2.new(1, 1)
    TextButton.Position = UDim2.new(1, -20, 1, -50)
    TextButton.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
    TextButton.BackgroundTransparency = 0.6
    TextButton.BorderSizePixel = 0
    TextButton.Text = "▼"
    TextButton.TextColor3 = Color3.fromRGB(255, 255, 255)
    TextButton.TextSize = 28
    TextButton.Font = Enum.Font.GothamBold
    TextButton.Parent = ScreenGui
    local v3 = Instance.new("UICorner", TextButton)
    v3.CornerRadius = UDim.new(0.2, 0)
    local TextButton_2 = Instance.new("TextButton")
    TextButton_2.Name = "ZoomBtn"
    TextButton_2.Size = UDim2.new(0, 60, 0, 60)
    TextButton_2.AnchorPoint = Vector2.new(1, 0)
    TextButton_2.Position = UDim2.new(1, -20, 0, 20)
    TextButton_2.BackgroundColor3 = Color3.fromRGB(200, 200, 255)
    TextButton_2.BackgroundTransparency = 0.5
    TextButton_2.BorderSizePixel = 0
    TextButton_2.Text = "🔍"
    TextButton_2.TextSize = 24
    TextButton_2.Font = Enum.Font.GothamBold
    TextButton_2.Parent = ScreenGui
    local v4 = Instance.new("UICorner", TextButton_2)
    v4.CornerRadius = UDim.new(0.2, 0)
    local TextButton_3 = Instance.new("TextButton")
    TextButton_3.Name = "HoverBtn"
    TextButton_3.Size = UDim2.new(0, 60, 0, 60)
    TextButton_3.AnchorPoint = Vector2.new(1, 0)
    TextButton_3.Position = UDim2.new(1, -20, 0, 90)
    TextButton_3.BackgroundColor3 = Color3.fromRGB(200, 255, 200)
    TextButton_3.BackgroundTransparency = 0.5
    TextButton_3.BorderSizePixel = 0
    TextButton_3.Text = "H"
    TextButton_3.TextColor3 = Color3.fromRGB(255, 255, 255)
    TextButton_3.TextSize = 24
    TextButton_3.Font = Enum.Font.GothamBold
    TextButton_3.Parent = ScreenGui
    local v5 = Instance.new("UICorner", TextButton_3)
    v5.CornerRadius = UDim.new(0.2, 0)
    self._mobileGui = ScreenGui

    v1.InputBegan:Connect(function(a1) -- Line: 359; upvalues: self (val)
        if a1.UserInputType == Enum.UserInputType.Touch then
            self._mobileCollectiveUp = true
        end
    end)

    v1.InputEnded:Connect(function(a1) -- Line: 364; upvalues: self (val)
        if a1.UserInputType == Enum.UserInputType.Touch then
            self._mobileCollectiveUp = false
        end
    end)

    TextButton.InputBegan:Connect(function(a1) -- Line: 369; upvalues: self (val)
        if a1.UserInputType == Enum.UserInputType.Touch then
            self._mobileCollectiveDown = true
        end
    end)

    TextButton.InputEnded:Connect(function(a1) -- Line: 374; upvalues: self (val)
        if a1.UserInputType == Enum.UserInputType.Touch then
            self._mobileCollectiveDown = false
        end
    end)

    TextButton_2.InputBegan:Connect(function(a1) -- Line: 380; upvalues: self (val)
        if a1.UserInputType == Enum.UserInputType.Touch then
            self._isZoomed = not self._isZoomed
            local zoomFOV = self._isZoomed and self.zoomFOV
                or self._isCockpitView and self.cockpitViewFOV or self.normalFOV
            self._targetFOV = zoomFOV
        end
    end)

    TextButton_3.InputBegan:Connect(function(a1) -- Line: 387; upvalues: self (val)
        if a1.UserInputType == Enum.UserInputType.Touch
            and self.hoverMode
            and self.aircraft then
            local v1, v2 = self.hoverMode:Toggle(self.aircraft.Position.Y, self.aircraft.Position.X, self.aircraft.Position.Z)

            if not v1 and v2 then
                self._collective = v2
            end
        end
    end)

    task.spawn(function() -- Line: 402; upvalues: self (val)
        self:_initMobileControls()
    end)
end

function u10:_destroyMobileGui() -- Line: 407
    if self._mobileGui then
        self._mobileGui:Destroy()

        self._mobileGui = nil
        self._mobileCollectiveUp = false
        self._mobileCollectiveDown = false
    end

    self._mobileControls = nil
end

function u10:_updateZoom(a2) -- Line: 417; types: self: table, a2: number
    if not self.camera then
        return
    end

    local _currentFOV = self._currentFOV
    self._currentFOV = _currentFOV
        + (self._targetFOV - _currentFOV) * (1 - math.exp(-self.zoomSpeed * a2))
    self.camera.FieldOfView = self._currentFOV
end

function u10:_updateCameraMode() -- Line: 423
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

function u10:_rotateRig(a2) -- Line: 450; upvalues: UserInputService (val); types: self: table, a2: number
    local Position, UpVector_2, X, fromAxisAngle_2, v1, v2, v3, v4, v5

    if not self.camera then
        return
    end

    if _G.LAST_INPUT ~= Enum.UserInputType.Gamepad1 then
        if _G.LAST_INPUT == Enum.UserInputType.Touch then
            v1 = self:_getMobileVector()
            local X_2 = v1.X
            local Y_2 = v1.Y
            v1 = (self.CONFIG and self.CONFIG.MOBILE_AIM_SENSITIVITY or 60) * a2

            if not self._yoke:IsEnabled() then
                v4 = CFrame.fromAxisAngle(self._cameraRigCF.RightVector, (math.rad(-Y_2 * v1)))
                self._mouseAimCF = CFrame.fromAxisAngle(self._cameraRigCF.UpVector, (math.rad(-X_2 * v1)))
                    * v4
                    * self._mouseAimCF
                local UpVector_4 = if not (0.9
                    < (math.abs(self._mouseAimCF.LookVector.Y))) then
                    Vector3.new(0, 1, 0)
                else
                    self._cameraRigCF.UpVector
                self._cameraRigCF = self._cameraRigCF:Lerp(CFrame.lookAt(Vector3.new(0, 0, 0), self._mouseAimCF.LookVector, UpVector_4), 1 - (math.exp(-self.cameraSmoothSpeed * a2)))

                return
            end

            if not self._yokeFreeLook then
                return
            end

            v4 = CFrame.fromAxisAngle(self._yokeFreeLookCF.RightVector, (math.rad(-Y_2 * v1)))
            local fromAxisAngle_6 = CFrame.fromAxisAngle
            v5 = -X_2 * v1
            self._yokeFreeLookCF = fromAxisAngle_6(Vector3.new(0, 1, 0), (math.rad(v5))) * v4
                * self._yokeFreeLookCF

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
        local UpVector_5 = if not (0.9 < (math.abs(self._mouseAimCF.LookVector.Y))) then
            Vector3.new(0, 1, 0)
        else
            self._cameraRigCF.UpVector
        self._cameraRigCF = self._cameraRigCF:Lerp(CFrame.lookAt(Vector3.new(0, 0, 0), self._mouseAimCF.LookVector, UpVector_5), 1 - (math.exp(-self.cameraSmoothSpeed * a2)))

        return
    end

    local Thumbstick2 = Enum.KeyCode.Thumbstick2
    v4 = UserInputService:GetGamepadState(Enum.UserInputType.Gamepad1)

    for i, j in v4 do
        if j.KeyCode == Thumbstick2 then
            Position = j.Position
            X = Position.X
            v2 = if not ((math.abs(X)) < 0.12) then (X - math.sign(X) * 0.12) / 0.88 else 0
            v4 = -Position.Y
            v3 = if not ((math.abs(v4)) < 0.12) then
                (v4 - math.sign(v4) * 0.12) / 0.88
            else
                0
            v1 = self._gpAimSensitivity * a2

            if not self._yoke:IsEnabled() then
                v4 = CFrame.fromAxisAngle(self._cameraRigCF.RightVector, (math.rad(v3 * v1)))
                self._mouseAimCF = CFrame.fromAxisAngle(self._cameraRigCF.UpVector, (math.rad(v2 * v1)))
                    * v4
                    * self._mouseAimCF
                UpVector_2 = if not (0.9 < (math.abs(self._mouseAimCF.LookVector.Y))) then
                    Vector3.new(0, 1, 0)
                else
                    self._cameraRigCF.UpVector
                self._cameraRigCF = self._cameraRigCF:Lerp(CFrame.lookAt(Vector3.new(0, 0, 0), self._mouseAimCF.LookVector, UpVector_2), 1 - (math.exp(-self.cameraSmoothSpeed * a2)))

                return
            end

            if not self._gpFreeLookHeld then
                return
            end

            v4 = CFrame.fromAxisAngle(self._yokeFreeLookCF.RightVector, (math.rad(v3 * v1)))
            fromAxisAngle_2 = CFrame.fromAxisAngle
            v5 = v2 * v1
            self._yokeFreeLookCF = fromAxisAngle_2(Vector3.new(0, 1, 0), (math.rad(v5))) * v4
                * self._yokeFreeLookCF

            return
        end
    end

    X = (Vector3.new(0, 0, 0)).X
    v2 = if not ((math.abs(X)) < 0.12) then (X - math.sign(X) * 0.12) / 0.88 else 0
    v4 = -Position.Y
    v3 = if not ((math.abs(v4)) < 0.12) then (v4 - math.sign(v4) * 0.12) / 0.88 else 0
    v1 = self._gpAimSensitivity * a2

    if not self._yoke:IsEnabled() then
        v4 = CFrame.fromAxisAngle(self._cameraRigCF.RightVector, (math.rad(v3 * v1)))
        self._mouseAimCF = CFrame.fromAxisAngle(self._cameraRigCF.UpVector, (math.rad(v2 * v1)))
            * v4
            * self._mouseAimCF
        UpVector_2 = if not (0.9 < (math.abs(self._mouseAimCF.LookVector.Y))) then
            Vector3.new(0, 1, 0)
        else
            self._cameraRigCF.UpVector
        self._cameraRigCF = self._cameraRigCF:Lerp(CFrame.lookAt(Vector3.new(0, 0, 0), self._mouseAimCF.LookVector, UpVector_2), 1 - (math.exp(-self.cameraSmoothSpeed * a2)))

        return
    end

    if not self._gpFreeLookHeld then
        return
    end

    v4 = CFrame.fromAxisAngle(self._yokeFreeLookCF.RightVector, (math.rad(v3 * v1)))
    fromAxisAngle_2 = CFrame.fromAxisAngle
    v5 = v2 * v1
    self._yokeFreeLookCF = fromAxisAngle_2(Vector3.new(0, 1, 0), (math.rad(v5))) * v4
        * self._yokeFreeLookCF
end

function u10:_getOffsetAimDirection() -- Line: 533
    local Y = self.camera.ViewportSize.Y
    local v1 = math.rad(self._currentFOV)
    local v2 = self.crosshairYOffset / Y * v1
    local LookVector = self._mouseAimCF.LookVector

    return CFrame.fromAxisAngle(self._mouseAimCF.RightVector, -v2):VectorToWorldSpace(LookVector).Unit
end

function u10:_updateCameraPosition() -- Line: 544
    if self.aircraft and self.camera then
        local Position = self.aircraft.Position
        local v1 = self._cameraRigCF:VectorToWorldSpace(self.cameraOffset)
        self.camera.CFrame = self._cameraRigCF + Position + v1
    end
end

function u10:GetMouseAimPos() -- Line: 551
    if not self.aircraft then
        return (Vector3.new(0, 0, 0))
    end

    if self._isFreeLook then
        return self.aircraft.Position + self._frozenDirection * self.aimDistance
    end

    return self.aircraft.Position + (self:_getOffsetAimDirection()) * self.aimDistance
end

function u10:GetBoresightPos() -- Line: 561
    if not self.aircraft then
        return (Vector3.new(0, 0, 0))
    end

    return self.aircraft.Position
        + self.aircraft.CFrame.LookVector * self.aimDistance
end

function u10:GetVelocityVectorPos() -- Line: 566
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

function u10:_updateCollective(a2) -- Line: 575; upvalues: UserInputService (val); types: self: table, a2: number
    if _G.freecam == false then
        return
    end

    if self.hoverMode and self.hoverMode:IsEnabled() then
        return
    end

    if _G.LAST_INPUT ~= Enum.UserInputType.Gamepad1 then
        if _G.LAST_INPUT == Enum.UserInputType.Touch then
            if self._mobileCollectiveUp then
                self._collective = math.min(1, self._collective + self._collectiveRate * a2)
                return
            end

            if self._mobileCollectiveDown then
                self._collective = math.max(0, self._collective - self._collectiveRate * a2)
            end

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

        return
    end

    local Z_2 = 0
    local Z = 0
    local v3 = (UserInputService:GetGamepadState(Enum.UserInputType.Gamepad1))
    local v4 = nil
    local v5 = nil
    local v6, v7 = self, a2

    for i, j in v3, v4, v5 do
        if j.KeyCode == Enum.KeyCode.ButtonR2 then
            Z = j.Position.Z
        end

        if j.KeyCode == Enum.KeyCode.ButtonL2 then
            Z_2 = j.Position.Z
        end
    end

    if Z > 0.1 then
        v6._collective = math.min(1, v6._collective + v6._collectiveRate * v7 * Z)
        return
    end

    if Z_2 > 0.1 then
        v6._collective = math.max(0, v6._collective - v6._collectiveRate * v7 * Z_2)
    end
end

function u10.GetCollective(a1) -- Line: 613
    return a1._collective
end

function u10.GetControlInput(a1, a2) -- Line: 617; upvalues: UserInputService (val)
    if a1.aircraft and _G.freecam ~= false then
        local v1, v2, v3, v4, v5, v6, v7, v8, v9, v10
        local v11 = a2 or 0.016666666666666666
        local PITCH_CLAMP = a1.CONFIG and a1.CONFIG.PITCH_CLAMP or 1
        local ROLL_CLAMP = a1.CONFIG and a1.CONFIG.ROLL_CLAMP or 1
        local YAW_CLAMP = a1.CONFIG and a1.CONFIG.YAW_CLAMP or 1
        local MANUAL_PITCH_GAIN = a1.CONFIG and a1.CONFIG.MANUAL_PITCH_GAIN or 2
        local MANUAL_ROLL_GAIN = a1.CONFIG and a1.CONFIG.MANUAL_ROLL_GAIN or 1
        local MANUAL_YAW_GAIN = a1.CONFIG and a1.CONFIG.MANUAL_YAW_GAIN or 1
        local MANUAL_RAMP_UP_SPEED = a1.CONFIG and a1.CONFIG.MANUAL_RAMP_UP_SPEED or 6
        local MANUAL_RAMP_DOWN_SPEED = a1.CONFIG and a1.CONFIG.MANUAL_RAMP_DOWN_SPEED or 100

        if _G.LAST_INPUT == Enum.UserInputType.Gamepad1 then
            local Position, X, Y

            if a1._yoke:IsEnabled() then
                return a1._yoke:GetControlVector(a1.CONFIG, a1.aircraft, PITCH_CLAMP, ROLL_CLAMP, YAW_CLAMP)
            end

            local Thumbstick1 = Enum.KeyCode.Thumbstick1
            v4 = UserInputService:GetGamepadState(Enum.UserInputType.Gamepad1)
            v5 = nil
            v6 = nil

            for i, j in v4, v5, v6 do
                if j.KeyCode == Thumbstick1 then
                    Position = j.Position
                    X = Position.X
                    v2 = if not ((math.abs(X)) < 0.12) then
                        (X - math.sign(X) * 0.12) / 0.88
                    else
                        0
                    Y = Position.Y
                    v1 = -(if not ((math.abs(Y)) < 0.12) then
                        (Y - math.sign(Y) * 0.12) / 0.88
                    else
                        0)
                        * MANUAL_PITCH_GAIN
                    v3 = -v2 * MANUAL_ROLL_GAIN
                    v2 = 0

                    if UserInputService:IsGamepadButtonDown(Enum.UserInputType.Gamepad1, Enum.KeyCode.ButtonL1) then
                        v2 = MANUAL_YAW_GAIN
                    elseif UserInputService:IsGamepadButtonDown(Enum.UserInputType.Gamepad1, Enum.KeyCode.ButtonR1) then
                        v2 = -MANUAL_YAW_GAIN
                    end

                    v5 = math.abs(v1)
                    v4 = math.abs(a1._manualPitchInput) < v5 and MANUAL_RAMP_UP_SPEED
                        or MANUAL_RAMP_DOWN_SPEED
                    v6 = math.abs(v3)
                    v5 = math.abs(a1._manualRollInput) < v6 and MANUAL_RAMP_UP_SPEED
                        or MANUAL_RAMP_DOWN_SPEED
                    v7 = math.abs(v2)
                    v6 = math.abs(a1._manualYawInput) < v7 and MANUAL_RAMP_UP_SPEED
                        or MANUAL_RAMP_DOWN_SPEED
                    a1._manualPitchInput = a1._manualPitchInput
                        + (v1 - a1._manualPitchInput) * math.min(v4 * v11, 1)
                    a1._manualRollInput = a1._manualRollInput
                        + (v3 - a1._manualRollInput) * math.min(v5 * v11, 1)
                    a1._manualYawInput = a1._manualYawInput
                        + (v2 - a1._manualYawInput) * math.min(v6 * v11, 1)

                    return (Vector3.new(math.clamp(a1._manualPitchInput, -PITCH_CLAMP, PITCH_CLAMP), math.clamp(a1._manualYawInput, -YAW_CLAMP, YAW_CLAMP), (math.clamp(a1._manualRollInput, -ROLL_CLAMP, ROLL_CLAMP))))
                end
            end

            X = (Vector3.new(0, 0, 0)).X
            v2 = if not ((math.abs(X)) < 0.12) then (X - math.sign(X) * 0.12) / 0.88 else 0
            Y = Position.Y
            v1 = -(if not ((math.abs(Y)) < 0.12) then
                (Y - math.sign(Y) * 0.12) / 0.88
            else
                0)
                * MANUAL_PITCH_GAIN
            v3 = -v2 * MANUAL_ROLL_GAIN
            v2 = 0

            if UserInputService:IsGamepadButtonDown(Enum.UserInputType.Gamepad1, Enum.KeyCode.ButtonL1) then
                v2 = MANUAL_YAW_GAIN
            elseif UserInputService:IsGamepadButtonDown(Enum.UserInputType.Gamepad1, Enum.KeyCode.ButtonR1) then
                v2 = -MANUAL_YAW_GAIN
            end

            v5 = math.abs(v1)
            v4 = math.abs(a1._manualPitchInput) < v5 and MANUAL_RAMP_UP_SPEED
                or MANUAL_RAMP_DOWN_SPEED
            v6 = math.abs(v3)
            v5 = math.abs(a1._manualRollInput) < v6 and MANUAL_RAMP_UP_SPEED
                or MANUAL_RAMP_DOWN_SPEED
            v7 = math.abs(v2)
            v6 = math.abs(a1._manualYawInput) < v7 and MANUAL_RAMP_UP_SPEED
                or MANUAL_RAMP_DOWN_SPEED
            a1._manualPitchInput = a1._manualPitchInput
                + (v1 - a1._manualPitchInput) * math.min(v4 * v11, 1)
            a1._manualRollInput = a1._manualRollInput
                + (v3 - a1._manualRollInput) * math.min(v5 * v11, 1)
            a1._manualYawInput = a1._manualYawInput
                + (v2 - a1._manualYawInput) * math.min(v6 * v11, 1)

            return (Vector3.new(math.clamp(a1._manualPitchInput, -PITCH_CLAMP, PITCH_CLAMP), math.clamp(a1._manualYawInput, -YAW_CLAMP, YAW_CLAMP), (math.clamp(a1._manualRollInput, -ROLL_CLAMP, ROLL_CLAMP))))
        end

        if _G.LAST_INPUT == Enum.UserInputType.Touch then
            v1 = a1.aircraft.CFrame:VectorToObjectSpace(((a1:GetMouseAimPos()) - a1.aircraft.Position).Unit)
            local GAIN_MULT = a1.CONFIG and a1.CONFIG.GAIN_MULT or 1
            local BASE_PITCH_GAIN = a1.CONFIG and a1.CONFIG.BASE_PITCH_GAIN or 2
            local BASE_ROLL_GAIN = a1.CONFIG and a1.CONFIG.BASE_ROLL_GAIN or 1
            local BASE_YAW_GAIN = a1.CONFIG and a1.CONFIG.BASE_YAW_GAIN or 1
            local MOUSE_PITCH_GAIN_MULTIPLIER = a1.CONFIG and a1.CONFIG.MOUSE_PITCH_GAIN_MULTIPLIER
                or 1
            local MOUSE_ROLL_GAIN_MULTIPLIER = a1.CONFIG and a1.CONFIG.MOUSE_ROLL_GAIN_MULTIPLIER
                or 1
            local MOUSE_YAW_GAIN_MULTIPLIER = a1.CONFIG and a1.CONFIG.MOUSE_YAW_GAIN_MULTIPLIER
                or 1
            local MOUSE_CURVE = a1.CONFIG and a1.CONFIG.MOUSE_CURVE or 0.6
            v10 = math.abs((a1.aircraft.CFrame:VectorToObjectSpace(a1.aircraft.AssemblyLinearVelocity)).Z)
                / 3.57
                * 1.94384
            v9 = math.clamp(v10 / 10, 0, 1)
            local v12 = 1

            if v10 < 10 then
                v12 = (1 - v10 / 10) * 0.5 + 1
            end

            local v13 = math.exp(-((math.acos((math.clamp(v1.Z, -1, 1)))) / 3.141592653589793) * 1.2)
            local v14 = BASE_PITCH_GAIN * GAIN_MULT * v13 * MOUSE_PITCH_GAIN_MULTIPLIER
            v6 = BASE_ROLL_GAIN * GAIN_MULT * v13 * MOUSE_ROLL_GAIN_MULTIPLIER
            v7 = BASE_YAW_GAIN * GAIN_MULT * v13 * MOUSE_YAW_GAIN_MULTIPLIER
            local RightVector = a1.aircraft.CFrame.RightVector
            v13 = math.atan2(RightVector.Y, (math.sqrt(RightVector.X ^ 2 + RightVector.Z ^ 2)))
            local Y_3 = v1.Y
            v5 = (math.sign(Y_3)) * math.abs(Y_3) ^ MOUSE_CURVE
            local v15 = -v1.X
            v3 = (math.sign(v15)) * math.abs(v15) ^ MOUSE_CURVE
            local v16 = -v1.X
            v15 = (math.sign(v16)) * math.abs(v16) ^ MOUSE_CURVE
            v8 = v5 * v14 * v12
            v14 = v3 * v6 * v9 * v12
            v9 = v15 * v7 * v12

            if (math.abs(v1.X)) < 0.3 and v10 > 10 then
                v12 = a1.autoLevelStrength * (math.clamp((v10 - 10) / 100, 0, 1) * 0.5 + 1)
                v6 = math.abs(v13) * 2 + 1
                v14 = v14 + math.clamp(-v13 * v12 * v6, -1, 1)
            end

            return (Vector3.new(math.clamp(v8, -PITCH_CLAMP, PITCH_CLAMP), math.clamp(v9, -YAW_CLAMP, YAW_CLAMP), (math.clamp(v14, -ROLL_CLAMP, ROLL_CLAMP))))
        end

        v1 = 0
        v2 = 0
        v3 = 0

        if UserInputService:IsKeyDown(Enum.KeyCode.W) then
            v1 = -MANUAL_PITCH_GAIN
        elseif UserInputService:IsKeyDown(Enum.KeyCode.S) then
            v1 = MANUAL_PITCH_GAIN
        end

        if UserInputService:IsKeyDown(Enum.KeyCode.A) then
            v2 = MANUAL_ROLL_GAIN
        elseif UserInputService:IsKeyDown(Enum.KeyCode.D) then
            v2 = -MANUAL_ROLL_GAIN
        end

        if UserInputService:IsKeyDown(Enum.KeyCode.Q) then
            v3 = MANUAL_YAW_GAIN
        elseif UserInputService:IsKeyDown(Enum.KeyCode.E) then
            v3 = -MANUAL_YAW_GAIN
        end

        v4 = math.abs(v1)
        local v17 = math.abs(a1._manualPitchInput) < v4 and MANUAL_RAMP_UP_SPEED
            or MANUAL_RAMP_DOWN_SPEED
        v4 = math.abs(v2)
        local v18 = math.abs(a1._manualRollInput) < v4 and MANUAL_RAMP_UP_SPEED
            or MANUAL_RAMP_DOWN_SPEED
        v4 = math.abs(v3)
        local v19 = math.abs(a1._manualYawInput) < v4 and MANUAL_RAMP_UP_SPEED
            or MANUAL_RAMP_DOWN_SPEED
        a1._manualPitchInput = a1._manualPitchInput
            + (v1 - a1._manualPitchInput) * math.min(v17 * v11, 1)
        a1._manualRollInput = a1._manualRollInput
            + (v2 - a1._manualRollInput) * math.min(v18 * v11, 1)
        a1._manualYawInput = a1._manualYawInput
            + (v3 - a1._manualYawInput) * math.min(v19 * v11, 1)
        v3 = true

        if not (0.01 < (math.abs(a1._manualPitchInput))) then
            v3 = true

            if not (0.01 < (math.abs(a1._manualRollInput))) then
                v3 = 0.01 < (math.abs(a1._manualYawInput))
            end
        end

        if v3 then
            return (Vector3.new(a1._manualPitchInput, a1._manualYawInput, a1._manualRollInput))
        end

        if a1._yoke:IsEnabled() then
            return a1._yoke:GetControlVector(a1.CONFIG, a1.aircraft, PITCH_CLAMP, ROLL_CLAMP, YAW_CLAMP)
        end

        v3 = a1.aircraft.CFrame:VectorToObjectSpace(((a1:GetMouseAimPos()) - a1.aircraft.Position).Unit)
        local GAIN_MULT_2 = a1.CONFIG and a1.CONFIG.GAIN_MULT or 1
        local BASE_PITCH_GAIN_2 = a1.CONFIG and a1.CONFIG.BASE_PITCH_GAIN or 2
        local BASE_ROLL_GAIN_2 = a1.CONFIG and a1.CONFIG.BASE_ROLL_GAIN or 1
        local BASE_YAW_GAIN_2 = a1.CONFIG and a1.CONFIG.BASE_YAW_GAIN or 1
        local MOUSE_PITCH_GAIN_MULTIPLIER_2 = a1.CONFIG and a1.CONFIG.MOUSE_PITCH_GAIN_MULTIPLIER
            or 1
        local MOUSE_ROLL_GAIN_MULTIPLIER_2 = a1.CONFIG and a1.CONFIG.MOUSE_ROLL_GAIN_MULTIPLIER
            or 1
        local MOUSE_YAW_GAIN_MULTIPLIER_2 = a1.CONFIG and a1.CONFIG.MOUSE_YAW_GAIN_MULTIPLIER
            or 1
        local MOUSE_CURVE_2 = a1.CONFIG and a1.CONFIG.MOUSE_CURVE or 0.6
        v6 = math.abs((a1.aircraft.CFrame:VectorToObjectSpace(a1.aircraft.AssemblyLinearVelocity)).Z)
            / 3.57
            * 1.94384
        v5 = math.clamp(v6 / 10, 0, 1)
        v7 = 1

        if v6 < 10 then
            v7 = (1 - v6 / 10) * 0.5 + 1
        end

        local v20 = math.exp(-((math.acos((math.clamp(v3.Z, -1, 1)))) / 3.141592653589793) * 1.2)
        v8 = BASE_PITCH_GAIN_2 * GAIN_MULT_2 * v20 * MOUSE_PITCH_GAIN_MULTIPLIER_2
        v1 = BASE_ROLL_GAIN_2 * GAIN_MULT_2 * v20 * MOUSE_ROLL_GAIN_MULTIPLIER_2
        local v21 = BASE_YAW_GAIN_2 * GAIN_MULT_2 * v20 * MOUSE_YAW_GAIN_MULTIPLIER_2
        local RightVector_2 = a1.aircraft.CFrame.RightVector
        v20 = math.atan2(RightVector_2.Y, (math.sqrt(RightVector_2.X ^ 2 + RightVector_2.Z ^ 2)))
        local Y_5 = v3.Y
        local v22 = (math.sign(Y_5)) * math.abs(Y_5) ^ MOUSE_CURVE_2
        v9 = -v3.X
        v18 = (math.sign(v9)) * math.abs(v9) ^ MOUSE_CURVE_2
        v10 = -v3.X
        v9 = (math.sign(v10)) * math.abs(v10) ^ MOUSE_CURVE_2
        v4 = v22 * v8 * v7
        v8 = v18 * v1 * v5 * v7
        v5 = v9 * v21 * v7

        if (math.abs(v3.X)) < 0.3 and v6 > 10 then
            v7 = a1.autoLevelStrength * (math.clamp((v6 - 10) / 100, 0, 1) * 0.5 + 1)
            v1 = math.abs(v20) * 2 + 1
            v8 = v8 + math.clamp(-v20 * v7 * v1, -1, 1)
        end

        return (Vector3.new(math.clamp(v4, -PITCH_CLAMP, PITCH_CLAMP), math.clamp(v5, -YAW_CLAMP, YAW_CLAMP), (math.clamp(v8, -ROLL_CLAMP, ROLL_CLAMP))))
    end

    return (Vector3.new(0, 0, 0))
end

function u10:_update(a2) -- Line: 831; upvalues: UserInputService (val); types: self: table, a2: number
    local v1 = _G.freecam == true

    if not self._wasInHelicopter and v1 then
        self.camera.CameraType = Enum.CameraType.Scriptable
        self._isZoomed = false
        local cockpitViewFOV = self._isCockpitView and self.cockpitViewFOV or self.normalFOV
        self._targetFOV = cockpitViewFOV

        if _G.LAST_INPUT ~= Enum.UserInputType.Touch then
            if not self._yoke:IsEnabled() then
                if not self._yoke:IsEnabled() then
                    UserInputService.MouseBehavior = Enum.MouseBehavior.LockCenter
                end
            elseif not self._yokeFreeLook or not self._yoke:IsEnabled() then
                UserInputService.MouseBehavior = Enum.MouseBehavior.LockCenter
            end
        end
    end

    self._wasInHelicopter = v1

    if _G.freecam == false then
        return
    end

    self:_updateCollective(a2)

    if _G.LAST_INPUT == Enum.UserInputType.Touch and self._yoke:IsEnabled() then
        self._yoke:SetFromVector((self:_getMobileVector()))
    end

    self._yoke:Update(a2, self.CONFIG)
    self:_rotateRig(a2)
    self:_updateCameraMode()
    self:_updateZoom(a2)
    self:_updateCrosshairs()
end

function u10:_onInputBegan(a2, a3)
    -- Line: 862
    -- upvalues: UserInputService (val)
    -- types: self: table, a2: userdata, a3: boolean
    local v1, v2

    if a3 then
        return
    end

    if _G.LAST_INPUT == Enum.UserInputType.Gamepad1 then
        if a2.KeyCode == Enum.KeyCode.ButtonB then
            if not self._yoke:IsEnabled() then
                self._gpFreeLookHeld = true
                self._isFreeLook = true
                self._frozenDirection = self._mouseAimCF.LookVector
            else
                v1 = tick()
                v2 = v1 - self._yokeFreeLookLastTap
                self._yokeFreeLookLastTap = v1

                if v2 < self._yokeFreeLookDoubleTapWindow then
                    self._yokeFreeLookCF = CFrame.new()
                    self._yokeFreeLook = false
                    self._gpFreeLookHeld = false

                    return
                end

                self._yokeFreeLook = true
                self._gpFreeLookHeld = true

                self._yoke:Freeze()
            end
        end

        if a2.KeyCode == Enum.KeyCode.ButtonY then
            self._isZoomed = true
            self._targetFOV = self.zoomFOV
        end

        if a2.KeyCode == Enum.KeyCode.ButtonX then
            self._cockpitHoldThread = task.delay(
                self._cockpitHoldReq,
                function() -- Line: 891; upvalues: self (val)
                    self._cockpitHoldThread = nil
                    self._isCockpitView = not self._isCockpitView
                    local zoomFOV = if not self._isCockpitView then
                        self._isZoomed and self.zoomFOV or self.normalFOV
                    else
                        self._isZoomed and self.zoomFOV
                            or self.cockpitViewFOV
                                or self._isZoomed and self.zoomFOV or self.normalFOV
                    self._targetFOV = zoomFOV
                end
            )
        end

        if a2.KeyCode == Enum.KeyCode.DPadDown and self.hoverMode and self.aircraft then
            v1, v2 = self.hoverMode:Toggle(self.aircraft.Position.Y, self.aircraft.Position.X, self.aircraft.Position.Z)

            if not v1 and v2 then
                self._collective = v2
            end
        end

        if a2.KeyCode == Enum.KeyCode.ButtonA then
            if self._yoke:IsEnabled() then
                self._yokeFreeLook = false
                self._yokeFreeLookCF = CFrame.new()
                self._yokeFreeLookLastTap = 0
                self._gpFreeLookHeld = false

                self._yoke:Unfreeze()
                self._yoke:Disable()

                v1 = CFrame.lookAt(Vector3.new(0, 0, 0), self.aircraft.CFrame.LookVector)
                self._mouseAimCF = v1
                self._cameraRigCF = v1

                return
            end

            self._yokeFreeLookCF = CFrame.new()
            self._yokeFreeLook = false
            self._gpFreeLookHeld = false

            self._yoke:Enable()
        end

        return
    end

    if a2.KeyCode == self.freeLookKey then
        if not self._yoke:IsEnabled() then
            self._isFreeLook = true
            self._frozenDirection = self._mouseAimCF.LookVector
        else
            v1 = tick()
            v2 = v1 - self._yokeFreeLookLastTap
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
            function() -- Line: 955; upvalues: self (val)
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
    end

    if a2.KeyCode == Enum.KeyCode.LeftAlt
        or a2.KeyCode == Enum.KeyCode.RightAlt then
        UserInputService.MouseBehavior = Enum.MouseBehavior.Default
        self.camera.CameraType = Enum.CameraType.Scriptable
    end
end

function u10:_onInputEnded(a2, a3)
    -- Line: 998
    -- upvalues: UserInputService (val)
    -- types: self: table, a2: userdata, a3: boolean
    if _G.LAST_INPUT == Enum.UserInputType.Gamepad1 then
        if a2.KeyCode == Enum.KeyCode.ButtonB then
            if not self._yoke:IsEnabled() then
                self._isFreeLook = false
                self._gpFreeLookHeld = false
                self._mouseAimCF = CFrame.lookAt(Vector3.new(0, 0, 0), self._frozenDirection)
            else
                self._yokeFreeLook = false
                self._gpFreeLookHeld = false

                self._yoke:Unfreeze()
            end
        end

        if a2.KeyCode == Enum.KeyCode.ButtonY then
            self._isZoomed = false
            local cockpitViewFOV = self._isCockpitView and self.cockpitViewFOV
                or self.normalFOV
            self._targetFOV = cockpitViewFOV
        end

        if a2.KeyCode == Enum.KeyCode.ButtonX and self._cockpitHoldThread then
            game.ReplicatedStorage.heliscout:Fire()
            task.cancel(self._cockpitHoldThread)

            self._cockpitHoldThread = nil
        end

        return
    end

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
        local cockpitViewFOV_2 = self._isCockpitView and self.cockpitViewFOV or self.normalFOV
        self._targetFOV = cockpitViewFOV_2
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

function u10:Start() -- Line: 1054; upvalues: UserInputService (val), RunService (val)
    if self.aircraft then
        self._mouseAimCF = CFrame.lookAt(Vector3.new(0, 0, 0), self.aircraft.CFrame.LookVector)
        self._cameraRigCF = self._mouseAimCF
    end

    if _G.LAST_INPUT ~= Enum.UserInputType.Touch then
        UserInputService.MouseBehavior = Enum.MouseBehavior.LockCenter
    end

    self.camera.CameraType = Enum.CameraType.Scriptable

    if self.camera then
        self.camera.FieldOfView = self.normalFOV
    end

    self:_createCrosshairs()

    if _G.LAST_INPUT == Enum.UserInputType.Touch then
        self:_createMobileGui()
    end

    self._yoke:Start()

    table.insert(
        self._connections,
        (UserInputService.InputBegan:Connect(function(a1, a2) -- Line: 1077; upvalues: self (val)
            self:_onInputBegan(a1, a2)
        end))
    )

    table.insert(
        self._connections,
        (UserInputService.InputEnded:Connect(function(a1, a2) -- Line: 1080; upvalues: self (val)
            self:_onInputEnded(a1, a2)
        end))
    )

    table.insert(
        self._connections,
        (UserInputService.WindowFocused:Connect(function()
            -- Line: 1083
            -- upvalues: self (val), UserInputService (upval)
            if _G.LAST_INPUT == Enum.UserInputType.Touch then
                return
            end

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
        (RunService.RenderStepped:Connect(function(a1) -- Line: 1091; upvalues: UserInputService (upval), self (val)
            if _G.LAST_INPUT == Enum.UserInputType.MouseMovement then
                UserInputService.MouseIconEnabled = UserInputService:IsKeyDown(Enum.KeyCode.LeftAlt)
            end

            self:_update(a1)
        end))
    )
end

function u10.SetCollective(a1, a2) -- Line: 1099; types: a1: table, a2: number
    a1._collective = math.clamp(a2, 0, 1)
end

function u10:Stop() -- Line: 1103; upvalues: UserInputService (val)
    for i, j in self._connections do
        j:Disconnect()
    end

    table.clear(self._connections)

    if _G.LAST_INPUT == Enum.UserInputType.Touch then
        self:_destroyMobileGui()
    elseif not self._yoke:IsEnabled() then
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

function u10:Destroy() -- Line: 1125
    self:Stop()
end

return u10