-- Script path: game:GetService("ReplicatedStorage").PlaneHi.MouseYayPlane
-- Decompile time: 103.47 ms

local UserInputService = game:GetService("UserInputService")
local RunService = game:GetService("RunService")
local TextChatService = game:GetService("TextChatService")
local LocalPlayer = game:GetService("Players").LocalPlayer

local function isTyping() -- Line: 11; upvalues: UserInputService (val), TextChatService (val)
    if UserInputService:GetFocusedTextBox() then
        return true
    end

    local ChatInputBarConfiguration = TextChatService:FindFirstChildOfClass("ChatInputBarConfiguration")
    local v1 = false

    if ChatInputBarConfiguration ~= nil then
        v1 = ChatInputBarConfiguration.IsFocused == true
    end

    return v1
end

local GuiService = game:GetService("GuiService")

local function isMouseBusy() -- Line: 28; upvalues: UserInputService (val), TextChatService (val), GuiService (val)
    local MenuIsOpen

    if not UserInputService:GetFocusedTextBox() then
        local ChatInputBarConfiguration = TextChatService:FindFirstChildOfClass("ChatInputBarConfiguration")
        MenuIsOpen = false

        if ChatInputBarConfiguration ~= nil then
            MenuIsOpen = ChatInputBarConfiguration.IsFocused == true
        end
    else
        MenuIsOpen = true
    end

    if not MenuIsOpen then
        MenuIsOpen = GuiService.MenuIsOpen
    end

    return MenuIsOpen
end

local function isMouseFree() -- Line: 34; upvalues: LocalPlayer (val)
    local v1 = false

    if LocalPlayer ~= nil then
        v1 = LocalPlayer:GetAttribute("MouseFree") == true
    end

    return v1
end

local function scrollZoom() -- Line: 42
    return shared.ScrollZoom == 1
end

local u30 = {}
u30.__index = u30
local YokeSystem = require(script.YokeSystem)
local Bird = require(((((game:GetService("ReplicatedStorage")):WaitForChild("VehicleModuleScripts")):WaitForChild("HeliHi")):WaitForChild("HeliUI")):WaitForChild("Bird"))
local u58 = nil

local function weatherRain(a1, a2) -- Line: 55; upvalues: u58 (ref)
    local err_2, err_3, success_2, success_3, v1

    if u58 then
        success_2, err_2 = pcall(u58.sample, a1)

        if success_2 and type(err_2) == "table" then
            v1 = 1

            if u58.open then
                success_3, err_3 = pcall(u58.open, a1, a2)

                if success_3 and type(err_3) == "number" then
                    v1 = err_3
                end
            end

            return (err_2.rain or 0) * v1
        end

        return 0
    end

    local skies = (game:GetService("ReplicatedStorage")):FindFirstChild("skies")

    if not skies then
        return 0
    end

    local success, err = pcall(require, skies)

    if success and type(err) == "table" and type(err.sample) == "function" then
        u58 = err
        success_2, err_2 = pcall(u58.sample, a1)

        if success_2 and type(err_2) == "table" then
            v1 = 1

            if u58.open then
                success_3, err_3 = pcall(u58.open, a1, a2)

                if success_3 and type(err_3) == "number" then
                    v1 = err_3
                end
            end

            return (err_2.rain or 0) * v1
        end

        return 0
    end

    return 0
end

function u30.new(a1) -- Line: 75; upvalues: u30 (val), YokeSystem (val)
    local v1 = setmetatable(
        {},
        u30
    )
    local CONFIG = a1.CONFIG or {}
    v1.aircraft = a1.aircraft
    v1.avionics = a1.avionics
    v1.camPart = a1.camPart
    v1.CONFIG = CONFIG
    local camera = a1.camera or workspace.CurrentCamera
    v1.camera = camera
    v1.cameraOffset = CONFIG.CAMERA_OFFSET or Vector3.new(0, 4, 40)
    v1.cameraSmoothSpeed = CONFIG.CAMERA_SMOOTH_SPEED or 5
    v1.cameraEaseSpeed = CONFIG.CAMERA_EASE_SPEED or 1.8
    v1.cameraEaseTime = CONFIG.CAMERA_EASE_TIME or 0.9
    v1._camEase = 0
    v1.mouseSensitivity = CONFIG.MOUSE_SENSITIVITY or 0.3
    v1.aimDistance = CONFIG.AIM_DISTANCE or 5000
    local FlightFOV = shared.FlightFOV or CONFIG.NORMAL_FOV or 70
    v1.normalFOV = FlightFOV
    v1.zoomFOV = CONFIG.ZOOM_FOV or 20
    v1.zoomSpeed = CONFIG.ZOOM_SPEED or 4
    v1.cockpitFOV = CONFIG.COCKPIT_VIEW_FOV or 90
    v1._fov = v1.normalFOV
    v1._targetFOV = v1.normalFOV
    v1._zoomed = false
    v1._zoomK = 1
    v1._cockpit = false
    v1._cameraShake = nil
    local firstPersonKey = a1.firstPersonKey or CONFIG.FIRST_PERSON_KEY or Enum.KeyCode.V
    v1.firstPersonKey = firstPersonKey
    v1._mouseSettle = 0
    v1._cursorFreed = false
    v1._aim = CFrame.new()
    v1._rig = CFrame.new()
    v1._frozen = false
    v1._frozenAim = CFrame.new()
    v1._freeLookPressTime = 0
    v1._freeLookTapMax = 0.25
    v1._freeLookToggled = false
    v1._cOwned = false
    v1._yoke = YokeSystem.new({deadzone = 0.05, maxRadius = 0.45, camera = v1.camera})
    v1._yokeFreeLook = false
    v1._yokeFreeLookCF = CFrame.new()
    v1._yokeLastTap = 0
    v1._yokeTapWindow = 0.3
    v1.wingRoll = false
    v1._wasInPlane = false
    v1._conns = {}
    v1._gui = nil
    v1._aimDot = nil
    v1._boreDot = nil
    v1._velDot = nil
    v1._horizonLine = nil
    v1.horizonHalfAngle = CONFIG.HORIZON_HALF_ANGLE_DEG or 35
    v1.horizonTransparency = CONFIG.HORIZON_TRANSPARENCY or 0.35
    v1.horizonWeatherTransparency = CONFIG.HORIZON_WEATHER_TRANSPARENCY or 0.6
    v1.horizonWeatherFrom = CONFIG.HORIZON_WEATHER_FROM or 0.4
    v1.horizonWeatherFull = CONFIG.HORIZON_WEATHER_FULL or 0.75
    v1._horizonWx = nil
    v1._horizonWxWant = 0
    v1._horizonWxTimer = 0

    return v1
