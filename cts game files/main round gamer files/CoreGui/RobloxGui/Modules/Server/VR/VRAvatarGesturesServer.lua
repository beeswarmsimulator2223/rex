-- Script path: game:GetService("CoreGui").RobloxGui.Modules.Server.VR.VRAvatarGesturesServer
-- Decompile time: 13.20 ms

local CorePackages = game:GetService("CorePackages")
;(game:GetService("CoreGui")):WaitForChild("RobloxGui")

local Players = game:GetService("Players")
local VRService = game:GetService("VRService")
local RobloxReplicatedStorage = game:GetService("RobloxReplicatedStorage")
local RbxAnalyticsService = game:GetService("RbxAnalyticsService")
local AvatarUtil = require(CorePackages.Workspace.Packages.CoreScriptsCommon).AvatarUtil
local ConnectionUtil = require(CorePackages.Workspace.Packages.CoreScriptsCommon).ConnectionUtil
local u51 = game:DefineFastInt("VRAvatarGesturesAnalyticsThrottleHundrethsPercent", 0)
local u57 = game:DefineFastFlag("VRAvatarGesturesUseNilForHandChainRootRebuild", false)
local u63 = game:DefineFastFlag("VRAvatarGesturesFixJointLimits", false)
local u64 = {"UpperArm", "LowerArm", "Hand"}
local u68 = {"Left", "Right"}
local u71 = {}
u71.__index = u71

local function isRagdollBallSocket(a1) -- Line: 34; types: a1: userdata
    return a1:IsA("BallSocketConstraint") and string.sub(a1.Name, -10) == "BallSocket"
end

local function forEachArmRagdollBallSocket(a1, a2, a3)
    -- Line: 39
    -- upvalues: u64 (val)
    -- types: a1: userdata, a2: string, a3: function
    local v1, v2
    local v3, v4, v5 = a2, a1, a3

    for i, v in ipairs(u64) do
        v2 = v4:FindFirstChild(v3 .. v)

        if v2 then
            for i2, i3 in ipairs(v2:GetChildren()) do
                v1 = i3:IsA("BallSocketConstraint") and string.sub(i3.Name, -10) == "BallSocket"

                if v1 then
                    v5(i3)
                end
            end
        end
    end
end

function u71.new() -- Line: 78; upvalues: u71 (val), ConnectionUtil (val), VRService (val)
    local u3 = setmetatable(
        {},
        u71
    )
    u3.connections = ConnectionUtil.new()
    u3.VRPlayers = {}

    u3.connections:connect(
        "AvatarGestures",
        VRService:GetPropertyChangedSignal("AvatarGestures"),
        function() -- Line: 86; upvalues: u3 (val)
            u3:onAvatarGesturesChanged()
        end
    )

    if VRService.AvatarGestures then
        u3:onAvatarGesturesChanged()
    end

    return u3
end

function cleanCharacter(self) -- Line: 93; upvalues: u63 (val), u68 (val), forEachArmRagdollBallSocket (val)
    if self.Character then
        local v1

        if u63 then
            for i, v in ipairs(u68) do
                forEachArmRagdollBallSocket(
                    self.Character,
                    v,
                    function(a1) -- Line: 67
                        local Attribute = a1:GetAttribute("VRAvatarGesturesPriorLimitsEnabled")

                        if Attribute ~= nil then
                            a1.LimitsEnabled = Attribute
                            a1.TwistLimitsEnabled = a1:GetAttribute("VRAvatarGesturesPriorTwistLimitsEnabled")

                            a1:SetAttribute("VRAvatarGesturesPriorLimitsEnabled", nil)
                            a1:SetAttribute("VRAvatarGesturesPriorTwistLimitsEnabled", nil)
                        end
                    end
                )
            end
        end

        local Humanoid = self.Character:FindFirstChild("Humanoid")

        if Humanoid then
            for k, i2 in pairs({"TrackedIKLeftHand", "TrackedIKRightHand", "TrackedIKHead"}) do
                v1 = Humanoid:FindFirstChild(i2)

                if v1 then
                    v1:Destroy()
                end
            end
        end

        for k2, j in pairs({"TrackedLeftHand", "TrackedRightHand", "TrackedHead"}) do
            v1 = self.Character:FindFirstChild(j)

            if v1 then
                v1:Destroy()
            end
        end
    end
end

function u71:onPlayerChanged(a2, a3) -- Line: 127; upvalues: AvatarUtil (val)
    self.VRPlayers[a2] = a3 or nil

    if not a3 then
        cleanCharacter(a2)
        return
    end

    if not self.avatarUtil then
        self.avatarUtil = AvatarUtil.new()
    end

    self.avatarUtil:connectPlayerCharacterChanges(
        a2,
        function(a1) -- Line: 136; upvalues: self (val)
            self:onCharacterChanged(a1)
        end
    )
