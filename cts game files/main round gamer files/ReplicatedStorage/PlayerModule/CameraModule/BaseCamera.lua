-- Script path: game:GetService("ReplicatedStorage").PlayerModule.CameraModule.BaseCamera
-- Decompile time: 68.64 ms

local u3 = Vector2.new(0.2617993877991494, 0)
local u7 = Vector2.new(0.7853981633974483, 0)
local u11 = Vector2.new(0, 0)

require(script.Parent:WaitForChild("CameraUtils"))

local ZoomController = require(script.Parent:WaitForChild("ZoomController"))
local CameraToggleStateController = require(script.Parent:WaitForChild("CameraToggleStateController"))
local CameraInput = require(script.Parent:WaitForChild("CameraInput"))
local CameraUI = require(script.Parent:WaitForChild("CameraUI"))
local Players = game:GetService("Players")
local UserInputService = game:GetService("UserInputService")
local StarterGui = game:GetService("StarterGui")
local VRService = game:GetService("VRService")
local UserGameSettings = UserSettings():GetService("UserGameSettings")
local LocalPlayer = Players.LocalPlayer
local u79 = {}
u79.__index = u79

function u79.new() -- Line: 51; upvalues: u79 (val), LocalPlayer (val), UserGameSettings (val)
    local u3 = setmetatable(
        {},
        u79
    )
    u3.FIRST_PERSON_DISTANCE_THRESHOLD = 1
    u3.cameraType = nil
    u3.cameraMovementMode = nil
    u3.lastCameraTransform = nil
    u3.lastUserPanCamera = tick()
    u3.humanoidRootPart = nil
    u3.humanoidCache = {}
    u3.lastSubject = nil
    u3.lastSubjectPosition = Vector3.new(0, 5, 0)
    u3.lastSubjectCFrame = CFrame.new(u3.lastSubjectPosition)
    u3.defaultSubjectDistance = math.clamp(12.5, LocalPlayer.CameraMinZoomDistance, LocalPlayer.CameraMaxZoomDistance)
    u3.currentSubjectDistance = math.clamp(12.5, LocalPlayer.CameraMinZoomDistance, LocalPlayer.CameraMaxZoomDistance)
    u3.inFirstPerson = false
    u3.inMouseLockedMode = false
    u3.portraitMode = false
    u3.isSmallTouchScreen = false
    u3.resetCameraAngle = true
    u3.enabled = false
    u3.PlayerGui = nil
    u3.cameraChangedConn = nil
    u3.viewportSizeChangedConn = nil
    u3.shouldUseVRRotation = false
    u3.VRRotationIntensityAvailable = false
    u3.lastVRRotationIntensityCheckTime = 0
    u3.lastVRRotationTime = 0
    u3.vrRotateKeyCooldown = {}
    u3.cameraTranslationConstraints = Vector3.new(1, 1, 1)
    u3.humanoidJumpOrigin = nil
    u3.trackingHumanoid = nil
    u3.cameraFrozen = false
    u3.subjectStateChangedConn = nil
    u3.gamepadZoomPressConnection = nil
    u3.mouseLockOffset = Vector3.new(0, 0, 0)

    if LocalPlayer.Character then
        u3:OnCharacterAdded(LocalPlayer.Character)
    end

    LocalPlayer.CharacterAdded:Connect(function(a1) -- Line: 105; upvalues: u3 (val)
        u3:OnCharacterAdded(a1)
    end)

    if u3.cameraChangedConn then
        u3.cameraChangedConn:Disconnect()
    end

    u3.cameraChangedConn = (workspace:GetPropertyChangedSignal("CurrentCamera")):Connect(function()
        -- Line: 110
        -- upvalues: u3 (val)
        u3:OnCurrentCameraChanged()
    end)
    u3:OnCurrentCameraChanged()

    if u3.playerCameraModeChangeConn then
        u3.playerCameraModeChangeConn:Disconnect()
    end

    u3.playerCameraModeChangeConn = (LocalPlayer:GetPropertyChangedSignal("CameraMode")):Connect(function()
        -- Line: 116
        -- upvalues: u3 (val)
        u3:OnPlayerCameraPropertyChange()
    end)

    if u3.minDistanceChangeConn then
        u3.minDistanceChangeConn:Disconnect()
    end

    u3.minDistanceChangeConn = (LocalPlayer:GetPropertyChangedSignal("CameraMinZoomDistance")):Connect(function()
        -- Line: 121
        -- upvalues: u3 (val)
        u3:OnPlayerCameraPropertyChange()
    end)

    if u3.maxDistanceChangeConn then
        u3.maxDistanceChangeConn:Disconnect()
    end

    u3.maxDistanceChangeConn = (LocalPlayer:GetPropertyChangedSignal("CameraMaxZoomDistance")):Connect(function()
        -- Line: 126
        -- upvalues: u3 (val)
        u3:OnPlayerCameraPropertyChange()
    end)

    if u3.playerDevTouchMoveModeChangeConn then
        u3.playerDevTouchMoveModeChangeConn:Disconnect()
    end

    u3.playerDevTouchMoveModeChangeConn = (LocalPlayer:GetPropertyChangedSignal("DevTouchMovementMode")):Connect(function()
        -- Line: 131
        -- upvalues: u3 (val)
        u3:OnDevTouchMovementModeChanged()
    end)
    u3:OnDevTouchMovementModeChanged()

    if u3.gameSettingsTouchMoveMoveChangeConn then
        u3.gameSettingsTouchMoveMoveChangeConn:Disconnect()
    end

    u3.gameSettingsTouchMoveMoveChangeConn = (UserGameSettings:GetPropertyChangedSignal("TouchMovementMode")):Connect(function()
        -- Line: 137
        -- upvalues: u3 (val)
        u3:OnGameSettingsTouchMovementModeChanged()
    end)
    u3:OnGameSettingsTouchMovementModeChanged()
    UserGameSettings:SetCameraYInvertVisible()
    UserGameSettings:SetGamepadCameraSensitivityVisible()

    u3.hasGameLoaded = game:IsLoaded()

    if not u3.hasGameLoaded then
        u3.gameLoadedConn = game.Loaded:Connect(function() -- Line: 147; upvalues: u3 (val)
            u3.hasGameLoaded = true
            u3.gameLoadedConn:Disconnect()

            u3.gameLoadedConn = nil
        end)
    end

    u3:OnPlayerCameraPropertyChange()

    return u3