end

local function dampCF(a1, a2, a3, a4) -- Line: 179
    return a1:Lerp(a2, 1 - (math.exp(-a3 * a4)))
end

local function dampN(a1, a2, a3, a4) -- Line: 182
    return a1 + (a2 - a1) * (1 - math.exp(-a3 * a4))
end

function u30:_setAimEased(a2) -- Line: 189
    self._aim = a2
    self._camEase = self.cameraEaseTime
end

function u30:_camDamp(a2) -- Line: 196
    if self._camEase and 0 < self._camEase then
        self._camEase = math.max(self._camEase - a2, 0)
        return self.cameraEaseSpeed
    end

    return self.cameraSmoothSpeed
end

function u30:_carryRoll() -- Line: 234
    if self._cockpit and self.aircraft then
        local CFrame_2 = self.aircraft.CFrame
        local LookVector = CFrame_2.LookVector
        local UpVector = CFrame_2.UpVector
        local _rollUp = self._rollUp
        self._rollUp = UpVector

        if not _rollUp then
            return
        end

        local v1 = _rollUp - LookVector * _rollUp:Dot(LookVector)
        local v2 = UpVector - LookVector * UpVector:Dot(LookVector)

        if not (v1.Magnitude < 0.0001) and not (v2.Magnitude < 0.0001) then
            local Unit = v1.Unit
            local Unit_2 = v2.Unit
            local v3 = math.atan2((Unit:Cross(Unit_2)):Dot(LookVector), (math.clamp(Unit:Dot(Unit_2), -1, 1)))

            if (math.abs(v3)) < 1e-05 then
                return
            end

            v1 = (CFrame.fromAxisAngle(LookVector, v3)):VectorToWorldSpace(self._aim.LookVector)
            local RightVector = 0.99 < (math.abs(v1.Y)) and self._aim.RightVector
                or Vector3.new(0, 1, 0)
            self._aim = CFrame.lookAt(Vector3.new(0, 0, 0), v1, RightVector)

            return
        end

        return
    end

    self._rollUp = nil
end