end

function u71:onPlayerAdded(a2) -- Line: 144; upvalues: RbxAnalyticsService (val), u51 (val)
    if next(self.VRPlayers) ~= nil then
        RbxAnalyticsService:ReportInfluxSeries(
            "VRAvatarGestures",
            {
                calledFrom = "ServerPlayerAddedWithVRPlayer",
                placeId = game.PlaceId,
                playerUserID = a2.UserId,
            },
            u51
        )
    end
end

function u71:onAvatarGesturesChanged()
    -- Line: 155
    -- upvalues: VRService (val), RobloxReplicatedStorage (val), Players (val)
    if not VRService.AvatarGestures then
        for k in pairs(self.VRPlayers) do
            self:onPlayerChanged(k, false)
        end

        self.connections:disconnectAll()

        self.connections:connect(
            "AvatarGestures",
            VRService:GetPropertyChangedSignal("AvatarGestures"),
            function() -- Line: 180; upvalues: self (val)
                self:onAvatarGesturesChanged()
            end
        )

        return
    end

    local AvatarGesturesVRPlayer = RobloxReplicatedStorage:FindFirstChild("AvatarGesturesVRPlayer")

    if not AvatarGesturesVRPlayer then
        AvatarGesturesVRPlayer = Instance.new("RemoteEvent")
        AvatarGesturesVRPlayer.Name = "AvatarGesturesVRPlayer"
        AvatarGesturesVRPlayer.Parent = RobloxReplicatedStorage
    end

    self.connections:connect(
        "VRPlayerOnServerEvent",
        AvatarGesturesVRPlayer.OnServerEvent,
        function(a1, a2) -- Line: 166; upvalues: self (val)
            self:onPlayerChanged(a1, a2)
        end
    )

    self.connections:connect(
        "PlayerAdded",
        Players.PlayerAdded,
        function(a1) -- Line: 169; upvalues: self (val)
            self:onPlayerAdded(a1)
        end
    )

    self.connections:connect(
        "PlayerRemoving",
        Players.PlayerRemoving,
        function(a1) -- Line: 172; upvalues: self (val)
            self:onPlayerChanged(a1, false)
        end
    )
end

function u71.findOrCreateColliders(a1, a2, a3) -- Line: 186; upvalues: Players (val)
    local PlayerFromCharacter = Players:GetPlayerFromCharacter(a3)
    local v1 = "Tracked" .. a2
    local v2 = a3:FindFirstChild(v1)

    if not v2 then
        v2 = Instance.new("Part")
        v2.Name = v1
        v2.Transparency = 1
        v2.CanCollide = false
        v2.Parent = a3

        v2:SetNetworkOwner(PlayerFromCharacter)
    end

    local v3 = v2:FindFirstChild(v1 .. "Attachment")

    if not v3 then
        v3 = Instance.new("Attachment")
        v3.Name = v1 .. "Attachment"
        v3.Parent = v2
    end

    local v4 = v2:FindFirstChild(v1 .. "AlignPosition")

    if not v4 then
        v4 = Instance.new("AlignPosition")
        v4.Name = v1 .. "AlignPosition"
        v4.Mode = Enum.PositionAlignmentMode.OneAttachment
        v4.Attachment0 = v3
        v4.RigidityEnabled = true
        v4.Parent = v2
    end

    local v5 = v2:FindFirstChild(v1 .. "AlignOrientation")

    if not v5 then
        v5 = Instance.new("AlignOrientation")
        v5.Name = v1 .. "AlignOrientation"
        v5.Mode = Enum.OrientationAlignmentMode.OneAttachment
        v5.Attachment0 = v3
        v5.RigidityEnabled = true
        v5.Parent = v2
    end

    local v6 = a3:FindFirstChild(a2)

    if not v6 then
        v2.Size = Vector3.new(1, 1, 1)
        v2.CFrame = a3.WorldPivot
        v4.Position = a3.WorldPivot.Position
        v5.CFrame = a3.WorldPivot
    else
        v2.Size = v6.Size
        v2.CFrame = v6.CFrame
        v4.Position = v6.Position
        v5.CFrame = v6.CFrame
    end

    local Humanoid = a3:FindFirstChild("Humanoid")

    if Humanoid then
        local v7 = "TrackedIK" .. a2
        local v8 = Humanoid:FindFirstChild(v7)

        if not v8 then
            v8 = Instance.new("IKControl")
            v8.Name = v7
        end

        v8.SmoothTime = 0.1
        v8.Parent = Humanoid
        v8.Target = v2
    end
