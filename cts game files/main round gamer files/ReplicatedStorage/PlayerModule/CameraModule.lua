-- Script path: game:GetService("ReplicatedStorage").PlayerModule.CameraModule
-- Decompile time: 29.05 ms

local u0 = {}
u0.__index = u0
local success, err = pcall(function() -- Line: 5
    return UserSettings():IsUserFeatureEnabled("UserRemoveTheCameraApi")
end)
local u7 = {
    "CameraMinZoomDistance",
    "CameraMaxZoomDistance",
    "CameraMode",
    "DevCameraOcclusionMode",
    "DevComputerCameraMode",
    "DevTouchCameraMode",
    "DevComputerMovementMode",
    "DevTouchMovementMode",
    "DevEnableMouseLock",
}
local u17 = {
    "ComputerCameraMovementMode",
    "ComputerMovementMode",
    "ControlMode",
    "GamepadCameraSensitivity",
    "MouseSensitivity",
    "RotationType",
    "TouchCameraMovementMode",
    "TouchMovementMode",
}
local Players = game:GetService("Players")
local RunService = game:GetService("RunService")
local UserInputService = game:GetService("UserInputService")
local UserGameSettings = UserSettings():GetService("UserGameSettings")
local CameraUtils = require(script:WaitForChild("CameraUtils"))
local CameraInput = require(script:WaitForChild("CameraInput"))
local ClassicCamera = require(script:WaitForChild("ClassicCamera"))
local OrbitalCamera = require(script:WaitForChild("OrbitalCamera"))
local LegacyCamera = require(script:WaitForChild("LegacyCamera"))
local VehicleCamera = require(script:WaitForChild("VehicleCamera"))
local Invisicam = require(script:WaitForChild("Invisicam"))
local Poppercam = require(script:WaitForChild("Poppercam"))
local TransparencyController = require(script:WaitForChild("TransparencyController"))
local MouseLockController = require(script:WaitForChild("MouseLockController"))
local u117 = {}
local u118 = {}
local PlayerScripts = Players.LocalPlayer:WaitForChild("PlayerScripts")

PlayerScripts:RegisterTouchCameraMovementMode(Enum.TouchCameraMovementMode.Default)
PlayerScripts:RegisterTouchCameraMovementMode(Enum.TouchCameraMovementMode.Follow)
PlayerScripts:RegisterTouchCameraMovementMode(Enum.TouchCameraMovementMode.Classic)
PlayerScripts:RegisterComputerCameraMovementMode(Enum.ComputerCameraMovementMode.Default)
PlayerScripts:RegisterComputerCameraMovementMode(Enum.ComputerCameraMovementMode.Follow)
PlayerScripts:RegisterComputerCameraMovementMode(Enum.ComputerCameraMovementMode.Classic)
PlayerScripts:RegisterComputerCameraMovementMode(Enum.ComputerCameraMovementMode.CameraToggle)

function u0.new()
    -- Line: 72
    -- upvalues: u0 (val), Players (val), TransparencyController (val), UserInputService (val)
    -- upvalues: MouseLockController (val), RunService (val), u7 (val), u17 (val), UserGameSettings (val)
    local u3 = setmetatable(
        {},
        u0
    )
    u3.activeCameraController = nil
    u3.activeOcclusionModule = nil
    u3.activeTransparencyController = nil
    u3.activeMouseLockController = nil
    u3.currentComputerCameraMovementMode = nil
    u3.cameraSubjectChangedConn = nil
    u3.cameraTypeChangedConn = nil

    for k, v in pairs(Players:GetPlayers()) do
        u3:OnPlayerAdded(v)
    end

    Players.PlayerAdded:Connect(function(a1) -- Line: 89; upvalues: u3 (val)
        u3:OnPlayerAdded(a1)
    end)

    u3.activeTransparencyController = TransparencyController.new()
    u3.activeTransparencyController:Enable(true)

    if not UserInputService.TouchEnabled then
        u3.activeMouseLockController = MouseLockController.new()
        local BindableToggleEvent = u3.activeMouseLockController:GetBindableToggleEvent()

        if BindableToggleEvent then
            BindableToggleEvent:Connect(function() -- Line: 100; upvalues: u3 (val)
                u3:OnMouseLockToggled()
            end)
        end
    end

    u3:ActivateCameraController((u3:GetCameraControlChoice()))
    u3:ActivateOcclusionModule(Players.LocalPlayer.DevCameraOcclusionMode)
    u3:OnCurrentCameraChanged()

    RunService:BindToRenderStep(
        "cameraRenderUpdate",
        Enum.RenderPriority.Camera.Value,
        function(a1) -- Line: 109; upvalues: u3 (val)
            u3:Update(a1)
        end
    )

    for k2, i in pairs(u7) do
        (Players.LocalPlayer:GetPropertyChangedSignal(i)):Connect(function() -- Line: 112; upvalues: u3 (val), i (val)
            u3:OnLocalPlayerCameraPropertyChanged(i)
        end)
    end

    for k3, j in pairs(u17) do
        (UserGameSettings:GetPropertyChangedSignal(j)):Connect(function() -- Line: 118; upvalues: u3 (val), j (val)
            u3:OnUserGameSettingsPropertyChanged(j)
        end)
    end

    ;(game.Workspace:GetPropertyChangedSignal("CurrentCamera")):Connect(function() -- Line: 122; upvalues: u3 (val)
        u3:OnCurrentCameraChanged()
    end)

    u3.lastInputType = UserInputService:GetLastInputType()
    UserInputService.LastInputTypeChanged:Connect(function(a1) -- Line: 127; upvalues: u3 (val)
        u3.lastInputType = a1
    end)

    return u3