end

function u79.GetModuleName(a1) -- Line: 159
    return "BaseCamera"
end

function u79:OnCharacterAdded(a2) -- Line: 163; upvalues: UserInputService (val), LocalPlayer (val)
    local resetCameraAngle = self.resetCameraAngle or self:GetEnabled()
    self.resetCameraAngle = resetCameraAngle
    self.humanoidRootPart = nil

    if UserInputService.TouchEnabled then
        self.PlayerGui = LocalPlayer:WaitForChild("PlayerGui")

        for i, v in ipairs(a2:GetChildren()) do
            if v:IsA("Tool") then
                self.isAToolEquipped = true
            end
        end

        a2.ChildAdded:Connect(function(a1) -- Line: 173; upvalues: self (val)
            if a1:IsA("Tool") then
                self.isAToolEquipped = true
            end
        end)

        a2.ChildRemoved:Connect(function(a1) -- Line: 178; upvalues: self (val)
            if a1:IsA("Tool") then
                self.isAToolEquipped = false
            end
        end)
    end
end

function u79.GetHumanoidRootPart(a1) -- Line: 186; upvalues: LocalPlayer (val)
    if not a1.humanoidRootPart and LocalPlayer.Character then
        local Humanoid = LocalPlayer.Character:FindFirstChildOfClass("Humanoid")

        if Humanoid then
            a1.humanoidRootPart = Humanoid.RootPart
        end
    end

    return a1.humanoidRootPart
end

function u79.GetBodyPartToFollow(a1, a2, a3) -- Line: 198; types: a1: table, a2: userdata, a3: boolean
    if (a2:GetState()) == Enum.HumanoidStateType.Dead then
        local Parent = a2.Parent

        if Parent and Parent:IsA("Model") then
            return Parent:FindFirstChild("Head") or a2.RootPart
        end
    end

    return a2.RootPart
end