function u30:_rotateAim(a2)
    -- Line: 261
    -- upvalues: UserInputService (val), LocalPlayer (val), TextChatService (val), GuiService (val)
    local v1, v2
    local MouseDelta = UserInputService:GetMouseDelta()

    if 0 < self._mouseSettle then
        MouseDelta = Vector2.zero
    else
        v1 = false

        if LocalPlayer ~= nil then
            v1 = LocalPlayer:GetAttribute("MouseFree") == true
        end

        if v1 then
            MouseDelta = Vector2.zero
        else
            local MenuIsOpen

            if not UserInputService:GetFocusedTextBox() then
                local ChatInputBarConfiguration = TextChatService:FindFirstChildOfClass("ChatInputBarConfiguration")
                MenuIsOpen = false

                if ChatInputBarConfiguration ~= nil then
                    MenuIsOpen = ChatInputBarConfiguration.IsFocused == true
                end
            else
                MenuIsOpen = true
            end

            if not MenuIsOpen then
                MenuIsOpen = GuiService.MenuIsOpen
            end

            if MenuIsOpen or self._unfocused then
                MouseDelta = Vector2.zero
            end
        end
    end

    if 200 < MouseDelta.Magnitude then
        MouseDelta = MouseDelta.Unit * 200
    end

    v1 = self.mouseSensitivity * 0.4 * (shared.FlightSens or 1)

    if 0.001 < MouseDelta.Magnitude then
        v2 = -self._aim.RightVector
        v2 = (CFrame.fromAxisAngle(self._aim.UpVector, -MouseDelta.X * v1 * 0.017453292519943295))
            * CFrame.fromAxisAngle(v2, MouseDelta.Y * v1 * 0.017453292519943295)
            * self._aim.Rotation
        self._aim = CFrame.lookAt(Vector3.new(0, 0, 0), v2.LookVector, v2.UpVector)
    end

    if _G.planecamdebug then
        v1 = os.clock()

        if not self._camDbgAt or 0.25 < v1 - self._camDbgAt then
            self._camDbgAt = v1
            local LookVector = self._aim.LookVector
            local Magnitude = (Vector3.new(0, 1, 0):Cross(LookVector)).Magnitude
            local v3 = tostring(self.camera.CameraType):gsub("Enum%.CameraType%.", "")
            local _print = print
            local v4 = math.deg((math.asin((math.clamp(LookVector.Y, -1, 1)))))
            local Y_2 = LookVector.Y
            local Y_4 = self._rig.UpVector.Y
            local Y_5 = MouseDelta.Y

            _print(("[CAMDBG] type=%-10s elev=%+6.1f  look.Y=%+.4f  pAxis=%.4f%s  rigUp.Y=%+.3f  dY=%+6.1f"):format(v3, v4, Y_2, Magnitude, if not (0.99 < (math.abs(LookVector.Y))) then "        " else "  <POLE>", Y_4, Y_5))
        end
    end

    local AIM_RECENTER_SPEED = self.CONFIG and self.CONFIG.AIM_RECENTER_SPEED or 0
    v2 = UserInputService

    if AIM_RECENTER_SPEED > 0 and self.aircraft then
        local v5

        if not UserInputService:GetFocusedTextBox() then
            local ChatInputBarConfiguration_2 = TextChatService:FindFirstChildOfClass("ChatInputBarConfiguration")
            v5 = false

            if ChatInputBarConfiguration_2 ~= nil then
                v5 = ChatInputBarConfiguration_2.IsFocused == true
            end
        else
            v5 = true
        end

        if not v5
            and not v2:IsKeyDown(Enum.KeyCode.LeftAlt)
            and not v2:IsKeyDown(Enum.KeyCode.RightAlt) then
            if v2:IsKeyDown(Enum.KeyCode.W)
                or v2:IsKeyDown(Enum.KeyCode.S)
                or v2:IsKeyDown(Enum.KeyCode.A)
                or v2:IsKeyDown(Enum.KeyCode.D)
                or v2:IsKeyDown(Enum.KeyCode.Q)
                or v2:IsKeyDown(Enum.KeyCode.E) then
                local LookVector_2 = self.aircraft.CFrame.LookVector
                local RightVector = 0.99 < (math.abs(LookVector_2.Y))
                    and self._aim.RightVector
                    or Vector3.new(0, 1, 0)
                self._aim = self._aim:Lerp(CFrame.lookAt(Vector3.new(0, 0, 0), LookVector_2, RightVector), 1 - (math.exp(-AIM_RECENTER_SPEED * a2)))
            end
        end
    end

    local function applyWingRoll() -- Line: 427; upvalues: self (val), a2 (val)
        local LookVector = self._aim.LookVector
        local UpVector = self._aim.UpVector
        local Magnitude = self.aircraft and self.aircraft.AssemblyLinearVelocity.Magnitude
            or 0
        local v1 = 0

        if self.wingRoll ~= false then
            v1 = math.clamp((Magnitude - 80) / 180, 0, 1)
        end

        local function rollTo(a1) -- Line: 467; upvalues: LookVector (val), UpVector (val)
            local v1 = a1 - LookVector * a1:Dot(LookVector)

            if v1.Magnitude < 0.05 then
                return nil
            end

            local Unit = v1.Unit

            return (math.atan2((UpVector:Cross(Unit)):Dot(LookVector), (math.clamp(UpVector:Dot(Unit), -1, 1))))
        end

        local v2 = rollTo((Vector3.new(0, 1, 0)))
        local v3 = self.aircraft and rollTo(self.aircraft.CFrame.UpVector) or nil
        local v4 = if not v2 then
            v3 or v2
        else
            if not v3 then
                v3 or v2
            else
                v2 + ((v3 - v2 + 3.141592653589793) % 6.283185307179586 - 3.141592653589793) * v1

        if v4 and 0.0001 < (math.abs(v4)) then
            v2 = CFrame.fromAxisAngle(LookVector, v4 * (1 - math.exp(-2.5 * a2)))
            self._aim = CFrame.lookAt(Vector3.new(0, 0, 0), LookVector, v2:VectorToWorldSpace(UpVector))
        end
    end

    if not self._frozen then
        applyWingRoll()
    end

    self._rig = self._rig:Lerp(self._aim.Rotation, 1 - (math.exp(-(self:_camDamp(a2)) * a2)))
end

function u30.GetAimCF(a1) -- Line: 551
    return a1._frozen and a1._frozenAim or a1._aim
end

function u30.SetWingRoll(a1, a2) -- Line: 559
    a1.wingRoll = not not a2
    return a1.wingRoll
end

function u30.GetWingRoll(a1) -- Line: 564
    return a1.wingRoll ~= false
end

function u30.CarryYaw(a1, a2) -- Line: 576
    if a2 and a2 ~= 0 and a2 == a2 then
        local v1 = CFrame.fromAxisAngle(Vector3.new(0, 1, 0), a2)
        a1._aim = v1 * a1._aim

        if a1._rig then
            a1._rig = v1 * a1._rig
        end

        if a1._frozenAim then
            a1._frozenAim = v1 * a1._frozenAim
        end
    end
end

function u30.SyncAimToNose(a1) -- Line: 584
    if not a1.aircraft then
        return
    end

    local LookVector = a1.aircraft.CFrame.LookVector
    local RightVector = 0.99 < (math.abs(LookVector.Y)) and a1._aim.RightVector
        or Vector3.new(0, 1, 0)

    a1:_setAimEased((CFrame.lookAt(Vector3.new(0, 0, 0), LookVector, RightVector)))

    a1._frozenAim = a1._aim
end

function u30.IsAimCarried(a1) -- Line: 605
    local v1 = false

    if a1._cockpit == true then
        v1 = not a1._frozen and a1.aircraft ~= nil
    end

    return v1