end

function u0.GetCameraMovementModeFromSettings(a1)
    -- Line: 134
    -- upvalues: Players (val), CameraUtils (val), UserInputService (val), UserGameSettings (val)
    local v1, v2

    if Players.LocalPlayer.CameraMode == Enum.CameraMode.LockFirstPerson then
        return CameraUtils.ConvertCameraModeEnumToStandard(Enum.ComputerCameraMovementMode.Classic)
    end

    if not UserInputService.TouchEnabled then
        v1 = CameraUtils.ConvertCameraModeEnumToStandard(Players.LocalPlayer.DevComputerCameraMode)
        v2 = CameraUtils.ConvertCameraModeEnumToStandard(UserGameSettings.ComputerCameraMovementMode)
    else
        v1 = CameraUtils.ConvertCameraModeEnumToStandard(Players.LocalPlayer.DevTouchCameraMode)
        v2 = CameraUtils.ConvertCameraModeEnumToStandard(UserGameSettings.TouchCameraMovementMode)
    end

    if v1 == Enum.DevComputerCameraMovementMode.UserChoice then
        return v2
    end

    return v1
end

function u0:ActivateOcclusionModule(a2)
    -- Line: 158
    -- upvalues: Poppercam (val), Invisicam (val), u118 (val), Players (val)
    local activeOcclusionModule, v1

    if a2 == Enum.DevCameraOcclusionMode.Zoom then
        self.occlusionMode = a2

        if self.activeOcclusionModule and self.activeOcclusionModule:GetOcclusionMode() == a2 then
            if not self.activeOcclusionModule:GetEnabled() then
                self.activeOcclusionModule:Enable(true)
            end

            return
        end

        activeOcclusionModule = self.activeOcclusionModule
        self.activeOcclusionModule = u118[Poppercam]

        if not self.activeOcclusionModule then
            self.activeOcclusionModule = v1.new()

            if self.activeOcclusionModule then
                u118[v1] = self.activeOcclusionModule
            end
        end

        if self.activeOcclusionModule then
            if self.activeOcclusionModule:GetOcclusionMode() ~= a2 then
                warn("CameraScript ActivateOcclusionModule mismatch: ", self.activeOcclusionModule:GetOcclusionMode(), "~=", a2)
            end

            if activeOcclusionModule then
                if activeOcclusionModule == self.activeOcclusionModule then
                    warn("CameraScript ActivateOcclusionModule failure to detect already running correct module")
                else
                    activeOcclusionModule:Enable(false)
                end
            end

            if a2 ~= Enum.DevCameraOcclusionMode.Invisicam then
                for k2, i in pairs(Players:GetPlayers()) do
                    if i and i.Character then
                        self.activeOcclusionModule:CharacterAdded(i.Character, i)
                    end
                end

                self.activeOcclusionModule:OnCameraSubjectChanged(game.Workspace.CurrentCamera.CameraSubject)
            elseif Players.LocalPlayer.Character then
                self.activeOcclusionModule:CharacterAdded(Players.LocalPlayer.Character, Players.LocalPlayer)
            end

            self.activeOcclusionModule:Enable(true)
        end

        return
    end

    if a2 ~= Enum.DevCameraOcclusionMode.Invisicam then
        warn("CameraScript ActivateOcclusionModule called with unsupported mode")
        return
    end

    self.occlusionMode = a2

    if self.activeOcclusionModule and self.activeOcclusionModule:GetOcclusionMode() == a2 then
        if not self.activeOcclusionModule:GetEnabled() then
            self.activeOcclusionModule:Enable(true)
        end

        return
    end

    activeOcclusionModule = self.activeOcclusionModule
    self.activeOcclusionModule = u118[Invisicam]

    if not self.activeOcclusionModule then
        self.activeOcclusionModule = v1.new()

        if self.activeOcclusionModule then
            u118[v1] = self.activeOcclusionModule
        end
    end

    if self.activeOcclusionModule then
        if self.activeOcclusionModule:GetOcclusionMode() ~= a2 then
            warn("CameraScript ActivateOcclusionModule mismatch: ", self.activeOcclusionModule:GetOcclusionMode(), "~=", a2)
        end

        if activeOcclusionModule then
            if activeOcclusionModule == self.activeOcclusionModule then
                warn("CameraScript ActivateOcclusionModule failure to detect already running correct module")
            else
                activeOcclusionModule:Enable(false)
            end
        end

        if a2 ~= Enum.DevCameraOcclusionMode.Invisicam then
            for k, v in pairs(Players:GetPlayers()) do
                if v and v.Character then
                    self.activeOcclusionModule:CharacterAdded(v.Character, v)
                end
            end

            self.activeOcclusionModule:OnCameraSubjectChanged(game.Workspace.CurrentCamera.CameraSubject)
        elseif Players.LocalPlayer.Character then
            self.activeOcclusionModule:CharacterAdded(Players.LocalPlayer.Character, Players.LocalPlayer)
        end

        self.activeOcclusionModule:Enable(true)
    end