function u79.GetSubjectCFrame(a1) -- Line: 210; upvalues: VRService (val)
    local lastSubjectCFrame = a1.lastSubjectCFrame
    local CurrentCamera = workspace.CurrentCamera
    local CameraSubject = CurrentCamera and CurrentCamera.CameraSubject

    if not CameraSubject then
        return lastSubjectCFrame
    end

    if CameraSubject:IsA("Humanoid") then
        local v1 = (CameraSubject:GetState()) == Enum.HumanoidStateType.Dead

        if not VRService.VREnabled or not v1 or CameraSubject ~= a1.lastSubject then
            local RootPart = CameraSubject.RootPart

            if v1 and CameraSubject.Parent and CameraSubject.Parent:IsA("Model") then
                RootPart = CameraSubject.Parent:FindFirstChild("Head") or RootPart
            end

            if RootPart and RootPart:IsA("BasePart") then
                local v2

                if CameraSubject.RigType ~= Enum.HumanoidRigType.R15 then
                    v2 = Vector3.new(0, 1.5, 0)
                elseif not CameraSubject.AutomaticScalingEnabled then
                    v2 = Vector3.new(0, 2, 0)
                else
                    v2 = Vector3.new(0, 1.5, 0)
                    local RootPart_2 = CameraSubject.RootPart

                    if RootPart == RootPart_2 then
                        v2 = v2 + Vector3.new(0, (RootPart_2.Size.Y - 2) / 2, 0)
                    end
                end

                if v1 then
                    v2 = Vector3.new(0, 0, 0)
                end

                lastSubjectCFrame = RootPart.CFrame
                    * CFrame.new(v2 + CameraSubject.CameraOffset)
            end
        else
            lastSubjectCFrame = a1.lastSubjectCFrame
        end
    elseif CameraSubject:IsA("BasePart") then
        lastSubjectCFrame = CameraSubject.CFrame
    elseif CameraSubject:IsA("Model") then
        lastSubjectCFrame = if not CameraSubject.PrimaryPart then
            CFrame.new()
        else
            CameraSubject:GetPrimaryPartCFrame()
    end

    if lastSubjectCFrame then
        a1.lastSubjectCFrame = lastSubjectCFrame
    end

    return lastSubjectCFrame
end

function u79.GetSubjectVelocity(a1) -- Line: 279
    local CurrentCamera = workspace.CurrentCamera
    local CameraSubject = CurrentCamera and CurrentCamera.CameraSubject

    if not CameraSubject then
        return (Vector3.new(0, 0, 0))
    end

    if CameraSubject:IsA("BasePart") then
        return CameraSubject.Velocity
    end

    if CameraSubject:IsA("Humanoid") then
        local RootPart = CameraSubject.RootPart

        if RootPart then
            return RootPart.Velocity
        end

        return (Vector3.new(0, 0, 0))
    end

    if CameraSubject:IsA("Model") then
        local PrimaryPart = CameraSubject.PrimaryPart

        if PrimaryPart then
            return PrimaryPart.Velocity
        end
    end

    return (Vector3.new(0, 0, 0))
end

function u79.GetSubjectRotVelocity(a1) -- Line: 308
    local CurrentCamera = workspace.CurrentCamera
    local CameraSubject = CurrentCamera and CurrentCamera.CameraSubject

    if not CameraSubject then
        return (Vector3.new(0, 0, 0))
    end

    if CameraSubject:IsA("BasePart") then
        return CameraSubject.RotVelocity
    end

    if CameraSubject:IsA("Humanoid") then
        local RootPart = CameraSubject.RootPart

        if RootPart then
            return RootPart.RotVelocity
        end

        return (Vector3.new(0, 0, 0))
    end

    if CameraSubject:IsA("Model") then
        local PrimaryPart = CameraSubject.PrimaryPart

        if PrimaryPart then
            return PrimaryPart.RotVelocity
        end
    end

    return (Vector3.new(0, 0, 0))
end

function u79.StepZoom(a1) -- Line: 337; upvalues: CameraInput (val), ZoomController (val)
    local currentSubjectDistance = a1.currentSubjectDistance
    local v1 = CameraInput.getZoomDelta()
    local v2 = math.abs(v1)

    if v2 > 0 then
        v2 = if not (v1 > 0) then
            math.max((currentSubjectDistance + v1) / (1 - v1 * 0.5), 0.5)
        else
            math.max(currentSubjectDistance + v1 * (currentSubjectDistance * 0.5 + 1), a1.FIRST_PERSON_DISTANCE_THRESHOLD)

        if v2 < a1.FIRST_PERSON_DISTANCE_THRESHOLD then
            v2 = 0.5
        end

        a1:SetCameraToSubjectDistance(v2)
    end

    return ZoomController.GetZoomRadius()
end