end

function u30.IsAimFrozen(a1) -- Line: 616
    return a1._frozen == true
end

function u30.IsStickLocked(a1) -- Line: 623
    local v1 = false

    if a1._frozen == true then
        v1 = a1._freeLookToggled == true
    end

    return v1
end

function u30:GetMouseAimPos() -- Line: 627
    if not self.aircraft then
        return (Vector3.new(0, 0, 0))
    end

    local _frozenAim = self._frozen and self._frozenAim or self._aim

    return self.aircraft.Position + _frozenAim.LookVector * self.aimDistance
end

function u30:GetBoresightPos() -- Line: 633
    if not self.aircraft then
        return (Vector3.new(0, 0, 0))
    end

    return self.aircraft.Position
        + self.aircraft.CFrame.LookVector * self.aimDistance
end

function u30:GetVelocityVectorPos() -- Line: 648
    if not self.aircraft then
        return (Vector3.new(0, 0, 0))
    end

    local AssemblyLinearVelocity = self.aircraft.AssemblyLinearVelocity

    if AssemblyLinearVelocity.Magnitude < 0.1 then
        self._vvDir = nil
        return self:GetBoresightPos()
    end

    local Unit = AssemblyLinearVelocity.Unit
    local v1 = os.clock()

    if self._vvDir then
        local v2 = 1 - (math.exp(-(v1 - self._vvAt) / 0.15))
        local v3 = self._vvDir + (Unit - self._vvDir) * v2

        if 0.001 < v3.Magnitude then
            Unit = v3.Unit
        end
    end

    self._vvDir = Unit
    self._vvAt = v1

    return self.aircraft.Position + Unit * self.aimDistance
end

function u30.SetCameraShake(a1, a2) -- Line: 671
    a1._cameraShake = a2
end

function u30.SetOverlay(a1, a2) -- Line: 681
    a1._overlay = a2
end

function u30:_setCamera(a2) -- Line: 692
    if self._cameraShake then
        a2 = a2 * self._cameraShake:GetOffset(a2)
    end

    self.camera.CFrame = a2

    if self._overlay then
        self._overlay()
    end
end

function u30:_placeCamera() -- Line: 705
    if self.camera and self.aircraft then
        if not self._cockpit or not self.camPart then
            self:_setCamera(self._rig + self.aircraft.Position + (self._rig:VectorToWorldSpace(self.cameraOffset)))
        else
            local CFrame_2 = self.camPart.CFrame

            if self._frozen then
                CFrame_2 = CFrame_2 * self.aircraft.CFrame.Rotation:Inverse()
                    * self._rig.Rotation
            end

            self:_setCamera(CFrame_2)
        end

        local FlightFOV = shared.FlightFOV

        if FlightFOV and FlightFOV ~= self.normalFOV then
            if self._targetFOV == self.normalFOV then
                self._targetFOV = FlightFOV
            end

            self.normalFOV = FlightFOV
        end

        local _targetFOV = self._targetFOV

        if shared.ScrollZoom == 1 then
            local cockpitFOV = self._cockpit and self.cockpitFOV or self.normalFOV
            _targetFOV = cockpitFOV * self._zoomK
        end

        local _fov = self._fov
        self._fov = _fov
            + (_targetFOV - _fov) * (1 - math.exp(-self.zoomSpeed * 0.016666666666666666))
        self.camera.FieldOfView = self._fov
    end
end