end

function u0:ShouldUseVehicleCamera() -- Line: 224
    local CurrentCamera = workspace.CurrentCamera

    if not CurrentCamera then
        return false
    end

    local CameraType = CurrentCamera.CameraType
    local CameraSubject = CurrentCamera.CameraSubject
    local v1 = true

    if CameraType ~= Enum.CameraType.Custom then
        v1 = CameraType == Enum.CameraType.Follow
    end

    local v2 = CameraSubject and CameraSubject:IsA("VehicleSeat") or false
    local v3 = self.occlusionMode ~= Enum.DevCameraOcclusionMode.Invisicam

    return v2 and v1 and v3
end

function u0:ActivateCameraController(a2, a3)
    -- Line: 240
    -- upvalues: LegacyCamera (val), ClassicCamera (val), OrbitalCamera (val), VehicleCamera (val), u117 (val)
    local v1
    local v2 = nil

    if a3 ~= nil then
        if a3 ~= Enum.CameraType.Scriptable then
            if a3 == Enum.CameraType.Custom then
                a2 = self:GetCameraMovementModeFromSettings()
            elseif a3 == Enum.CameraType.Track then
                a2 = Enum.ComputerCameraMovementMode.Classic
            elseif a3 == Enum.CameraType.Follow then
                a2 = Enum.ComputerCameraMovementMode.Follow
            elseif a3 == Enum.CameraType.Orbital then
                a2 = Enum.ComputerCameraMovementMode.Orbital
            elseif a3 == Enum.CameraType.Attach or a3 == Enum.CameraType.Watch then
                v2 = LegacyCamera
            elseif a3 ~= Enum.CameraType.Fixed then
                warn("CameraScript encountered an unhandled Camera.CameraType value: ", a3)
            else
                v2 = LegacyCamera
            end
        elseif self.activeCameraController then
            self.activeCameraController:Enable(false)

            self.activeCameraController = nil

            return
        end
    end

    if not v2 then
        if a2 ~= Enum.ComputerCameraMovementMode.Classic
            and a2 ~= Enum.ComputerCameraMovementMode.Follow
            and a2 ~= Enum.ComputerCameraMovementMode.Default
            and a2 ~= Enum.ComputerCameraMovementMode.CameraToggle then
            if a2 ~= Enum.ComputerCameraMovementMode.Orbital then
                warn("ActivateCameraController did not select a module.")
                return
            end

            v2 = OrbitalCamera

            if self:ShouldUseVehicleCamera() then
                v2 = VehicleCamera
            end

            if u117[v2] then
                v1 = u117[v2]

                if v1.Reset then
                    v1:Reset()
                end
            else
                u117[v2] = (v2.new())
            end

            if not self.activeCameraController then
                if v1 ~= nil then
                    self.activeCameraController = v1
                    self.activeCameraController:Enable(true)
                end
            elseif self.activeCameraController ~= v1 then
                self.activeCameraController:Enable(false)

                self.activeCameraController = v1
                self.activeCameraController:Enable(true)
            elseif not self.activeCameraController:GetEnabled() then
                self.activeCameraController:Enable(true)
            end

            if self.activeCameraController then
                if a2 ~= nil then
                    self.activeCameraController:SetCameraMovementMode(a2)
                    return
                end

                if a3 ~= nil then
                    self.activeCameraController:SetCameraType(a3)
                end
            end

            return
        end

        v2 = ClassicCamera
    end

    if self:ShouldUseVehicleCamera() then
        v2 = VehicleCamera
    end

    if u117[v2] then
        v1 = u117[v2]

        if v1.Reset then
            v1:Reset()
        end
    else
        u117[v2] = (v2.new())
    end

    if not self.activeCameraController then
        if v1 ~= nil then
            self.activeCameraController = v1
            self.activeCameraController:Enable(true)
        end
    elseif self.activeCameraController ~= v1 then
        self.activeCameraController:Enable(false)

        self.activeCameraController = v1
        self.activeCameraController:Enable(true)
    elseif not self.activeCameraController:GetEnabled() then
        self.activeCameraController:Enable(true)
    end

    if self.activeCameraController then
        if a2 ~= nil then
            self.activeCameraController:SetCameraMovementMode(a2)
            return
        end

        if a3 ~= nil then
            self.activeCameraController:SetCameraType(a3)
        end
    end