function u79:GetSubjectPosition() -- Line: 362; upvalues: VRService (val)
    local lastSubjectPosition = self.lastSubjectPosition
    local CurrentCamera = game.Workspace.CurrentCamera
    local CameraSubject = CurrentCamera and CurrentCamera.CameraSubject

    if not CameraSubject then
        return
    end

    if CameraSubject:IsA("Humanoid") then
        local v1 = (CameraSubject:GetState()) == Enum.HumanoidStateType.Dead

        if not VRService.VREnabled or not v1 or CameraSubject ~= self.lastSubject then
            local RootPart = CameraSubject.RootPart

            if v1 and CameraSubject.Parent and CameraSubject.Parent:IsA("Model") then
                RootPart = CameraSubject.Parent:FindFirstChild("Head") or RootPart
            end

            if RootPart and RootPart:IsA("BasePart") then
                local v2

                if CameraSubject.RigType ~= Enum.HumanoidRigType.R15 then
                    v2 = Vector3.new(0, 1.5, 0)
                elseif not CameraSubject.AutomaticScalingEnabled then
                    v2 = Vector3.new(0, 2, 0)
                else
                    v2 = Vector3.new(0, 1.5, 0)

                    if RootPart == CameraSubject.RootPart then
                        v2 = v2
                            + Vector3.new(0, CameraSubject.RootPart.Size.Y / 2 - 1, 0)
                    end
                end

                if v1 then
                    v2 = Vector3.new(0, 0, 0)
                end

                lastSubjectPosition = RootPart.CFrame.p
                    + RootPart.CFrame:vectorToWorldSpace(v2 + CameraSubject.CameraOffset)
            end
        else
            lastSubjectPosition = self.lastSubjectPosition
        end
    elseif CameraSubject:IsA("VehicleSeat") then
        local v3 = Vector3.new(0, 5, 0)

        if VRService.VREnabled then
            v3 = Vector3.new(0, 4, 0)
        end

        lastSubjectPosition = CameraSubject.CFrame.p
            + CameraSubject.CFrame:vectorToWorldSpace(v3)
    elseif CameraSubject:IsA("SkateboardPlatform") then
        lastSubjectPosition = CameraSubject.CFrame.p + Vector3.new(0, 5, 0)
    elseif CameraSubject:IsA("BasePart") then
        lastSubjectPosition = CameraSubject.CFrame.p
    elseif CameraSubject:IsA("Model") then
        lastSubjectPosition = if not CameraSubject.PrimaryPart then
            CameraSubject:GetModelCFrame().p
        else
            CameraSubject:GetPrimaryPartCFrame().p
    end

    self.lastSubject = CameraSubject
    self.lastSubjectPosition = lastSubjectPosition

    return lastSubjectPosition
end

function u79:UpdateDefaultSubjectDistance() -- Line: 435; upvalues: LocalPlayer (val)
    if self.portraitMode then
        self.defaultSubjectDistance = math.clamp(25, LocalPlayer.CameraMinZoomDistance, LocalPlayer.CameraMaxZoomDistance)
        return
    end

    self.defaultSubjectDistance = math.clamp(12.5, LocalPlayer.CameraMinZoomDistance, LocalPlayer.CameraMaxZoomDistance)
end

function u79:OnViewportSizeChanged() -- Line: 443; upvalues: UserInputService (val)
    local ViewportSize = game.Workspace.CurrentCamera.ViewportSize
    self.portraitMode = ViewportSize.X < ViewportSize.Y
    local TouchEnabled = UserInputService.TouchEnabled

    if TouchEnabled then
        TouchEnabled = true

        if not (ViewportSize.Y < 500) then
            TouchEnabled = ViewportSize.X < 700
        end
    end

    self.isSmallTouchScreen = TouchEnabled
    self:UpdateDefaultSubjectDistance()
end

function u79:OnCurrentCameraChanged() -- Line: 452; upvalues: UserInputService (val)
    if UserInputService.TouchEnabled then
        if self.viewportSizeChangedConn then
            self.viewportSizeChangedConn:Disconnect()

            self.viewportSizeChangedConn = nil
        end

        local CurrentCamera = game.Workspace.CurrentCamera

        if CurrentCamera then
            self:OnViewportSizeChanged()

            self.viewportSizeChangedConn = (CurrentCamera:GetPropertyChangedSignal("ViewportSize")):Connect(function()
                -- Line: 463
                -- upvalues: self (val)
                self:OnViewportSizeChanged()
            end)
        end
    end

    if self.cameraSubjectChangedConn then
        self.cameraSubjectChangedConn:Disconnect()

        self.cameraSubjectChangedConn = nil
    end

    local CurrentCamera_2 = game.Workspace.CurrentCamera

    if CurrentCamera_2 then
        self.cameraSubjectChangedConn = (CurrentCamera_2:GetPropertyChangedSignal("CameraSubject")):Connect(function()
            -- Line: 476
            -- upvalues: self (val)
            self:OnNewCameraSubject()
        end)
        self:OnNewCameraSubject()
    end