function u30:_buildCrosshairs() -- Line: 749; upvalues: Bird (val)
    local PlayerGui = game.Players.LocalPlayer:WaitForChild("PlayerGui")
    local ScreenGui = Instance.new("ScreenGui")
    ScreenGui.Name = "FlightCrosshairs"
    ScreenGui.ResetOnSpawn = false
    ScreenGui.IgnoreGuiInset = true
    ScreenGui.Parent = PlayerGui

    local function circle(a1, a2, a3) -- Line: 755; upvalues: ScreenGui (val)
        local Frame = Instance.new("Frame")
        Frame.Size = UDim2.new(0, a1, 0, a1)
        Frame.AnchorPoint = Vector2.new(0.5, 0.5)
        Frame.BackgroundTransparency = if not a3 then 0 else 1
        Frame.BackgroundColor3 = a2
        Frame.BorderSizePixel = 0
        Frame.Parent = ScreenGui
        local v1 = Instance.new("UICorner", Frame)
        v1.CornerRadius = UDim.new(1, 0)

        if a3 then
            local UIStroke = Instance.new("UIStroke")
            UIStroke.Color = a2
            UIStroke.Thickness = 2
            UIStroke.Parent = Frame
        end

        return Frame
    end

    local function plus(a1, a2, a3) -- Line: 778; upvalues: ScreenGui (val)
        local Frame_2
        local Frame = Instance.new("Frame")
        Frame.Size = UDim2.new(0, a1, 0, a1)
        Frame.AnchorPoint = Vector2.new(0.5, 0.5)
        Frame.BackgroundTransparency = 1
        Frame.Parent = ScreenGui

        for i, v in ipairs({UDim2.new(0, a3, 1, 0), (UDim2.new(1, 0, 0, a3))}) do
            Frame_2 = Instance.new("Frame")
            Frame_2.Size = v
            Frame_2.Position = UDim2.new(0.5, 0, 0.5, 0)
            Frame_2.AnchorPoint = Vector2.new(0.5, 0.5)
            Frame_2.BackgroundColor3 = a2
            Frame_2.BackgroundTransparency = 0.4
            Frame_2.BorderSizePixel = 0
            Frame_2.Parent = Frame
        end

        return Frame
    end

    local u21 = Color3.fromRGB(240, 240, 240)
    local u26 = Color3.new(0, 0, 0)

    local function ringOutlined() -- Line: 806; upvalues: ScreenGui (val), u26 (val), u21 (val)
        local Frame_2, UIStroke, v1
        local Frame = Instance.new("Frame")
        Frame.AnchorPoint = Vector2.new(0.5, 0.5)
        Frame.BackgroundTransparency = 1
        Frame.Size = UDim2.fromOffset(20, 20)
        Frame.Parent = ScreenGui

        for i, v in ipairs({{edge = true}, {edge = false}}) do
            Frame_2 = Instance.new("Frame")
            Frame_2.Name = if not v.edge then "Ring" else "Edge"
            Frame_2.AnchorPoint = Vector2.new(0.5, 0.5)
            Frame_2.Position = UDim2.fromScale(0.5, 0.5)
            v1 = if not v.edge then UDim2.fromScale(1, 1) else UDim2.new(1, -2, 1, -2)
            Frame_2.Size = v1
            Frame_2.BackgroundTransparency = 1
            Frame_2.BorderSizePixel = 0
            Frame_2.ZIndex = i
            v1 = Instance.new("UICorner", Frame_2)
            v1.CornerRadius = UDim.new(0.5, 0)
            UIStroke = Instance.new("UIStroke")
            UIStroke.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
            UIStroke.Color = if not v.edge then u21 else u26
            UIStroke.Thickness = if not v.edge then 2 else 4
            UIStroke.Parent = Frame_2
            Frame_2.Parent = Frame
        end

        return Frame
    end

    local function plusOutlined() -- Line: 831; upvalues: ScreenGui (val), u26 (val), u21 (val)
        local Frame_2
        local Frame = Instance.new("Frame")
        Frame.AnchorPoint = Vector2.new(0.5, 0.5)
        Frame.BackgroundTransparency = 1
        Frame.Size = UDim2.fromOffset(14, 14)
        Frame.Parent = ScreenGui

        for i, v in ipairs({
            {UDim2.new(1, 2, 0, 4), u26, 1},
            {UDim2.new(0, 4, 1, 2), u26, 1},
            {UDim2.new(1, 0, 0, 2), u21, 2},
            {UDim2.new(0, 2, 1, 0), u21, 2},
        }) do
            Frame_2 = Instance.new("Frame")
            Frame_2.AnchorPoint = Vector2.new(0.5, 0.5)
            Frame_2.Position = UDim2.fromScale(0.5, 0.5)
            Frame_2.Size = v[1]
            Frame_2.BackgroundColor3 = v[2]
            Frame_2.BorderSizePixel = 0
            Frame_2.ZIndex = v[3]
            Frame_2.Parent = Frame
        end

        return Frame
    end

    local Frame = Instance.new("Frame")
    Frame.Name = "HorizonLine"
    Frame.AnchorPoint = Vector2.new(0.5, 0.5)
    Frame.BackgroundColor3 = Color3.fromRGB(180, 220, 255)
    Frame.BackgroundTransparency = self.horizonTransparency
    Frame.BorderSizePixel = 0
    Frame.Size = UDim2.new(0, 0, 0, 2)
    local UIGradient = Instance.new("UIGradient")
    UIGradient.Transparency = NumberSequence.new({
        NumberSequenceKeypoint.new(0, 1),
        NumberSequenceKeypoint.new(0.2, 0),
        NumberSequenceKeypoint.new(0.8, 0),
        (NumberSequenceKeypoint.new(1, 1)),
    })
    UIGradient.Parent = Frame
    Frame.Parent = ScreenGui
    self._horizonLine = Frame
    self._gui = ScreenGui
    self._aimDot = ringOutlined()
    self._boreDot = plusOutlined()
    self._markK = nil
    self._velDot = Bird.new(ScreenGui)
end

