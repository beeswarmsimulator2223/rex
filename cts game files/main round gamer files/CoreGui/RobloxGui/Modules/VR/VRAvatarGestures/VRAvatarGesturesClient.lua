-- Script path: game:GetService("CoreGui").RobloxGui.Modules.VR.VRAvatarGestures.VRAvatarGesturesClient
-- Decompile time: 17.18 ms

local VRService = game:GetService("VRService")
local Players = game:GetService("Players")
local RunService = game:GetService("RunService")
local RobloxReplicatedStorage = game:GetService("RobloxReplicatedStorage")
local CorePackages = game:GetService("CorePackages")
local RobloxGui = (game:GetService("CoreGui")):WaitForChild("RobloxGui")
local RbxAnalyticsService = game:GetService("RbxAnalyticsService")
local CoreScriptsCommon = require(CorePackages.Workspace.Packages.CoreScriptsCommon)
local ConnectionUtil = CoreScriptsCommon.ConnectionUtil
local AvatarUtil = CoreScriptsCommon.AvatarUtil
local FFlagVRAvatarUseExtractedModules = require(RobloxGui.Modules.Flags.FFlagVRAvatarUseExtractedModules)
local VRGesturesMath = require(script.Parent.VRGesturesMath)
local u61 = game:DefineFastFlag("DebugImmersionModeNonVR", false)
local u67 = game:DefineFastFlag("VRAvatarGesturesFixFirstPersonHeadScale", false)
local u73 = game:DefineFastInt("VRAvatarGesturesAnalyticsThrottleHundrethsPercent", 0)

local function isVRFirstPerson(a1)
    -- Line: 33
    -- upvalues: FFlagVRAvatarUseExtractedModules (val), VRGesturesMath (val), u67 (val)
    -- types: a1: userdata
    if FFlagVRAvatarUseExtractedModules then
        return VRGesturesMath.isVRFirstPerson(a1.CFrame.Position, a1.Focus.Position, a1.HeadScale, u67)
    end

    local v1 = 5

    if u67 then
        v1 = 5 * a1.HeadScale
    end

    return (a1.CFrame.Position - a1.Focus.Position).Magnitude <= v1
end

local u75 = {}
u75.__index = u75

function u75.new() -- Line: 76; upvalues: u75 (val), ConnectionUtil (val), VRService (val)
    local u3 = setmetatable(
        {},
        u75
    )
    u3.partCFrameMap = {}
    u3.connections = ConnectionUtil.new()
    u3.analyticsSendEnabled = true

    u3.connections:connect(
        "AvatarGestures",
        VRService:GetPropertyChangedSignal("AvatarGestures"),
        function() -- Line: 81; upvalues: u3 (val)
            u3:onAvatarGesturesChanged()
        end
    )

    if VRService.AvatarGestures then
        u3:onAvatarGesturesChanged()
    end

    return u3
end

function u75:onCharacterChanged(a2)
    -- Line: 86
    -- upvalues: FFlagVRAvatarUseExtractedModules (val), VRGesturesMath (val), u67 (val), VRService (val)
    local v1
    local Humanoid = a2:FindFirstChild("Humanoid")

    if not Humanoid then
        return
    end

    for k, v in pairs({"TrackedIKLeftHand", "TrackedIKRightHand", "TrackedIKHead"}) do
        v1 = Humanoid:FindFirstChild(v)

        if v1 then
            v1.SmoothTime = 0
        end
    end

    local CurrentCamera = workspace.CurrentCamera

    if not CurrentCamera then
        return
    end

    local function updateSeated(a1)
        -- Line: 107
        -- upvalues: CurrentCamera (val), FFlagVRAvatarUseExtractedModules (upval), VRGesturesMath (upval), u67 (upval)
        -- upvalues: Humanoid (val)
        local v1
        local CameraSubject = CurrentCamera.CameraSubject
            and CurrentCamera.CameraSubject:IsA("VehicleSeat")
        local v2 = CurrentCamera

        if not FFlagVRAvatarUseExtractedModules then
            local v3 = 5

            if u67 then
                v3 = 5 * v2.HeadScale
            end

            v1 = (v2.CFrame.Position - v2.Focus.Position).Magnitude <= v3
        else
            v1 = VRGesturesMath.isVRFirstPerson(v2.CFrame.Position, v2.Focus.Position, v2.HeadScale, u67)
        end

        local TrackedIKHead = Humanoid:FindFirstChild("TrackedIKHead")

        if TrackedIKHead then
            if a1 and not CameraSubject and v1 then
                TrackedIKHead.Type = Enum.IKControlType.Transform
                return
            end

            TrackedIKHead.Type = Enum.IKControlType.Rotation
        end
    end

    updateSeated(Humanoid.Sit)

    self.connections:connect(
        "Seated",
        Humanoid.Seated,
        function(a1)
            -- Line: 123
            -- upvalues: updateSeated (val), CurrentCamera (val), FFlagVRAvatarUseExtractedModules (upval)
            -- upvalues: VRGesturesMath (upval), u67 (upval), VRService (upval)
            updateSeated(a1)

            if a1 then
                local v1
                local v2 = CurrentCamera

                if not FFlagVRAvatarUseExtractedModules then
                    local v3 = 5

                    if u67 then
                        v3 = 5 * v2.HeadScale
                    end

                    v1 = (v2.CFrame.Position - v2.Focus.Position).Magnitude <= v3
                else
                    v1 = VRGesturesMath.isVRFirstPerson(v2.CFrame.Position, v2.Focus.Position, v2.HeadScale, u67)
                end

                if v1 then
                    VRService:RecenterUserHeadCFrame()
                end
            end
        end
    )