end

function u79:OnDynamicThumbstickEnabled() -- Line: 483; upvalues: UserInputService (val)
    if UserInputService.TouchEnabled then
        self.isDynamicThumbstickEnabled = true
    end
end

function u79:OnDynamicThumbstickDisabled() -- Line: 489
    self.isDynamicThumbstickEnabled = false
end

function u79:OnGameSettingsTouchMovementModeChanged()
    -- Line: 493
    -- upvalues: LocalPlayer (val), UserGameSettings (val)
    if LocalPlayer.DevTouchMovementMode ~= Enum.DevTouchMovementMode.UserChoice then
        return
    end

    if UserGameSettings.TouchMovementMode ~= Enum.TouchMovementMode.DynamicThumbstick
        and UserGameSettings.TouchMovementMode ~= Enum.TouchMovementMode.Default then
        self:OnDynamicThumbstickDisabled()
        return
    end

    self:OnDynamicThumbstickEnabled()
end

function u79:OnDevTouchMovementModeChanged() -- Line: 504; upvalues: LocalPlayer (val)
    if LocalPlayer.DevTouchMovementMode == Enum.DevTouchMovementMode.DynamicThumbstick then
        self:OnDynamicThumbstickEnabled()
        return
    end

    self:OnGameSettingsTouchMovementModeChanged()
end

function u79:OnPlayerCameraPropertyChange() -- Line: 512
    self:SetCameraToSubjectDistance(self.currentSubjectDistance)
end

function u79.GetCameraHeight(a1) -- Line: 517; upvalues: VRService (val)
    if VRService.VREnabled and not a1.inFirstPerson then
        return 0.25881904510252074 * a1.currentSubjectDistance
    end

    return 0
end

function u79.InputTranslationToCameraAngleChange(a1, a2, a3) -- Line: 524
    return a2 * a3
end

function u79:GamepadZoomPress() -- Line: 528
    local CameraToSubjectDistance = self:GetCameraToSubjectDistance()

    if CameraToSubjectDistance > 15 then
        self:SetCameraToSubjectDistance(10)
        return
    end

    if CameraToSubjectDistance > 5 then
        self:SetCameraToSubjectDistance(0)
        return
    end

    self:SetCameraToSubjectDistance(20)
end

function u79.Enable(a1, a2)
    -- Line: 540
    -- upvalues: CameraInput (val), LocalPlayer (val)
    -- types: a1: table, a2: boolean
    if a1.enabled ~= a2 then
        a1.enabled = a2

        if not a1.enabled then
            CameraInput.setInputEnabled(false)

            if a1.gamepadZoomPressConnection then
                a1.gamepadZoomPressConnection:Disconnect()

                a1.gamepadZoomPressConnection = nil
            end

            a1:Cleanup()
        else
            CameraInput.setInputEnabled(true)

            a1.gamepadZoomPressConnection = CameraInput.gamepadZoomPress:Connect(function()
                -- Line: 546
                -- upvalues: a1 (val)
                a1:GamepadZoomPress()
            end)

            if LocalPlayer.CameraMode == Enum.CameraMode.LockFirstPerson then
                a1.currentSubjectDistance = 0.5

                if not a1.inFirstPerson then
                    a1:EnterFirstPerson()
                end
            end
        end
    end
end

function u79:GetEnabled() -- Line: 569
    return self.enabled
end

function u79:Cleanup() -- Line: 573; upvalues: UserInputService (val)
    if self.subjectStateChangedConn then
        self.subjectStateChangedConn:Disconnect()

        self.subjectStateChangedConn = nil
    end

    if self.viewportSizeChangedConn then
        self.viewportSizeChangedConn:Disconnect()

        self.viewportSizeChangedConn = nil
    end

    self.lastCameraTransform = nil
    self.lastSubjectCFrame = nil

    if UserInputService.MouseBehavior ~= Enum.MouseBehavior.LockCenter then
        UserInputService.MouseBehavior = Enum.MouseBehavior.Default
    end
end