function u30:_updateCrosshairs(a2) -- Line: 892; upvalues: weatherRain (val)
    local v1 = a2 or 0.016666666666666666

    if self._gui and _G.freecam ~= false then
        local v2, v3, v4

        local function place(a1, a2) -- Line: 904; upvalues: self (val)
            local v1, v2 = self.camera:WorldToViewportPoint(a2)
            a1.Visible = v2

            if v2 then
                a1.Position = UDim2.new(0, v1.X, 0, v1.Y)
            end
        end

        if self._horizonLine and self.aircraft then
            local v5
            local _horizonLine = self._horizonLine
            local Position = self.aircraft.Position
            local LookVector = self.aircraft.CFrame.LookVector
            self._horizonWxTimer = self._horizonWxTimer - v1

            if self._horizonWxTimer <= 0 then
                self._horizonWxTimer = 0.25
                v4 = weatherRain(
                    Position,
                    {
                        self.aircraft.Parent,
                        game.Players.LocalPlayer.Character,
                    }
                )
                v5 = math.max(self.horizonWeatherFull - self.horizonWeatherFrom, 0.001)
                self._horizonWxWant = math.clamp((v4 - self.horizonWeatherFrom) / v5, 0, 1)

                if not self._horizonWx then
                    self._horizonWx = self._horizonWxWant
                end
            end

            self._horizonWx = self._horizonWx
                + (self._horizonWxWant - self._horizonWx) * (1 - math.exp(-v1 / 1.5))
            _horizonLine.BackgroundTransparency = self.horizonTransparency
                + (self.horizonWeatherTransparency - self.horizonTransparency) * self._horizonWx
            v3 = Vector3.new(LookVector.X, 0, LookVector.Z)

            if not (v3.Magnitude < 0.001) then
                local Unit = v3.Unit
                v2 = Vector3.new(-Unit.Z, 0, Unit.X)
                v4 = math.rad(self.horizonHalfAngle or 35)
                local aimDistance = self.aimDistance
                local v6 = Position
                    + (Unit * math.cos(v4) - v2 * math.sin(v4)) * aimDistance
                local v7 = Position
                    + (Unit * math.cos(v4) + v2 * math.sin(v4)) * aimDistance
                v5 = self.camera:WorldToViewportPoint(v6)
                v6 = self.camera:WorldToViewportPoint(v7)

                if not (0 < v5.Z) or not (0 < v6.Z) then
                    _horizonLine.Visible = false
                else
                    local v8 = v6.X - v5.X
                    local v9 = v6.Y - v5.Y
                    _horizonLine.Visible = true
                    _horizonLine.Position = UDim2.new(0, (v5.X + v6.X) * 0.5, 0, (v5.Y + v6.Y) * 0.5)
                    _horizonLine.Size = UDim2.new(0, math.sqrt(v8 * v8 + v9 * v9), 0, 2)
                    _horizonLine.Rotation = math.deg((math.atan2(v9, v8)))
                end
            else
                _horizonLine.Visible = false
            end
        end

        local showSpeed = not self.avionics or self.avionics:GetGUICapabilities().showSpeed
        local ViewportSize = self.camera.ViewportSize
        v2 = math.clamp(math.min(ViewportSize.X / 2560, ViewportSize.Y / 1440), 0.5, 2)

        if v2 ~= self._markK then
            self._markK = v2
            self._aimDot.Size = UDim2.fromOffset(math.round(v2 * 20), (math.round(v2 * 20)))
            self._boreDot.Size = UDim2.fromOffset(math.round(v2 * 14), (math.round(v2 * 14)))
        end

        if self._yoke:IsEnabled() then
            self._aimDot.Visible = false
            self._boreDot.Visible = false

            if showSpeed then
                local _velDot = self._velDot
                v3, v4 = self.camera:WorldToViewportPoint((self:GetVelocityVectorPos()))
                _velDot.Visible = v4

                if v4 then
                    _velDot.Position = UDim2.new(0, v3.X, 0, v3.Y)
                    return
                end
            end

            return
        end

        local _aimDot_2 = self._aimDot
        v3, v4 = self.camera:WorldToViewportPoint((self:GetMouseAimPos()))
        _aimDot_2.Visible = v4

        if v4 then
            _aimDot_2.Position = UDim2.new(0, v3.X, 0, v3.Y)
        end

        local _boreDot_2 = self._boreDot
        v3, v4 = self.camera:WorldToViewportPoint((self:GetBoresightPos()))
        _boreDot_2.Visible = v4

        if v4 then
            _boreDot_2.Position = UDim2.new(0, v3.X, 0, v3.Y)
        end

        if showSpeed then
            local _velDot_2 = self._velDot
            v3, v4 = self.camera:WorldToViewportPoint((self:GetVelocityVectorPos()))
            _velDot_2.Visible = v4

            if v4 then
                _velDot_2.Position = UDim2.new(0, v3.X, 0, v3.Y)
            end
        end

        return
    end

    if self._aimDot then
        self._aimDot.Visible = false
        self._boreDot.Visible = false
        self._velDot.Visible = false
    end

    if self._horizonLine then
        self._horizonLine.Visible = false
    end
end

function u30:_update(a2)
    -- Line: 990
    -- upvalues: UserInputService (val), LocalPlayer (val), TextChatService (val), GuiService (val)
    local MenuIsOpen
    local v1 = _G.freecam ~= false

    if not self._wasInPlane and v1 then
        self.camera.CameraType = Enum.CameraType.Scriptable
        local cockpitFOV = self._cockpit and self.cockpitFOV or self.normalFOV
        self._targetFOV = cockpitFOV

        self:_relockMouse()
    end

    self._wasInPlane = v1

    if not v1 then
        return
    end

    local vehicleselectorshowing = UserInputService:IsKeyDown(Enum.KeyCode.LeftAlt)

    if not vehicleselectorshowing then
        vehicleselectorshowing = UserInputService:IsKeyDown(Enum.KeyCode.RightAlt)

        if not vehicleselectorshowing then
            vehicleselectorshowing = _G.vehicleselectorshowing

            if not vehicleselectorshowing then
                vehicleselectorshowing = false

                if LocalPlayer ~= nil then
                    vehicleselectorshowing = LocalPlayer:GetAttribute("MouseFree") == true
                end
            end
        end
    end

    if not vehicleselectorshowing then
        if self._cursorFreed then
            self._cursorFreed = false
            self._mouseSettle = 2
        end

        if UserInputService.MouseBehavior ~= Enum.MouseBehavior.LockCenter then
            UserInputService.MouseBehavior = Enum.MouseBehavior.LockCenter
        end
    else
        self._cursorFreed = true

        if UserInputService.MouseBehavior ~= Enum.MouseBehavior.Default then
            UserInputService.MouseBehavior = Enum.MouseBehavior.Default
        end
    end

    if not UserInputService:GetFocusedTextBox() then
        local ChatInputBarConfiguration = TextChatService:FindFirstChildOfClass("ChatInputBarConfiguration")
        MenuIsOpen = false

        if ChatInputBarConfiguration ~= nil then
            MenuIsOpen = ChatInputBarConfiguration.IsFocused == true
        end
    else
        MenuIsOpen = true
    end

    if not MenuIsOpen then
        MenuIsOpen = GuiService.MenuIsOpen
    end

    if not MenuIsOpen then
        MenuIsOpen = self._unfocused == true
    end

    if MenuIsOpen then
        self._wasBusy = true
    elseif self._wasBusy then
        self._wasBusy = false
        self._mouseSettle = math.max(self._mouseSettle, 3)
    end

    self._yoke:Update(a2, self.CONFIG, vehicleselectorshowing or MenuIsOpen or 0 < self._mouseSettle)

    if self._frozen
        and not self._freeLookToggled
        and not UserInputService:IsKeyDown(Enum.KeyCode.C) then
        self._frozen = false
        self:_setAimEased(self._frozenAim)
    end

    self:_carryRoll()

    if not self._yoke:IsEnabled() or self._cockpit then
        self:_rotateAim(a2)
    else
        local LookVector = self.aircraft.CFrame.LookVector
        local UpVector = 0.99 < (math.abs(LookVector.Y)) and self._rig.UpVector
            or Vector3.new(0, 1, 0)
        self._rig = self._rig:Lerp(CFrame.lookAt(Vector3.new(0, 0, 0), LookVector, UpVector), 1 - (math.exp(-(self:_camDamp(a2)) * a2)))
    end

    if 0 < self._mouseSettle then
        self._mouseSettle = self._mouseSettle - 1
    end

    self:_placeCamera()
    self:_updateCrosshairs(a2)