end

function u0:OnCameraSubjectChanged() -- Line: 328
    local CurrentCamera = workspace.CurrentCamera
    local CameraSubject = CurrentCamera and CurrentCamera.CameraSubject

    if self.activeTransparencyController then
        self.activeTransparencyController:SetSubject(CameraSubject)
    end

    if self.activeOcclusionModule then
        self.activeOcclusionModule:OnCameraSubjectChanged(CameraSubject)
    end

    self:ActivateCameraController(nil, CurrentCamera.CameraType)
end

function u0:OnCameraTypeChanged(a2) -- Line: 343; upvalues: UserInputService (val)
    if a2 == Enum.CameraType.Scriptable
        and UserInputService.MouseBehavior == Enum.MouseBehavior.LockCenter then
        UserInputService.MouseBehavior = Enum.MouseBehavior.Default
    end

    self:ActivateCameraController(nil, a2)
end

function u0:OnCurrentCameraChanged() -- Line: 353
    local CurrentCamera = game.Workspace.CurrentCamera

    if not CurrentCamera then
        return
    end

    if self.cameraSubjectChangedConn then
        self.cameraSubjectChangedConn:Disconnect()
    end

    if self.cameraTypeChangedConn then
        self.cameraTypeChangedConn:Disconnect()
    end

    self.cameraSubjectChangedConn = (CurrentCamera:GetPropertyChangedSignal("CameraSubject")):Connect(function()
        -- Line: 365
        -- upvalues: self (val), CurrentCamera (val)
        self:OnCameraSubjectChanged(CurrentCamera.CameraSubject)
    end)
    self.cameraTypeChangedConn = (CurrentCamera:GetPropertyChangedSignal("CameraType")):Connect(function()
        -- Line: 369
        -- upvalues: self (val), CurrentCamera (val)
        self:OnCameraTypeChanged(CurrentCamera.CameraType)
    end)

    self:OnCameraSubjectChanged(CurrentCamera.CameraSubject)
    self:OnCameraTypeChanged(CurrentCamera.CameraType)
end

function u0:OnLocalPlayerCameraPropertyChanged(a2)
    -- Line: 377
    -- upvalues: Players (val), CameraUtils (val)
    -- types: self: table, a2: string
    if a2 == "CameraMode" then
        if Players.LocalPlayer.CameraMode ~= Enum.CameraMode.LockFirstPerson then
            if Players.LocalPlayer.CameraMode == Enum.CameraMode.Classic then
                self:ActivateCameraController((CameraUtils.ConvertCameraModeEnumToStandard((self:GetCameraMovementModeFromSettings()))))
                return
            end

            warn("Unhandled value for property player.CameraMode: ", Players.LocalPlayer.CameraMode)

            return
        end

        if not self.activeCameraController
            or self.activeCameraController:GetModuleName() ~= "ClassicCamera" then
            self:ActivateCameraController((CameraUtils.ConvertCameraModeEnumToStandard(Enum.DevComputerCameraMovementMode.Classic)))
        end

        if not self.activeCameraController then
            return
        end

        self.activeCameraController:UpdateForDistancePropertyChange()

        return
    end

    if a2 ~= "DevComputerCameraMode" and a2 ~= "DevTouchCameraMode" then
        if a2 == "DevCameraOcclusionMode" then
            self:ActivateOcclusionModule(Players.LocalPlayer.DevCameraOcclusionMode)
            return
        end

        if a2 ~= "CameraMinZoomDistance" and a2 ~= "CameraMaxZoomDistance" then
            if a2 == "DevTouchMovementMode" or a2 == "DevComputerMovementMode" then
                return
            end

            return
        end

        if not self.activeCameraController then
            return
        end

        self.activeCameraController:UpdateForDistancePropertyChange()

        return
    end

    self:ActivateCameraController((CameraUtils.ConvertCameraModeEnumToStandard((self:GetCameraMovementModeFromSettings()))))