function u79.UpdateMouseBehavior(a1)
    -- Line: 591
    -- upvalues: UserGameSettings (val), CameraUI (val), CameraInput (val), CameraToggleStateController (val)
    -- upvalues: UserInputService (val)
    local v1 = UserGameSettings.ComputerMovementMode == Enum.ComputerMovementMode.ClickToMove

    if a1.isCameraToggle and not v1 then
        CameraUI.setCameraModeToastEnabled(true)
        CameraInput.enableCameraToggleInput()
        CameraToggleStateController(a1.inFirstPerson)

        return
    end

    CameraUI.setCameraModeToastEnabled(false)
    CameraInput.disableCameraToggleInput()

    if not a1.inFirstPerson and not a1.inMouseLockedMode then
        UserGameSettings.RotationType = Enum.RotationType.MovementRelative
        UserInputService.MouseBehavior = Enum.MouseBehavior.Default

        return
    end

    UserGameSettings.RotationType = Enum.RotationType.CameraRelative
    UserInputService.MouseBehavior = Enum.MouseBehavior.LockCenter
end

function u79.UpdateForDistancePropertyChange(a1) -- Line: 612
    a1:SetCameraToSubjectDistance(a1.currentSubjectDistance)
end

function u79:SetCameraToSubjectDistance(a2)
    -- Line: 617
    -- upvalues: LocalPlayer (val), ZoomController (val)
    -- types: self: table, a2: number
    local currentSubjectDistance = self.currentSubjectDistance

    if LocalPlayer.CameraMode ~= Enum.CameraMode.LockFirstPerson then
        local v1 = math.clamp(a2, LocalPlayer.CameraMinZoomDistance, LocalPlayer.CameraMaxZoomDistance)

        if not (v1 < 1) then
            self.currentSubjectDistance = v1

            if self.inFirstPerson then
                self:LeaveFirstPerson()
            end
        else
            self.currentSubjectDistance = 0.5

            if not self.inFirstPerson then
                self:EnterFirstPerson()
            end
        end
    else
        self.currentSubjectDistance = 0.5

        if not self.inFirstPerson then
            self:EnterFirstPerson()
        end
    end

    ZoomController.SetZoomParameters(self.currentSubjectDistance, (math.sign(a2 - currentSubjectDistance)))

    return self.currentSubjectDistance
end

function u79.SetCameraType(a1, a2) -- Line: 645
    a1.cameraType = a2
end

function u79.GetCameraType(a1) -- Line: 650
    return a1.cameraType
end

function u79.SetCameraMovementMode(a1, a2) -- Line: 654
    a1.cameraMovementMode = a2
end

function u79.GetCameraMovementMode(a1) -- Line: 658
    return a1.cameraMovementMode
end

function u79.SetIsMouseLocked(a1, a2) -- Line: 662; types: a1: table, a2: boolean
    a1.inMouseLockedMode = a2
end

function u79.GetIsMouseLocked(a1) -- Line: 666
    return a1.inMouseLockedMode
end

function u79.SetMouseLockOffset(a1, a2) -- Line: 670
    a1.mouseLockOffset = a2
end

function u79.GetMouseLockOffset(a1) -- Line: 674
    return a1.mouseLockOffset
end

function u79.InFirstPerson(a1) -- Line: 678
    return a1.inFirstPerson
end

function u79.EnterFirstPerson(a1) -- Line: 682
end

function u79.LeaveFirstPerson(a1) -- Line: 686
end

function u79:GetCameraToSubjectDistance() -- Line: 690
    return self.currentSubjectDistance
end

function u79.GetMeasuredDistanceToFocus(a1) -- Line: 694
    local CurrentCamera = game.Workspace.CurrentCamera

    if CurrentCamera then
        return (CurrentCamera.CoordinateFrame.p - CurrentCamera.Focus.p).magnitude
    end

    return nil
end

function u79.GetCameraLookVector(a1) -- Line: 702
    return game.Workspace.CurrentCamera
        and game.Workspace.CurrentCamera.CFrame.lookVector
        or Vector3.new(0, 0, 1)
end

function u79:CalculateNewLookCFrameFromArg(a2, a3) -- Line: 706; types: self: table, a2: vector?, a3: userdata
    local CameraLookVector = a2 or self:GetCameraLookVector()
    local v1 = math.asin(CameraLookVector.y)
    v1 = Vector2.new(a3.x, (math.clamp(a3.y, v1 + -1.3962634015954636, v1 + 1.3962634015954636)))
    local v2 = CFrame.new(Vector3.new(0, 0, 0), CameraLookVector)

    return CFrame.Angles(0, -v1.x, 0) * v2 * CFrame.Angles(-v1.y, 0, 0)
end

function u79.CalculateNewLookVectorFromArg(a1, a2, a3) -- Line: 716; types: a1: table, a2: vector?, a3: userdata
    return a1:CalculateNewLookCFrameFromArg(a2, a3).lookVector
end