end

function u30._relockMouse(a1) -- Line: 1119; upvalues: LocalPlayer (val), UserInputService (val)
    local v1 = false

    if LocalPlayer ~= nil then
        v1 = LocalPlayer:GetAttribute("MouseFree") == true
    end

    if v1 then
        return
    end

    UserInputService.MouseBehavior = Enum.MouseBehavior.LockCenter
end

function u30:_inputBegan(a2, a3)
    -- Line: 1124
    -- upvalues: UserInputService (val), TextChatService (val), LocalPlayer (val)
    if not a3 then
        local v1

        if not UserInputService:GetFocusedTextBox() then
            local ChatInputBarConfiguration = TextChatService:FindFirstChildOfClass("ChatInputBarConfiguration")
            v1 = false

            if ChatInputBarConfiguration ~= nil then
                v1 = ChatInputBarConfiguration.IsFocused == true
            end
        else
            v1 = true
        end

        if not v1 then
            if _G.freecam == false then
                return
            end

            if a2.KeyCode == Enum.KeyCode.C then
                self._cOwned = true

                if not self._yoke:IsEnabled() then
                    self._freeLookPressTime = tick()

                    if not self._freeLookToggled then
                        self._frozen = true
                        self._frozenAim = self._aim
                    else
                        self._freeLookToggled = false
                        self._frozen = false

                        self:_setAimEased(self._frozenAim)
                    end
                else
                    v1 = tick()

                    if v1 - self._yokeLastTap < self._yokeTapWindow then
                        self._yokeFreeLookCF = CFrame.new()
                        self._yokeFreeLook = false

                        return
                    end

                    self._yokeLastTap = v1
                    self._yokeFreeLook = true

                    self._yoke:Freeze()
                    self:_relockMouse()
                end
            end

            if a2.UserInputType == Enum.UserInputType.MouseButton2 then
                v1 = false

                if LocalPlayer ~= nil then
                    v1 = LocalPlayer:GetAttribute("MouseFree") == true
                end

                if not v1 and not (shared.ScrollZoom == 1) then
                    self._zoomed = true
                    self._targetFOV = self.zoomFOV
                end
            end

            if a2.KeyCode == self.firstPersonKey then
                self._cockpit = not self._cockpit
                local zoomFOV = self._zoomed and self.zoomFOV
                    or self._cockpit and self.cockpitFOV or self.normalFOV
                self._targetFOV = zoomFOV
            end

            if a2.KeyCode == Enum.KeyCode.Y then
                if not self._yoke:IsEnabled() then
                    self._yokeFreeLookCF = CFrame.new()
                    self._yoke:Enable()
                else
                    self._yokeFreeLook = false
                    self._yokeFreeLookCF = CFrame.new()
                    self._yokeLastTap = 0

                    self._yoke:Unfreeze()
                    self._yoke:Disable()

                    local lookAt = CFrame.lookAt
                    local LookVector = self.aircraft.CFrame.LookVector

                    self:_setAimEased((lookAt(Vector3.new(0, 0, 0), LookVector)))

                    self._frozen = false
                    self._freeLookToggled = false
                end
            end

            if a2.KeyCode == Enum.KeyCode.LeftAlt
                or a2.KeyCode == Enum.KeyCode.RightAlt then
                UserInputService.MouseBehavior = Enum.MouseBehavior.Default
            end
        end
    end
end