end

function u75:onAvatarGesturesChanged()
    -- Line: 132
    -- upvalues: VRService (val), u61 (val), RobloxReplicatedStorage (val), AvatarUtil (val), Players (val)
    -- upvalues: RbxAnalyticsService (val), u73 (val)
    if not VRService.AvatarGestures then
        if VRService.VREnabled or u61 then
            local AvatarGesturesVRPlayer_2 = RobloxReplicatedStorage:FindFirstChild("AvatarGesturesVRPlayer")

            if AvatarGesturesVRPlayer_2 then
                AvatarGesturesVRPlayer_2:FireServer(false)
            end
        end

        self.connections:disconnectAll()

        self.connections:connect(
            "AvatarGestures",
            VRService:GetPropertyChangedSignal("AvatarGestures"),
            function() -- Line: 178; upvalues: self (val)
                self:onAvatarGesturesChanged()
            end
        )

        return
    end

    if not VRService.VREnabled and not u61 then
        return
    end

    local AvatarGesturesVRPlayer = RobloxReplicatedStorage:WaitForChild("AvatarGesturesVRPlayer", 5)

    if not AvatarGesturesVRPlayer then
        warn("VRService.AvatarGestures failed to connect to server")
        return
    end

    AvatarGesturesVRPlayer:FireServer(true)
    self:connectInputCFrames()

    if not self.avatarUtil then
        self.avatarUtil = AvatarUtil.new()
        self.avatarUtil:connectLocalCharacterChanges(function(a1) -- Line: 149; upvalues: self (val)
            self:onCharacterChanged(a1)
        end)
    elseif Players.LocalPlayer and Players.LocalPlayer.Character then
        self:onCharacterChanged(Players.LocalPlayer.Character)
    end

    if not self.analyticsSendEnabled then
        return
    end

    self.analyticsSendEnabled = nil
    RbxAnalyticsService:ReportInfluxSeries(
        "VRAvatarGestures",
        {calledFrom = "ClientJoined", placeId = game.PlaceId},
        u73
    )
end