function u79.CalculateNewLookVectorVRFromArg(a1, a2) -- Line: 721; types: a1: table, a2: userdata
    local unit = ((a1:GetSubjectPosition() - game.Workspace.CurrentCamera.CFrame.p) * Vector3.new(1, 0, 1)).unit
    local v1 = Vector2.new(a2.x, 0)
    local v2 = CFrame.new(Vector3.new(0, 0, 0), unit)

    return ((CFrame.Angles(0, -v1.x, 0) * v2 * CFrame.Angles(-v1.y, 0, 0)).lookVector * Vector3.new(1, 0, 1)).unit
end

function u79.GetHumanoid(a1) -- Line: 731; upvalues: LocalPlayer (val)
    local Character = LocalPlayer and LocalPlayer.Character

    if not Character then
        return nil
    end

    local v1 = a1.humanoidCache[LocalPlayer]

    if v1 and v1.Parent == Character then
        return v1
    end

    a1.humanoidCache[LocalPlayer] = nil
    local Humanoid = Character:FindFirstChildOfClass("Humanoid")

    if Humanoid then
        a1.humanoidCache[LocalPlayer] = Humanoid
    end

    return Humanoid
end

function u79.GetHumanoidPartToFollow(a1, a2, a3) -- Line: 749; types: a1: table, a2: userdata
    if a3 ~= Enum.HumanoidStateType.Dead then
        return a2.Torso
    end

    local Parent = a2.Parent

    if Parent then
        return Parent:FindFirstChild("Head") or a2.Torso
    end

    return a2.Torso
end

function u79.ApplyVRTransform(a1) -- Line: 762; upvalues: VRService (val)
    if not VRService.VREnabled then
        return
    end

    local humanoidRootPart = a1.humanoidRootPart and a1.humanoidRootPart:FindFirstChild("RootJoint")

    if not humanoidRootPart then
        return
    end

    local CameraSubject = game.Workspace.CurrentCamera.CameraSubject
    local v1 = CameraSubject and CameraSubject:IsA("VehicleSeat")

    if a1.inFirstPerson and not v1 then
        local v2 = VRService:GetUserCFrame(Enum.UserCFrame.Head)
        humanoidRootPart.C0 = (CFrame.new((v2 - v2.p):vectorToObjectSpace(v2.p)))
            * CFrame.new(0, 0, 0, -1, 0, 0, 0, 0, 1, 0, 1, 0)

        return
    end

    humanoidRootPart.C0 = CFrame.new(0, 0, 0, -1, 0, 0, 0, 0, 1, 0, 1, 0)
end

function u79.IsInFirstPerson(a1) -- Line: 784
    return a1.inFirstPerson
end

function u79.ShouldUseVRRotation(a1) -- Line: 788; upvalues: VRService (val), StarterGui (val)
    if not VRService.VREnabled then
        return false
    end

    if not a1.VRRotationIntensityAvailable and tick() - a1.lastVRRotationIntensityCheckTime < 1 then
        return false
    end

    local success, err = pcall(function() -- Line: 797; upvalues: StarterGui (upval)
        return StarterGui:GetCore("VRRotationIntensity")
    end)
    a1.VRRotationIntensityAvailable = success and err ~= nil
    a1.lastVRRotationIntensityCheckTime = tick()
    local v1 = success

    if v1 then
        v1 = false

        if err ~= nil then
            v1 = err ~= "Smooth"
        end
    end

    a1.shouldUseVRRotation = v1

    return a1.shouldUseVRRotation
end

function u79.GetVRRotationInput(a1) -- Line: 806; upvalues: u11 (val), StarterGui (val)
    local v1 = u11
    local success, err = pcall(function() -- Line: 808; upvalues: StarterGui (upval)
        return StarterGui:GetCore("VRRotationIntensity")
    end)

    if not success then
        return
    end

    local v2 = u11
    local v3 = tick() - a1.lastVRRotationTime
    local v4 = a1:GetRepeatDelayValue(err) <= v3
    v3 = math.abs(v2.x)

    if not (a1:GetActivateValue() <= v3) then
        if (math.abs(v2.x)) < a1:GetActivateValue() - 0.1 then
            a1.vrRotateKeyCooldown[Enum.KeyCode.Thumbstick2] = nil
        end
    elseif v4 or not a1.vrRotateKeyCooldown[Enum.KeyCode.Thumbstick2] then
        v3 = 1

        if v2.x < 0 then
            v3 = -1
        end

        v1 = v1 + a1:GetRotateAmountValue(err) * v3
        a1.vrRotateKeyCooldown[Enum.KeyCode.Thumbstick2] = true
    end

    a1.vrRotateKeyCooldown[Enum.KeyCode.Left] = nil
    a1.vrRotateKeyCooldown[Enum.KeyCode.Right] = nil

    if v1 ~= u11 then
        a1.lastVRRotationTime = tick()
    end

    return v1