function u30:_inputEnded(a2, a3) -- Line: 1223
    if a2.KeyCode == Enum.KeyCode.C and self._cOwned then
        self._cOwned = false

        if self._yoke:IsEnabled() then
            self._yokeFreeLook = false
            self._yoke:Unfreeze()
            self:_relockMouse()
        elseif not (tick() - self._freeLookPressTime < self._freeLookTapMax) then
            self._frozen = false
            self:_setAimEased(self._frozenAim)
        elseif self._frozen then
            self._freeLookToggled = true
        end
    end

    if a2.UserInputType == Enum.UserInputType.MouseButton2 then
        self._zoomed = false
        local cockpitFOV = self._cockpit and self.cockpitFOV or self.normalFOV
        self._targetFOV = cockpitFOV
    end

    if a2.KeyCode == Enum.KeyCode.LeftAlt then
        if not self._yoke:IsEnabled() then
            self:_relockMouse()
        end
    elseif a2.KeyCode == Enum.KeyCode.RightAlt and not self._yoke:IsEnabled() then
        self:_relockMouse()
    end
end

function u30:_inputChanged(a2, a3)
    -- Line: 1268
    -- upvalues: UserInputService (val), TextChatService (val), GuiService (val), LocalPlayer (val)
    if a2.UserInputType == Enum.UserInputType.MouseWheel then
        local v1 = shared.ScrollZoom == 1

        if v1 then
            if not a3 then
                local MenuIsOpen

                if not UserInputService:GetFocusedTextBox() then
                    local ChatInputBarConfiguration = TextChatService:FindFirstChildOfClass("ChatInputBarConfiguration")
                    MenuIsOpen = false

                    if ChatInputBarConfiguration ~= nil then
                        MenuIsOpen = ChatInputBarConfiguration.IsFocused == true
                    end
                else
                    MenuIsOpen = true
                end

                if not MenuIsOpen then
                    MenuIsOpen = GuiService.MenuIsOpen
                end

                if not MenuIsOpen then
                    v1 = false

                    if LocalPlayer ~= nil then
                        v1 = LocalPlayer:GetAttribute("MouseFree") == true
                    end

                    if not v1 and _G.freecam ~= false then
                        if not UserInputService:IsKeyDown(Enum.KeyCode.LeftAlt)
                            and not UserInputService:IsKeyDown(Enum.KeyCode.RightAlt) then
                            self._zoomK = math.clamp(self._zoomK * 1.15 ^ (-(if not (0 < a2.Position.Z) then -1 else 1)), math.min(self.zoomFOV / (self._cockpit and self.cockpitFOV or self.normalFOV), 1), 1)
                        end
                    end
                end
            end
        end
    end
end

function u30:Start() -- Line: 1281; upvalues: UserInputService (val), RunService (val), LocalPlayer (val)
    if self.aircraft then
        local CFrame_2 = self.aircraft.CFrame
        local v1 = CFrame.fromMatrix(Vector3.new(0, 0, 0), CFrame_2.RightVector, CFrame_2.UpVector, -CFrame_2.LookVector)
        self._aim = v1
        self._rig = v1
    end

    self.camera.CameraType = Enum.CameraType.Scriptable
    self.camera.FieldOfView = self.normalFOV

    self:_relockMouse()
    self:_placeCamera()
    self:_buildCrosshairs()
    self._yoke:Start()

    table.insert(
        self._conns,
        (UserInputService.InputBegan:Connect(function(a1, a2) -- Line: 1296; upvalues: self (val)
            self:_inputBegan(a1, a2)
        end))
    )

    table.insert(
        self._conns,
        (UserInputService.InputEnded:Connect(function(a1, a2) -- Line: 1297; upvalues: self (val)
            self:_inputEnded(a1, a2)
        end))
    )

    table.insert(
        self._conns,
        (UserInputService.InputChanged:Connect(function(a1, a2) -- Line: 1298; upvalues: self (val)
            self:_inputChanged(a1, a2)
        end))
    )

    table.insert(
        self._conns,
        (UserInputService.WindowFocused:Connect(function() -- Line: 1299; upvalues: self (val)
            self._unfocused = false
            self._mouseSettle = math.max(self._mouseSettle, 3)

            self:_relockMouse()
        end))
    )

    table.insert(
        self._conns,
        (UserInputService.WindowFocusReleased:Connect(function() -- Line: 1304; upvalues: self (val)
            self._unfocused = true
        end))
    )

    table.insert(
        self._conns,
        (RunService.RenderStepped:Connect(function(a1)
            -- Line: 1307
            -- upvalues: UserInputService (upval), LocalPlayer (upval), self (val)
            debug.profilebegin("MouseYayPlane")

            local v1 = UserInputService
            local vehicleselectorshowing = _G.vehicleselectorshowing

            if not vehicleselectorshowing then
                vehicleselectorshowing = false

                if LocalPlayer ~= nil then
                    vehicleselectorshowing = LocalPlayer:GetAttribute("MouseFree") == true
                end

                if not vehicleselectorshowing then
                    vehicleselectorshowing = UserInputService:IsKeyDown(Enum.KeyCode.LeftAlt)
                        or UserInputService:IsKeyDown(Enum.KeyCode.RightAlt)
                end
            end

            v1.MouseIconEnabled = vehicleselectorshowing
            self:_update(a1)
            debug.profileend()
        end))
    )
end

function u30:Stop() -- Line: 1321; upvalues: UserInputService (val)
    for i, j in self._conns do
        j:Disconnect()
    end

    table.clear(self._conns)

    if not self._yoke:IsEnabled() then
        UserInputService.MouseBehavior = Enum.MouseBehavior.Default
    else
        self._yoke:Disable()
    end

    self.camera.FieldOfView = shared.FootFOV or 70

    if self._gui then
        self._gui:Destroy()
    end

    self._yoke:Destroy()
end

function u30:Destroy() -- Line: 1331
    self:Stop()
end

return u30