end

function u71:createHandCollider(a2, a3)
    -- Line: 260
    -- upvalues: u57 (val), u63 (val), forEachArmRagdollBallSocket (val)
    self:findOrCreateColliders(a2 .. "Hand", a3)

    local v1 = a3:FindFirstChild(a2 .. "Hand")
    local Humanoid = a3:FindFirstChild("Humanoid")

    if Humanoid then
        local u27 = Humanoid:FindFirstChild("TrackedIK" .. a2 .. "Hand")

        if u27 then
            u27.Type = Enum.IKControlType.Transform
            local u34 = a3:FindFirstChild(a2 .. "UpperArm")

            if u34 then
                if not u57 then
                    u27.ChainRoot = v1
                else
                    u27.ChainRoot = nil
                end

                coroutine.wrap(function() -- Line: 283; upvalues: u27 (val), u34 (val)
                    task.wait(0.1)

                    u27.ChainRoot = u34
                end)()
            end

            if v1 then
                u27.EndEffector = v1
            end

            u27.Priority = 1
        end
    end

    if u63 then
        forEachArmRagdollBallSocket(
            a3,
            a2,
            function(a1) -- Line: 55
                if a1:GetAttribute("VRAvatarGesturesPriorLimitsEnabled") == nil then
                    a1:SetAttribute("VRAvatarGesturesPriorLimitsEnabled", a1.LimitsEnabled)
                    a1:SetAttribute("VRAvatarGesturesPriorTwistLimitsEnabled", a1.TwistLimitsEnabled)
                end

                a1.LimitsEnabled = false
                a1.TwistLimitsEnabled = false
            end
        )
        return
    end

    if v1 then
        local RagdollBallSocket = v1:FindFirstChild("RagdollBallSocket")

        if RagdollBallSocket then
            RagdollBallSocket.LimitsEnabled = false
        end
    end
end

function u71:createHeadCollider(a2) -- Line: 306
    self:findOrCreateColliders("Head", a2)

    local Head = a2:FindFirstChild("Head")
    local Humanoid = a2:FindFirstChild("Humanoid")

    if Humanoid then
        local TrackedIKHead = Humanoid:FindFirstChild("TrackedIKHead")

        if TrackedIKHead then
            TrackedIKHead.Type = Enum.IKControlType.Rotation
            local UpperTorso = a2:FindFirstChild("UpperTorso")

            if UpperTorso then
                TrackedIKHead.ChainRoot = UpperTorso
            end

            if Head then
                TrackedIKHead.EndEffector = Head
            end
        end
    end
end

function u71:onCharacterChanged(a2) -- Line: 332; upvalues: Players (val), VRService (val)
    if self.VRPlayers[(Players:GetPlayerFromCharacter(a2))] and VRService.AvatarGestures then
        self:createHandCollider("Left", a2)
        self:createHandCollider("Right", a2)
        self:createHeadCollider(a2)
    end
end

function u71._suppressArmRagdollLimits(a1, a2)
    -- Line: 54
    -- upvalues: forEachArmRagdollBallSocket (val)
    -- types: a1: userdata, a2: string
    forEachArmRagdollBallSocket(
        a1,
        a2,
        function(a1) -- Line: 55
            if a1:GetAttribute("VRAvatarGesturesPriorLimitsEnabled") == nil then
                a1:SetAttribute("VRAvatarGesturesPriorLimitsEnabled", a1.LimitsEnabled)
                a1:SetAttribute("VRAvatarGesturesPriorTwistLimitsEnabled", a1.TwistLimitsEnabled)
            end

            a1.LimitsEnabled = false
            a1.TwistLimitsEnabled = false
        end
    )
end

function u71._restoreArmRagdollLimits(a1, a2)
    -- Line: 66
    -- upvalues: forEachArmRagdollBallSocket (val)
    -- types: a1: userdata, a2: string
    forEachArmRagdollBallSocket(
        a1,
        a2,
        function(a1) -- Line: 67
            local Attribute = a1:GetAttribute("VRAvatarGesturesPriorLimitsEnabled")

            if Attribute ~= nil then
                a1.LimitsEnabled = Attribute
                a1.TwistLimitsEnabled = a1:GetAttribute("VRAvatarGesturesPriorTwistLimitsEnabled")

                a1:SetAttribute("VRAvatarGesturesPriorLimitsEnabled", nil)
                a1:SetAttribute("VRAvatarGesturesPriorTwistLimitsEnabled", nil)
            end
        end
    )
end

return u71