end

function u79:CancelCameraFreeze(a2) -- Line: 840; types: self: table, a2: boolean
    if not a2 then
        self.cameraTranslationConstraints = Vector3.new(self.cameraTranslationConstraints.x, 1, self.cameraTranslationConstraints.z)
    end

    if self.cameraFrozen then
        self.trackingHumanoid = nil
        self.cameraFrozen = false
    end
end

function u79:StartCameraFreeze(a2, a3) -- Line: 850; types: self: table, a2: vector, a3: userdata
    if not self.cameraFrozen then
        self.humanoidJumpOrigin = a2
        self.trackingHumanoid = a3
        self.cameraTranslationConstraints = Vector3.new(self.cameraTranslationConstraints.x, 0, self.cameraTranslationConstraints.z)
        self.cameraFrozen = true
    end
end

function u79:OnNewCameraSubject() -- Line: 859; upvalues: VRService (val)
    if self.subjectStateChangedConn then
        self.subjectStateChangedConn:Disconnect()

        self.subjectStateChangedConn = nil
    end

    local CurrentCamera = workspace.CurrentCamera

    if CurrentCamera then
        CurrentCamera = workspace.CurrentCamera.CameraSubject
    end

    if self.trackingHumanoid ~= CurrentCamera then
        self:CancelCameraFreeze()
    end

    if CurrentCamera and CurrentCamera:IsA("Humanoid") then
        self.subjectStateChangedConn = CurrentCamera.StateChanged:Connect(function(a1, a2)
            -- Line: 870
            -- upvalues: VRService (upval), self (val), CurrentCamera (val)
            if VRService.VREnabled
                and a2 == Enum.HumanoidStateType.Jumping
                and not self.inFirstPerson then
                self:StartCameraFreeze(self:GetSubjectPosition(), CurrentCamera)
                return
            end

            if a2 ~= Enum.HumanoidStateType.Jumping
                and a2 ~= Enum.HumanoidStateType.Freefall then
                self:CancelCameraFreeze(true)
            end
        end)
    end
end

function u79.GetVRFocus(a1, a2, a3) -- Line: 880
    local v1 = a1.LastCameraFocus or a2

    if not a1.cameraFrozen then
        a1.cameraTranslationConstraints = Vector3.new(a1.cameraTranslationConstraints.x, math.min(1, a1.cameraTranslationConstraints.y + 0.42 * a3), a1.cameraTranslationConstraints.z)
    end

    local v2 = if not a1.cameraFrozen
        or not a1.humanoidJumpOrigin or not (v1.y < a1.humanoidJumpOrigin.y) then
        CFrame.new((Vector3.new(a2.x, v1.y, a2.z)):lerp(a2, a1.cameraTranslationConstraints.y))
    else
        CFrame.new((Vector3.new(a2.x, math.min(a1.humanoidJumpOrigin.y, v1.y + 5 * a3), a2.z)))

    if a1.cameraFrozen then
        if a1.inFirstPerson then
            a1:CancelCameraFreeze()
        end

        if a1.humanoidJumpOrigin and a2.y < a1.humanoidJumpOrigin.y - 0.5 then
            a1:CancelCameraFreeze()
        end
    end

    return v2
end

function u79.GetRotateAmountValue(a1, a2)
    -- Line: 907
    -- upvalues: StarterGui (val), u3 (val), u7 (val), u11 (val)
    -- types: a1: table, a2: string?
    local v1 = a2 or StarterGui:GetCore("VRRotationIntensity")

    if v1 then
        if v1 == "Low" then
            return u3
        end

        if v1 == "High" then
            return u7
        end
    end

    return u11
end

function u79.GetRepeatDelayValue(a1, a2) -- Line: 919; upvalues: StarterGui (val); types: a1: table, a2: string?
    local v1 = a2 or StarterGui:GetCore("VRRotationIntensity")

    if v1 then
        if v1 == "Low" then
            return 0.1
        end

        if v1 == "High" then
            return 0.4
        end
    end

    return 0
end

function u79.Update(a1, a2) -- Line: 931
    error("BaseCamera:Update() This is a virtual function that should never be getting called.", 2)
end

return u79