end

function u0:OnUserGameSettingsPropertyChanged(a2)
    -- Line: 416
    -- upvalues: CameraUtils (val)
    -- types: self: table, a2: string
    if a2 == "ComputerCameraMovementMode" then
        self:ActivateCameraController((CameraUtils.ConvertCameraModeEnumToStandard((self:GetCameraMovementModeFromSettings()))))
    end
end

function u0:Update(a2) -- Line: 423; upvalues: CameraInput (val)
    if self.activeCameraController then
        self.activeCameraController:UpdateMouseBehavior()

        local v1, v2 = self.activeCameraController:Update(a2)
        self.activeCameraController:ApplyVRTransform()

        if self.activeOcclusionModule then
            local v3, v4 = self.activeOcclusionModule:Update(a2, v1, v2)
            v1 = v3
            v2 = v4
        end

        game.Workspace.CurrentCamera.CFrame = v1
        game.Workspace.CurrentCamera.Focus = v2

        if self.activeTransparencyController then
            self.activeTransparencyController:Update()
        end

        if CameraInput.getInputEnabled() then
            CameraInput.resetInputForFrameEnd()
        end
    end
end

function u0:GetCameraControlChoice()
    -- Line: 446
    -- upvalues: Players (val), UserInputService (val), CameraUtils (val), UserGameSettings (val)
    local LocalPlayer = Players.LocalPlayer

    if not LocalPlayer then
        return
    end

    if self.lastInputType ~= Enum.UserInputType.Touch and not UserInputService.TouchEnabled then
        if LocalPlayer.DevComputerCameraMode == Enum.DevComputerCameraMovementMode.UserChoice then
            return CameraUtils.ConvertCameraModeEnumToStandard((CameraUtils.ConvertCameraModeEnumToStandard(UserGameSettings.ComputerCameraMovementMode)))
        end

        return CameraUtils.ConvertCameraModeEnumToStandard(LocalPlayer.DevComputerCameraMode)
    end

    if LocalPlayer.DevTouchCameraMode == Enum.DevTouchCameraMovementMode.UserChoice then
        return CameraUtils.ConvertCameraModeEnumToStandard(UserGameSettings.TouchCameraMovementMode)
    end

    return CameraUtils.ConvertCameraModeEnumToStandard(LocalPlayer.DevTouchCameraMode)
end

function u0:OnCharacterAdded(a2, a3) -- Line: 469
    if self.activeOcclusionModule then
        self.activeOcclusionModule:CharacterAdded(a2, a3)
    end
end

function u0:OnCharacterRemoving(a2, a3) -- Line: 475
    if self.activeOcclusionModule then
        self.activeOcclusionModule:CharacterRemoving(a2, a3)
    end
end

function u0.OnPlayerAdded(a1, a2) -- Line: 481
    a2.CharacterAdded:Connect(function(a1_2) -- Line: 482; upvalues: a1 (val), a2 (val)
        a1:OnCharacterAdded(a1_2, a2)
    end)

    a2.CharacterRemoving:Connect(function(a1_2) -- Line: 485; upvalues: a1 (val), a2 (val)
        a1:OnCharacterRemoving(a1_2, a2)
    end)
end

function u0:OnMouseLockToggled() -- Line: 490
    if self.activeMouseLockController then
        local IsMouseLocked = self.activeMouseLockController:GetIsMouseLocked()
        local MouseLockOffset = self.activeMouseLockController:GetMouseLockOffset()

        if self.activeCameraController then
            self.activeCameraController:SetIsMouseLocked(IsMouseLocked)
            self.activeCameraController:SetMouseLockOffset(MouseLockOffset)
        end
    end
end

local v1 = u0.new()

if success and err then
    return {}
end

return v1