function u75.updateCFrames(a1, a2, a3)
    -- Line: 182
    -- upvalues: Players (val), VRService (val), FFlagVRAvatarUseExtractedModules (val), VRGesturesMath (val), u67 (val)
    local LocalPlayer = Players.LocalPlayer

    if not Players.LocalPlayer then
        return
    end

    local Character = LocalPlayer.Character

    if not LocalPlayer.Character then
        return
    end

    local v1 = Character:FindFirstChild(a2)

    if not v1 then
        return
    end

    local CurrentCamera = workspace.CurrentCamera

    if not CurrentCamera then
        return
    end

    if not v1:FindFirstChild(a2 .. "Attachment") then
        return
    end

    local v2 = v1:FindFirstChild(a2 .. "AlignPosition")

    if not v2 then
        return
    end

    local v3 = v1:FindFirstChild(a2 .. "AlignOrientation")

    if not v3 then
        return
    end

    if not VRService.VREnabled then
        local HumanoidRootPart = Character:FindFirstChild("HumanoidRootPart")
        local v4 = if a2 == "TrackedHead" then
            HumanoidRootPart.CFrame * a3
        else
            HumanoidRootPart.CFrame * a3
                * CFrame.Angles(0, 0, (math.rad((time()) * 30)))
                * CFrame.new(1, 0, -0.5)

        if HumanoidRootPart then
            v2.Position = v4.Position
            v3.CFrame = v4
        end
    else
        local v5, v6
        local v7 = a3.Rotation + a3.Position * CurrentCamera.HeadScale
        local v8 = CurrentCamera.CFrame * v7
        local Head = Character:FindFirstChild("Head")

        if not FFlagVRAvatarUseExtractedModules then
            v6 = 5

            if u67 then
                v6 = 5 * CurrentCamera.HeadScale
            end

            v5 = (CurrentCamera.CFrame.Position - CurrentCamera.Focus.Position).Magnitude
                <= v6
        else
            v5 = VRGesturesMath.isVRFirstPerson(CurrentCamera.CFrame.Position, CurrentCamera.Focus.Position, CurrentCamera.HeadScale, u67)
        end

        if v5 or not Head then
            v2.Position = v8.Position

            if a2 == "TrackedHead" then
                v3.CFrame = v8
            else
                v3.CFrame = v8 * CFrame.Angles(1.5707963267948966, 0, 0)
            end
        else
            local UserCFrame = VRService:GetUserCFrame(Enum.UserCFrame.Head)
            v6 = CurrentCamera.CFrame
                * (UserCFrame.Rotation + UserCFrame.Position * CurrentCamera.HeadScale)
                * CFrame.new(0, 0, 0.5)

            if a2 == "TrackedHead" then
                local CFrame_3 = Character.PrimaryPart.CFrame

                if not FFlagVRAvatarUseExtractedModules then
                    v2.Position = (CFrame_3 * CFrame.new(0, CFrame_3.Position.Y * 0.25, -CFrame_3.Position.Y * 0.125)).Position
                else
                    v2.Position = VRGesturesMath.getThirdPersonHeadTargetPosition(CFrame_3)
                end

                v3.CFrame = CFrame_3 * v7
            else
                local v9 = Head.CFrame:ToWorldSpace((v6:ToObjectSpace(v8)))
                v2.Position = v9.Position
                v3.CFrame = v9 * CFrame.Angles(1.5707963267948966, 0, 0)
            end
        end
    end

    v1.CFrame = (CFrame.new(v2.Position)) * v3.CFrame.Rotation
end

function u75:steppedCframes() -- Line: 278
    for k, v in pairs(self.partCFrameMap) do
        self:updateCFrames(k, v)
    end
end

function u75:connectInputCFrames() -- Line: 284; upvalues: VRService (val), u61 (val), RunService (val)
    if VRService.VREnabled then
        self.connections:connect(
            "UserCFrameChanged",
            VRService.UserCFrameChanged,
            function(a1, a2) -- Line: 286; upvalues: self (val)
                if a1 == Enum.UserCFrame.LeftHand then
                    self.partCFrameMap.TrackedLeftHand = a2
                    return
                end

                if a1 == Enum.UserCFrame.RightHand then
                    self.partCFrameMap.TrackedRightHand = a2
                    return
                end

                if a1 == Enum.UserCFrame.Head then
                    self.partCFrameMap.TrackedHead = a2
                end
            end
        )
    elseif u61 then
        self.connections:connect(
            "NonVRSimulateInput",
            RunService.RenderStepped,
            function(a1) -- Line: 296; upvalues: self (val)
                self.partCFrameMap.TrackedLeftHand = CFrame.new(-0.5, 0, -0.5)
                self.partCFrameMap.TrackedRightHand = CFrame.new(0.5, 0, -0.5)
                self.partCFrameMap.TrackedHead = CFrame.new(0, 1, 0)
            end
        )
    end

    if VRService.VREnabled or u61 then
        self.connections:connect(
            "RenderStepped",
            RunService.RenderStepped,
            function(a1) -- Line: 304; upvalues: self (val)
                self:steppedCframes()
            end
        )
    end
end

return u75.new()