-- Script path: game:GetService("ReplicatedStorage").PlayerModule.ControlModule.ClickToMoveController
-- Decompile time: 74.86 ms

local FindCharacterAncestor, Raycast
local success, err = pcall(function() -- Line: 2
    return UserSettings():IsUserFeatureEnabled("UserExcludeNonCollidableForPathfinding")
end)
local u4 = success and err
local u10 = game:GetService("UserInputService")
local u16 = game:GetService("PathfindingService")
local Players = game:GetService("Players")

game:GetService("Debris")

local StarterGui = game:GetService("StarterGui")
local Workspace = game:GetService("Workspace")
local CollectionService = game:GetService("CollectionService")
local GuiService = game:GetService("GuiService")
local u47 = true
local u48 = true
local u49 = false
local u50 = 1
local u51 = 8
local u52 = {
    [Enum.KeyCode.W] = true,
    [Enum.KeyCode.A] = true,
    [Enum.KeyCode.S] = true,
    [Enum.KeyCode.D] = true,
    [Enum.KeyCode.Up] = true,
    [Enum.KeyCode.Down] = true,
}
local LocalPlayer = Players.LocalPlayer
local ClickToMoveDisplay = require(script.Parent:WaitForChild("ClickToMoveDisplay"))
local u74 = {}

function FindCharacterAncestor(a1) -- Line: 39; upvalues: FindCharacterAncestor (val)
    if not a1 then
        return
    end

    local Humanoid = a1:FindFirstChildOfClass("Humanoid")

    if Humanoid then
        return a1, Humanoid
    end

    return FindCharacterAncestor(a1.Parent)
end

u74.FindCharacterAncestor = FindCharacterAncestor

function Raycast(a1, a2, a3)
    -- Line: 51
    -- upvalues: Workspace (val), FindCharacterAncestor (val), Raycast (val)
    -- types: a2: boolean, a3: table
    local v1 = a3 or {}
    local v2, v3, v4, v5 = Workspace:FindPartOnRayWithIgnoreList(a1, v1)

    if not v2 then
        return nil, nil
    end

    if a2 and v2.CanCollide == false then
        local v6

        if not v2 then
            v6 = nil
        else
            local Humanoid = v2:FindFirstChildOfClass("Humanoid")

            if not Humanoid then
                local v7, v8 = FindCharacterAncestor(v2.Parent)
                v6 = v8
            else
                v6 = Humanoid
            end
        end

        if v6 == nil then
            table.insert(v1, v2)
            return Raycast(a1, a2, v1)
        end
    end

    return v2, v3, v4, v5
end

u74.Raycast = Raycast
local u77 = {}

local function findPlayerHumanoid(a1) -- Line: 71; upvalues: u77 (val); types: a1: userdata
    local Character = a1 and a1.Character

    if not Character then
        return
    end

    local v1 = u77[a1]

    if v1 and v1.Parent == Character then
        return v1
    end

    u77[a1] = nil
    local Humanoid = Character:FindFirstChildOfClass("Humanoid")

    if Humanoid then
        u77[a1] = Humanoid
    end

    return Humanoid
end

local u79 = nil
local u80 = nil
local u81 = nil
local u82 = nil

local function GetCharacter() -- Line: 94; upvalues: LocalPlayer (val)
    return LocalPlayer and LocalPlayer.Character
end

local function UpdateIgnoreTag(a1)
    -- Line: 98
    -- upvalues: u80 (ref), u81 (ref), u82 (ref), u79 (ref), LocalPlayer (val), CollectionService (val)
    if a1 == u80 then
        return
    end

    if u81 then
        u81:Disconnect()

        u81 = nil
    end

    if u82 then
        u82:Disconnect()

        u82 = nil
    end

    u80 = a1
    u79 = {LocalPlayer and LocalPlayer.Character}

    if u80 ~= nil then
        for i, v in ipairs((CollectionService:GetTagged(u80))) do
            table.insert(u79, v)
        end

        u81 = (CollectionService:GetInstanceAddedSignal(u80)):Connect(function(a1) -- Line: 118; upvalues: u79 (upval)
            table.insert(u79, a1)
        end)
        u82 = (CollectionService:GetInstanceRemovedSignal(u80)):Connect(function(a1)
            -- Line: 122
            -- upvalues: u79 (upval)
            local v1 = #u79

            for i = 1, v1 do
                if u79[i] == a1 then
                    u79[i] = u79[#u79]
                    table.remove(u79)

                    return
                end
            end
        end)
    end
end

local function getIgnoreList() -- Line: 134; upvalues: u79 (ref), LocalPlayer (val)
    if u79 then
        return u79
    end

    u79 = {}
    local Character = LocalPlayer and LocalPlayer.Character

    table.insert(u79, Character)

    return u79
end

local function minV(a1, a2) -- Line: 143; types: a1: vector, a2: vector
    return (Vector3.new(math.min(a1.X, a2.X), math.min(a1.Y, a2.Y), (math.min(a1.Z, a2.Z))))
end

local function maxV(a1, a2) -- Line: 146
    return (Vector3.new(math.max(a1.X, a2.X), math.max(a1.Y, a2.Y), (math.max(a1.Z, a2.Z))))
end

local function getCollidableExtentsSize(a1) -- Line: 149; types: a1: userdata?
    if a1 ~= nil and a1.PrimaryPart ~= nil then
        local v1, v2, v3
        local v4 = a1.PrimaryPart.CFrame:inverse()
        local v5 = Vector3.new((1 / 0), (1 / 0), (1 / 0))
        local v6 = Vector3.new((-1 / 0), (-1 / 0), (-1 / 0))

        for k, v in pairs(a1:GetDescendants()) do
            if v:IsA("BasePart") and v.CanCollide then
                v3 = v4 * v.CFrame
                v1 = Vector3.new(v.Size.X / 2, v.Size.Y / 2, v.Size.Z / 2)

                for i, i2 in ipairs({
                    Vector3.new(v1.X, v1.Y, v1.Z),
                    Vector3.new(v1.X, v1.Y, -v1.Z),
                    Vector3.new(v1.X, -v1.Y, v1.Z),
                    Vector3.new(v1.X, -v1.Y, -v1.Z),
                    Vector3.new(-v1.X, v1.Y, v1.Z),
                    Vector3.new(-v1.X, v1.Y, -v1.Z),
                    Vector3.new(-v1.X, -v1.Y, v1.Z),
                    (Vector3.new(-v1.X, -v1.Y, -v1.Z)),
                }) do
                    v1 = v3 * i2
                    v2 = v5
                    v5 = Vector3.new(math.min(v2.X, v1.X), math.min(v2.Y, v1.Y), (math.min(v2.Z, v1.Z)))
                    v2 = v6
                    v6 = Vector3.new(math.max(v2.X, v1.X), math.max(v2.Y, v1.Y), (math.max(v2.Z, v1.Z)))
                end
            end
        end

        v4 = v6 - v5

        if not (v4.X < 0) and not (v4.Y < 0) and not (v4.Z < 0) then
            return v4
        end

        return nil
    end
end

local function Pather(a1, a2, a3)
    -- Line: 180
    -- upvalues: u49 (ref), LocalPlayer (val), u77 (val), u50 (ref), u4 (val), getCollidableExtentsSize (val), u16 (val)
    -- upvalues: u47 (ref), ClickToMoveDisplay (val), u51 (ref), Workspace (val), u79 (ref)
    -- types: a3: boolean?
    local v1, v2, v3, v4, v5
    local u3 = {}

    if a3 == nil then
        v1 = u49
        v2 = true
    else
        v1 = a3
        v2 = a3
    end

    u3.Cancelled = false
    u3.Started = false
    u3.Finished = Instance.new("BindableEvent")
    u3.PathFailed = Instance.new("BindableEvent")
    u3.PathComputing = false
    u3.PathComputed = false
    u3.OriginalTargetPoint = a1
    u3.TargetPoint = a1
    u3.TargetSurfaceNormal = a2
    u3.DiedConn = nil
    u3.SeatedConn = nil
    u3.BlockedConn = nil
    u3.TeleportedConn = nil
    u3.CurrentPoint = 0
    u3.HumanoidOffsetFromPath = Vector3.new(0, 0, 0)
    u3.CurrentWaypointPosition = nil
    u3.CurrentWaypointPlaneNormal = Vector3.new(0, 0, 0)
    u3.CurrentWaypointPlaneDistance = 0
    u3.CurrentWaypointNeedsJump = false
    u3.CurrentHumanoidPosition = Vector3.new(0, 0, 0)
    u3.CurrentHumanoidVelocity = 0
    u3.NextActionMoveDirection = Vector3.new(0, 0, 0)
    u3.NextActionJump = false
    u3.Timeout = 0
    local v6 = LocalPlayer
    local Character = v6 and v6.Character

    if not Character then
        v3 = nil
    else
        v5 = u77[v6]

        if not v5 or v5.Parent ~= Character then
            u77[v6] = nil
            local Humanoid = Character:FindFirstChildOfClass("Humanoid")

            if Humanoid then
                u77[v6] = Humanoid
            end

            v3 = Humanoid
        else
            v3 = v5
        end
    end

    u3.Humanoid = v3
    u3.OriginPoint = nil
    u3.AgentCanFollowPath = false
    u3.DirectPath = false
    u3.DirectPathRiseFirst = false
    local Humanoid_2 = u3.Humanoid and u3.Humanoid.RootPart

    if Humanoid_2 then
        local v7
        u3.OriginPoint = Humanoid_2.CFrame.p
        v6 = 2
        v4 = 5
        v5 = true
        local SeatPart = u3.Humanoid.SeatPart

        if not SeatPart or not SeatPart:IsA("VehicleSeat") then
            v7 = nil

            if u4 then
                local Character_2 = LocalPlayer and LocalPlayer.Character

                if Character_2 ~= nil then
                    v7 = getCollidableExtentsSize(Character_2)
                end
            end

            if v7 == nil then
                v7 = (LocalPlayer and LocalPlayer.Character):GetExtentsSize()
            end

            v6 = u50 * 0.5 * math.sqrt(v7.X * v7.X + v7.Z * v7.Z)
            v4 = u50 * v7.Y
            v5 = 0 < u3.Humanoid.JumpPower
            u3.AgentCanFollowPath = true
            u3.DirectPath = v1
            u3.DirectPathRiseFirst = u3.Humanoid.Sit
        else
            v7 = SeatPart:FindFirstAncestorOfClass("Model")

            if v7 then
                local PrimaryPart = v7.PrimaryPart
                v7.PrimaryPart = SeatPart

                if v2 then
                    local ExtentsSize = v7:GetExtentsSize()
                    v6 = u50 * 0.5
                        * math.sqrt(ExtentsSize.X * ExtentsSize.X + ExtentsSize.Z * ExtentsSize.Z)
                    v4 = u50 * ExtentsSize.Y
                    v5 = false
                    u3.AgentCanFollowPath = true
                    u3.DirectPath = v2
                end

                v7.PrimaryPart = PrimaryPart
            end
        end

        u3.pathResult = u16:CreatePath({AgentRadius = v6, AgentHeight = v4, AgentCanJump = v5})
    end

    function u3.Cleanup(a1) -- Line: 285; upvalues: u3 (val)
        if u3.stopTraverseFunc then
            u3.stopTraverseFunc()

            u3.stopTraverseFunc = nil
        end

        if u3.MoveToConn then
            u3.MoveToConn:Disconnect()

            u3.MoveToConn = nil
        end

        if u3.BlockedConn then
            u3.BlockedConn:Disconnect()

            u3.BlockedConn = nil
        end

        if u3.DiedConn then
            u3.DiedConn:Disconnect()

            u3.DiedConn = nil
        end

        if u3.SeatedConn then
            u3.SeatedConn:Disconnect()

            u3.SeatedConn = nil
        end

        if u3.TeleportedConn then
            u3.TeleportedConn:Disconnect()

            u3.TeleportedConn = nil
        end

        u3.Started = false
    end

    function u3.Cancel(a1) -- Line: 319; upvalues: u3 (val)
        u3.Cancelled = true
        u3:Cleanup()
    end

    function u3.IsActive(a1) -- Line: 324; upvalues: u3 (val)
        return u3.AgentCanFollowPath and u3.Started and not u3.Cancelled
    end

    function u3.OnPathInterrupted(a1) -- Line: 328; upvalues: u3 (val)
        u3.Cancelled = true
        u3:OnPointReached(false)
    end

    function u3.ComputePath(a1) -- Line: 334; upvalues: u3 (val)
        if not u3.OriginPoint then
            return
        end

        if not u3.PathComputed and not u3.PathComputing then
            u3.PathComputing = true

            if u3.AgentCanFollowPath then
                if not u3.DirectPath then
                    u3.pathResult:ComputeAsync(u3.OriginPoint, u3.TargetPoint)

                    u3.pointList = u3.pathResult:GetWaypoints()
                    u3.BlockedConn = u3.pathResult.Blocked:Connect(function(a1) -- Line: 348; upvalues: u3 (upval)
                        u3:OnPathBlocked(a1)
                    end)
                    u3.PathComputed = u3.pathResult.Status == Enum.PathStatus.Success
                else
                    u3.pointList = {
                        PathWaypoint.new(u3.OriginPoint, Enum.PathWaypointAction.Walk),
                        (PathWaypoint.new(u3.TargetPoint, u3.DirectPathRiseFirst and Enum.PathWaypointAction.Jump or Enum.PathWaypointAction.Walk)),
                    }
                    u3.PathComputed = true
                end
            end

            u3.PathComputing = false
        end
    end

    function u3.IsValidPath(a1) -- Line: 356; upvalues: u3 (val)
        u3:ComputePath()
        return u3.PathComputed and u3.AgentCanFollowPath
    end

    u3.Recomputing = false

    function u3.OnPathBlocked(a1, a2) -- Line: 362; upvalues: u3 (val), u47 (upval), ClickToMoveDisplay (upval)
        if u3.CurrentPoint <= a2 and not u3.Recomputing then
            u3.Recomputing = true

            if u3.stopTraverseFunc then
                u3.stopTraverseFunc()

                u3.stopTraverseFunc = nil
            end

            u3.OriginPoint = u3.Humanoid.RootPart.CFrame.p
            u3.pathResult:ComputeAsync(u3.OriginPoint, u3.TargetPoint)

            u3.pointList = u3.pathResult:GetWaypoints()

            if #u3.pointList > 0 then
                u3.HumanoidOffsetFromPath = u3.pointList[1].Position - u3.OriginPoint
            end

            u3.PathComputed = u3.pathResult.Status == Enum.PathStatus.Success

            if u47 then
                local v1, v2 = ClickToMoveDisplay.CreatePathDisplay(u3.pointList)
                u3.stopTraverseFunc = v1
                u3.setPointFunc = v2
            end

            if not u3.PathComputed then
                u3.PathFailed:Fire()
                u3:Cleanup()
            else
                u3.CurrentPoint = 1
                u3:OnPointReached(true)
            end

            u3.Recomputing = false
        end
    end

    function u3.OnRenderStepped(a1, a2) -- Line: 398; upvalues: u3 (val), u51 (upval); types: a1: table, a2: number
        if u3.Started and not u3.Cancelled then
            u3.Timeout = u3.Timeout + a2
            local Timeout = u3.Timeout

            if u51 < Timeout then
                u3:OnPointReached(false)
                return
            end

            u3.CurrentHumanoidPosition = u3.Humanoid.RootPart.Position
                + u3.HumanoidOffsetFromPath
            u3.CurrentHumanoidVelocity = u3.Humanoid.RootPart.Velocity

            while u3.Started do
                if not u3:IsCurrentWaypointReached() then
                    break
                end

                u3:OnPointReached(true)
            end

            if u3.Started then
                u3.NextActionMoveDirection = u3.CurrentWaypointPosition - u3.CurrentHumanoidPosition

                if not (1e-06 < u3.NextActionMoveDirection.Magnitude) then
                    u3.NextActionMoveDirection = Vector3.new(0, 0, 0)
                else
                    u3.NextActionMoveDirection = u3.NextActionMoveDirection.Unit
                end

                if u3.CurrentWaypointNeedsJump then
                    u3.NextActionJump = true
                    u3.CurrentWaypointNeedsJump = false

                    return
                end

                u3.NextActionJump = false
            end
        end
    end

    function u3.IsCurrentWaypointReached(a1) -- Line: 433; upvalues: u3 (val)
        local v1

        if if u3.CurrentWaypointPlaneNormal == Vector3.new(0, 0, 0) then
            true
        else
            (u3.CurrentWaypointPlaneNormal:Dot(u3.CurrentHumanoidPosition))
                - u3.CurrentWaypointPlaneDistance
                < math.max(1, 0.0625 * -(u3.CurrentWaypointPlaneNormal:Dot(u3.CurrentHumanoidVelocity))) then
            u3.CurrentWaypointPosition = nil
            u3.CurrentWaypointPlaneNormal = Vector3.new(0, 0, 0)
            u3.CurrentWaypointPlaneDistance = 0
        end

        return v1
    end

    function u3.OnPointReached(a1, a2) -- Line: 458; upvalues: u3 (val)
        if a2 and not u3.Cancelled then
            if u3.setPointFunc then
                u3.setPointFunc(u3.CurrentPoint)
            end

            local v1 = u3.CurrentPoint + 1

            if #u3.pointList < v1 then
                if u3.stopTraverseFunc then
                    u3.stopTraverseFunc()
                end

                u3.Finished:Fire()
                u3:Cleanup()

                return
            end

            local v2 = u3.pointList[u3.CurrentPoint]
            local v3 = u3.pointList[v1]
            local State = u3.Humanoid:GetState()
            local v4 = true

            if State ~= Enum.HumanoidStateType.FallingDown then
                v4 = true

                if State ~= Enum.HumanoidStateType.Freefall then
                    v4 = State == Enum.HumanoidStateType.Jumping
                end
            end

            if v4 then
                local v5 = v3.Action == Enum.PathWaypointAction.Jump

                if not v5 and 1 < u3.CurrentPoint then
                    local v6 = v2.Position - u3.pointList[u3.CurrentPoint - 1].Position
                    local v7 = v3.Position - v2.Position
                    v5 = ((Vector2.new(v6.x, v6.z)).Unit:Dot((Vector2.new(v7.x, v7.z)).Unit))
                        < 0.996
                end

                if v5 then
                    u3.Humanoid.FreeFalling:Wait()
                    wait(0.1)
                end
            end

            u3:MoveToNextWayPoint(v2, v3, v1)

            return
        end

        u3.PathFailed:Fire()
        u3:Cleanup()
    end

    function u3.MoveToNextWayPoint(a1, a2, a3, a4)
        -- Line: 514
        -- upvalues: u3 (val)
        -- types: a1: table, a2: userdata, a3: userdata, a4: number
        u3.CurrentWaypointPlaneNormal = a2.Position - a3.Position
        u3.CurrentWaypointPlaneNormal = Vector3.new(u3.CurrentWaypointPlaneNormal.X, 0, u3.CurrentWaypointPlaneNormal.Z)

        if not (1e-06 < u3.CurrentWaypointPlaneNormal.Magnitude) then
            u3.CurrentWaypointPlaneNormal = Vector3.new(0, 0, 0)
            u3.CurrentWaypointPlaneDistance = 0
        else
            u3.CurrentWaypointPlaneNormal = u3.CurrentWaypointPlaneNormal.Unit
            u3.CurrentWaypointPlaneDistance = u3.CurrentWaypointPlaneNormal:Dot(a3.Position)
        end

        u3.CurrentWaypointNeedsJump = a3.Action == Enum.PathWaypointAction.Jump
        u3.CurrentWaypointPosition = a3.Position
        u3.CurrentPoint = a4
        u3.Timeout = 0
    end

    function u3.Start(a1, a2) -- Line: 536; upvalues: u3 (val), ClickToMoveDisplay (upval), u47 (upval)
        if not u3.AgentCanFollowPath then
            u3.PathFailed:Fire()
            return
        end

        if u3.Started then
            return
        end

        u3.Started = true
        ClickToMoveDisplay.CancelFailureAnimation()

        if u47 then
            if a2 == nil or a2 then
                local v1 = u3
                local v2 = u3
                local v3, v4 = ClickToMoveDisplay.CreatePathDisplay(u3.pointList, u3.OriginalTargetPoint)
                v1.stopTraverseFunc = v3
                v2.setPointFunc = v4
            end
        end

        if not (#u3.pointList > 0) then
            u3.PathFailed:Fire()

            if u3.stopTraverseFunc then
                u3.stopTraverseFunc()
            end

            return
        end

        u3.HumanoidOffsetFromPath = Vector3.new(0, u3.pointList[1].Position.Y - u3.OriginPoint.Y, 0)
        u3.CurrentHumanoidPosition = u3.Humanoid.RootPart.Position + u3.HumanoidOffsetFromPath
        u3.CurrentHumanoidVelocity = u3.Humanoid.RootPart.Velocity
        u3.SeatedConn = u3.Humanoid.Seated:Connect(function(a1, a2) -- Line: 560; upvalues: u3 (upval)
            u3:OnPathInterrupted()
        end)
        u3.DiedConn = u3.Humanoid.Died:Connect(function() -- Line: 561; upvalues: u3 (upval)
            u3:OnPathInterrupted()
        end)
        u3.TeleportedConn = (u3.Humanoid.RootPart:GetPropertyChangedSignal("CFrame")):Connect(function()
            -- Line: 562
            -- upvalues: u3 (upval)
            u3:OnPathInterrupted()
        end)
        u3.CurrentPoint = 1

        u3:OnPointReached(true)
    end

    v3 = u3.TargetPoint + u3.TargetSurfaceNormal * 1.5
    v5 = (Ray.new(v3, (Vector3.new(0, -50, 0))))

    if not u79 then
        u79 = {}
        local Character_4 = LocalPlayer and LocalPlayer.Character

        table.insert(u79, Character_4)
    end

    v6, v4 = Workspace:FindPartOnRayWithIgnoreList(v5, u79)

    if v6 then
        u3.TargetPoint = v4
    end

    u3:ComputePath()

    return u3
end

local function CheckAlive() -- Line: 585; upvalues: LocalPlayer (val), u77 (val)
    local v1
    local v2 = LocalPlayer
    local Character = v2 and v2.Character

    if not Character then
        v1 = nil
    else
        local v3 = u77[v2]

        if not v3 or v3.Parent ~= Character then
            u77[v2] = nil
            local Humanoid = Character:FindFirstChildOfClass("Humanoid")

            if Humanoid then
                u77[v2] = Humanoid
            end

            v1 = Humanoid
        else
            v1 = v3
        end
    end

    v2 = false

    if v1 ~= nil then
        v2 = 0 < v1.Health
    end

    return v2
end

local function GetEquippedTool(a1) -- Line: 590; types: a1: userdata?
    if a1 ~= nil then
        for k, v in pairs(a1:GetChildren()) do
            if v:IsA("Tool") then
                return v
            end
        end
    end
end

local u92 = nil
local u93 = nil
local u94 = nil

local function CleanupPath() -- Line: 605; upvalues: u92 (ref), u93 (ref), u94 (ref)
    if u92 then
        u92:Cancel()

        u92 = nil
    end

    if u93 then
        u93:Disconnect()

        u93 = nil
    end

    if u94 then
        u94:Disconnect()

        u94 = nil
    end
end

local function HandleMoveTo(a1, a2, a3, a4, a5)
    -- Line: 623
    -- upvalues: u92 (ref), u93 (ref), u94 (ref), GetEquippedTool (val), u48 (ref), ClickToMoveDisplay (val)
    if u92 then
        if u92 then
            u92:Cancel()

            u92 = nil
        end

        if u93 then
            u93:Disconnect()

            u93 = nil
        end

        if u94 then
            u94:Disconnect()

            u94 = nil
        end
    end

    u92 = a1
    a1:Start(a5)

    u93 = a1.Finished.Event:Connect(function()
        -- Line: 630
        -- upvalues: u92 (upval), u93 (upval), u94 (upval), a3 (val), GetEquippedTool (upval), a4 (val)
        if u92 then
            u92:Cancel()

            u92 = nil
        end

        if u93 then
            u93:Disconnect()

            u93 = nil
        end

        if u94 then
            u94:Disconnect()

            u94 = nil
        end

        if a3 then
            local v1 = GetEquippedTool(a4)

            if v1 then
                v1:Activate()
            end
        end
    end)
    u94 = a1.PathFailed.Event:Connect(function()
        -- Line: 639
        -- upvalues: u92 (upval), u93 (upval), u94 (upval), a5 (val), u48 (upval), ClickToMoveDisplay (upval), a2 (val)
        if u92 then
            u92:Cancel()

            u92 = nil
        end

        if u93 then
            u93:Disconnect()

            u93 = nil
        end

        if u94 then
            u94:Disconnect()

            u94 = nil
        end

        if a5 == nil or a5 then
            if u48 and not (u92 and u92:IsActive()) then
                ClickToMoveDisplay.PlayFailureAnimation()
            end

            ClickToMoveDisplay.DisplayFailureWaypoint(a2)
        end
    end)
end

local function ShowPathFailedFeedback(a1) -- Line: 651; upvalues: u92 (ref), u48 (ref), ClickToMoveDisplay (val)
    if u92 and u92:IsActive() then
        u92:Cancel()
    end

    if u48 then
        ClickToMoveDisplay.PlayFailureAnimation()
    end

    ClickToMoveDisplay.DisplayFailureWaypoint(a1)
end

function OnTap(a1, a2, a3)
    -- Line: 661
    -- upvalues: Workspace (val), LocalPlayer (val), u77 (val), u74 (val), u79 (ref), StarterGui (val), Players (val)
    -- upvalues: u92 (ref), u93 (ref), u94 (ref), Pather (val), HandleMoveTo (val), u48 (ref), ClickToMoveDisplay (val)
    -- upvalues: GetEquippedTool (val)
    -- types: a1: table, a2: vector?, a3: boolean?
    local v1, v2
    local CurrentCamera = Workspace.CurrentCamera
    local Character = LocalPlayer.Character
    local v3 = LocalPlayer
    local Character_2 = v3 and v3.Character

    if not Character_2 then
        v1 = nil
    else
        v2 = u77[v3]

        if not v2 or v2.Parent ~= Character_2 then
            u77[v3] = nil
            local Humanoid = Character_2:FindFirstChildOfClass("Humanoid")

            if Humanoid then
                u77[v3] = Humanoid
            end

            v1 = Humanoid
        else
            v1 = v2
        end
    end

    local v4 = false

    if v1 ~= nil then
        v4 = 0 < v1.Health
    end

    if not v4 then
        return
    end

    if #a1 ~= 1 and not a2 then
        if #a1 >= 2 and CurrentCamera then
            v4 = GetEquippedTool(Character)

            if v4 then
                v4:Activate()
            end
        end

        return
    end

    if CurrentCamera then
        local v5
        v4 = CurrentCamera:ScreenPointToRay(a1[1].x, a1[1].y)
        v1 = Ray.new(v4.Origin, v4.Direction * 1000)
        v3 = LocalPlayer
        local Character_3 = v3 and v3.Character

        if Character_3 then
            v2 = u77[v3]

            if not v2 or v2.Parent ~= Character_3 then
                u77[v3] = nil
                local Humanoid_2 = Character_3:FindFirstChildOfClass("Humanoid")

                if Humanoid_2 then
                    u77[v3] = Humanoid_2
                end
            end
        end

        local Raycast = u74.Raycast

        if not u79 then
            u79 = {}
            local Character_4 = LocalPlayer and LocalPlayer.Character

            table.insert(u79, Character_4)
        end

        v3, v5, v2 = Raycast(v1, true, u79)
        local v6, v7 = u74.FindCharacterAncestor(v3)

        if a3
            and v7
            and StarterGui:GetCore("AvatarContextMenuEnabled")
            and Players:GetPlayerFromCharacter(v7.Parent) then
            if u92 then
                u92:Cancel()

                u92 = nil
            end

            if u93 then
                u93:Disconnect()

                u93 = nil
            end

            if u94 then
                u94:Disconnect()

                u94 = nil
            end

            return
        end

        if a2 then
            v5 = a2
            v6 = nil
        end

        if v5 and Character then
            if u92 then
                u92:Cancel()

                u92 = nil
            end

            if u93 then
                u93:Disconnect()

                u93 = nil
            end

            if u94 then
                u94:Disconnect()

                u94 = nil
            end

            v7 = Pather(v5, v2)

            if v7:IsValidPath() then
                HandleMoveTo(v7, v5, v6, Character)
                return
            end

            v7:Cleanup()

            if u92 and u92:IsActive() then
                u92:Cancel()
            end

            if u48 then
                ClickToMoveDisplay.PlayFailureAnimation()
            end

            ClickToMoveDisplay.DisplayFailureWaypoint(v5)
        end
    end
end

local function DisconnectEvent(a1) -- Line: 713
    if a1 then
        a1:Disconnect()
    end
end

local Keyboard = require(script.Parent:WaitForChild("Keyboard"))
local u111 = setmetatable(
    {},
    Keyboard
)
u111.__index = u111

function u111.new(a1) -- Line: 723; upvalues: Keyboard (val), u111 (val)
    local v1 = Keyboard.new(a1)
    local v2 = setmetatable(v1, u111)
    v2.fingerTouches = {}
    v2.numUnsunkTouches = 0
    v2.mouse1Down = tick()
    v2.mouse1DownPos = Vector2.new()
    v2.mouse2DownTime = tick()
    v2.mouse2DownPos = Vector2.new()
    v2.mouse2UpTime = tick()
    v2.keyboardMoveVector = Vector3.new(0, 0, 0)
    v2.tapConn = nil
    v2.inputBeganConn = nil
    v2.inputChangedConn = nil
    v2.inputEndedConn = nil
    v2.humanoidDiedConn = nil
    v2.characterChildAddedConn = nil
    v2.onCharacterAddedConn = nil
    v2.characterChildRemovedConn = nil
    v2.renderSteppedConn = nil
    v2.menuOpenedConnection = nil
    v2.running = false
    v2.wasdEnabled = false

    return v2
end

function u111:DisconnectEvents() -- Line: 755
    local tapConn = self.tapConn

    if tapConn then
        tapConn:Disconnect()
    end

    local inputBeganConn = self.inputBeganConn

    if inputBeganConn then
        inputBeganConn:Disconnect()
    end

    local inputChangedConn = self.inputChangedConn

    if inputChangedConn then
        inputChangedConn:Disconnect()
    end

    local inputEndedConn = self.inputEndedConn

    if inputEndedConn then
        inputEndedConn:Disconnect()
    end

    local humanoidDiedConn = self.humanoidDiedConn

    if humanoidDiedConn then
        humanoidDiedConn:Disconnect()
    end

    local characterChildAddedConn = self.characterChildAddedConn

    if characterChildAddedConn then
        characterChildAddedConn:Disconnect()
    end

    local onCharacterAddedConn = self.onCharacterAddedConn

    if onCharacterAddedConn then
        onCharacterAddedConn:Disconnect()
    end

    local renderSteppedConn = self.renderSteppedConn

    if renderSteppedConn then
        renderSteppedConn:Disconnect()
    end

    local characterChildRemovedConn = self.characterChildRemovedConn

    if characterChildRemovedConn then
        characterChildRemovedConn:Disconnect()
    end

    local menuOpenedConnection = self.menuOpenedConnection

    if menuOpenedConnection then
        menuOpenedConnection:Disconnect()
    end
end

function u111:OnTouchBegan(a2, a3) -- Line: 768
    if self.fingerTouches[a2] == nil and not a3 then
        self.numUnsunkTouches = self.numUnsunkTouches + 1
    end

    self.fingerTouches[a2] = a3
end

function u111:OnTouchChanged(a2, a3) -- Line: 775
    if self.fingerTouches[a2] == nil then
        self.fingerTouches[a2] = a3

        if not a3 then
            self.numUnsunkTouches = self.numUnsunkTouches + 1
        end
    end
end

function u111:OnTouchEnded(a2, a3) -- Line: 784
    if self.fingerTouches[a2] ~= nil and self.fingerTouches[a2] == false then
        self.numUnsunkTouches = self.numUnsunkTouches - 1
    end

    self.fingerTouches[a2] = nil
end

function u111:OnCharacterAdded(a2)
    -- Line: 791
    -- upvalues: u10 (val), u52 (val), u92 (ref), u93 (ref), u94 (ref), ClickToMoveDisplay (val), GuiService (val)
    self:DisconnectEvents()

    self.inputBeganConn = u10.InputBegan:Connect(function(a1, a2)
        -- Line: 794
        -- upvalues: self (val), u52 (upval), u92 (upval), u93 (upval), u94 (upval), ClickToMoveDisplay (upval)
        if a1.UserInputType == Enum.UserInputType.Touch then
            self:OnTouchBegan(a1, a2)
        end

        if self.wasdEnabled
            and a2 == false
            and a1.UserInputType == Enum.UserInputType.Keyboard
            and u52[a1.KeyCode] then
            if u92 then
                u92:Cancel()

                u92 = nil
            end

            if u93 then
                u93:Disconnect()

                u93 = nil
            end

            if u94 then
                u94:Disconnect()

                u94 = nil
            end

            ClickToMoveDisplay.CancelFailureAnimation()
        end

        if a1.UserInputType == Enum.UserInputType.MouseButton1 then
            self.mouse1DownTime = tick()
            self.mouse1DownPos = a1.Position
        end

        if a1.UserInputType == Enum.UserInputType.MouseButton2 then
            self.mouse2DownTime = tick()
            self.mouse2DownPos = a1.Position
        end
    end)
    self.inputChangedConn = u10.InputChanged:Connect(function(a1, a2) -- Line: 814; upvalues: self (val)
        if a1.UserInputType == Enum.UserInputType.Touch then
            self:OnTouchChanged(a1, a2)
        end
    end)
    self.inputEndedConn = u10.InputEnded:Connect(function(a1, a2) -- Line: 820; upvalues: self (val), u92 (upval)
        if a1.UserInputType == Enum.UserInputType.Touch then
            self:OnTouchEnded(a1, a2)
        end

        if a1.UserInputType == Enum.UserInputType.MouseButton2 then
            self.mouse2UpTime = tick()
            local Position = a1.Position
            local v1 = u92 or self.keyboardMoveVector.Magnitude <= 0
            local v2 = self.mouse2UpTime - self.mouse2DownTime

            if v2 < 0.25 and (Position - self.mouse2DownPos).magnitude < 5 and v1 then
                v2 = {Position}
                OnTap(v2)
            end
        end
    end)
    self.tapConn = u10.TouchTap:Connect(function(a1, a2) -- Line: 837
        if not a2 then
            OnTap(a1, nil, true)
        end
    end)
    self.menuOpenedConnection = GuiService.MenuOpened:Connect(function()
        -- Line: 843
        -- upvalues: u92 (upval), u93 (upval), u94 (upval)
        if u92 then
            u92:Cancel()

            u92 = nil
        end

        if u93 then
            u93:Disconnect()

            u93 = nil
        end

        if u94 then
            u94:Disconnect()

            u94 = nil
        end
    end)

    local function OnCharacterChildAdded(a1) -- Line: 847; upvalues: u10 (upval), self (val)
        if u10.TouchEnabled and a1:IsA("Tool") then
            a1.ManualActivationOnly = true
        end

        if a1:IsA("Humanoid") then
            local humanoidDiedConn = self.humanoidDiedConn

            if humanoidDiedConn then
                humanoidDiedConn:Disconnect()
            end

            self.humanoidDiedConn = a1.Died:Connect(function() -- Line: 855
            end)
        end
    end

    self.characterChildAddedConn = a2.ChildAdded:Connect(function(a1)
        -- Line: 863
        -- upvalues: OnCharacterChildAdded (val)
        OnCharacterChildAdded(a1)
    end)
    self.characterChildRemovedConn = a2.ChildRemoved:Connect(function(a1) -- Line: 866; upvalues: u10 (upval)
        if u10.TouchEnabled and a1:IsA("Tool") then
            a1.ManualActivationOnly = false
        end
    end)

    for k, v in pairs(a2:GetChildren()) do
        OnCharacterChildAdded(v)
    end
end

function u111:Start() -- Line: 878
    self:Enable(true)
end

function u111.Stop(a1) -- Line: 882
    a1:Enable(false)
end

function u111.CleanupPath(a1) -- Line: 886; upvalues: u92 (ref), u93 (ref), u94 (ref)
    if u92 then
        u92:Cancel()

        u92 = nil
    end

    if u93 then
        u93:Disconnect()

        u93 = nil
    end

    if u94 then
        u94:Disconnect()

        u94 = nil
    end
end

function u111:Enable(a2, a3, a4)
    -- Line: 890
    -- upvalues: LocalPlayer (val), u92 (ref), u93 (ref), u94 (ref), u10 (val)
    -- types: self: table, a2: boolean, a3: boolean
    if not a2 then
        if self.running then
            self:DisconnectEvents()

            if u92 then
                u92:Cancel()

                u92 = nil
            end

            if u93 then
                u93:Disconnect()

                u93 = nil
            end

            if u94 then
                u94:Disconnect()

                u94 = nil
            end

            if u10.TouchEnabled then
                local Character_2 = LocalPlayer.Character

                if Character_2 then
                    for k, v in pairs(Character_2:GetChildren()) do
                        if v:IsA("Tool") then
                            v.ManualActivationOnly = false
                        end
                    end
                end
            end

            self.running = false
        end

        if self.touchJumpController and not self.jumpEnabled then
            self.touchJumpController:Enable(true)
        end

        self.touchJumpController = nil
    else
        if not self.running then
            if LocalPlayer.Character then
                self:OnCharacterAdded(LocalPlayer.Character)
            end

            self.onCharacterAddedConn = LocalPlayer.CharacterAdded:Connect(function(a1)
                -- Line: 896
                -- upvalues: self (val)
                self:OnCharacterAdded(a1)
            end)
            self.running = true
        end

        self.touchJumpController = a4

        if self.touchJumpController then
            self.touchJumpController:Enable(self.jumpEnabled)
        end
    end

    if u10.KeyboardEnabled and a2 ~= self.enabled then
        self.forwardValue = 0
        self.backwardValue = 0
        self.leftValue = 0
        self.rightValue = 0
        self.moveVector = Vector3.new(0, 0, 0)

        if not a2 then
            self:UnbindContextActions()
            self:DisconnectFocusEventListeners()
        else
            self:BindContextActions()
            self:ConnectFocusEventListeners()
        end
    end

    self.wasdEnabled = a2 and a3 or false
    self.enabled = a2
end

function u111:OnRenderStepped(a2) -- Line: 950; upvalues: u92 (ref)
    self.isJumping = false

    if not u92 then
        self.moveVector = self.keyboardMoveVector
        self.moveVectorIsCameraRelative = true
    else
        u92:OnRenderStepped(a2)

        if not u92 then
            self.moveVector = self.keyboardMoveVector
            self.moveVectorIsCameraRelative = true
        else
            self.moveVector = u92.NextActionMoveDirection
            self.moveVectorIsCameraRelative = false

            if u92.NextActionJump then
                self.isJumping = true
            end
        end
    end

    if self.jumpRequested then
        self.isJumping = true
    end
end

function u111.UpdateMovement(a1, a2) -- Line: 980
    if a2 == Enum.UserInputState.Cancel then
        a1.keyboardMoveVector = Vector3.new(0, 0, 0)
        return
    end

    if a1.wasdEnabled then
        a1.keyboardMoveVector = Vector3.new(a1.leftValue + a1.rightValue, 0, a1.forwardValue + a1.backwardValue)
    end
end

function u111.UpdateJump(a1) -- Line: 988
end

function u111.SetShowPath(a1, a2) -- Line: 992; upvalues: u47 (ref)
    u47 = a2
end

function u111.GetShowPath(a1) -- Line: 996; upvalues: u47 (ref)
    return u47
end

function u111.SetWaypointTexture(a1, a2) -- Line: 1000; upvalues: ClickToMoveDisplay (val)
    ClickToMoveDisplay.SetWaypointTexture(a2)
end

function u111.GetWaypointTexture(a1) -- Line: 1004; upvalues: ClickToMoveDisplay (val)
    return ClickToMoveDisplay.GetWaypointTexture()
end

function u111.SetWaypointRadius(a1, a2) -- Line: 1008; upvalues: ClickToMoveDisplay (val)
    ClickToMoveDisplay.SetWaypointRadius(a2)
end

function u111.GetWaypointRadius(a1) -- Line: 1012; upvalues: ClickToMoveDisplay (val)
    return ClickToMoveDisplay.GetWaypointRadius()
end

function u111.SetEndWaypointTexture(a1, a2) -- Line: 1016; upvalues: ClickToMoveDisplay (val)
    ClickToMoveDisplay.SetEndWaypointTexture(a2)
end

function u111.GetEndWaypointTexture(a1) -- Line: 1020; upvalues: ClickToMoveDisplay (val)
    return ClickToMoveDisplay.GetEndWaypointTexture()
end

function u111.SetWaypointsAlwaysOnTop(a1, a2) -- Line: 1024; upvalues: ClickToMoveDisplay (val)
    ClickToMoveDisplay.SetWaypointsAlwaysOnTop(a2)
end

function u111.GetWaypointsAlwaysOnTop(a1) -- Line: 1028; upvalues: ClickToMoveDisplay (val)
    return ClickToMoveDisplay.GetWaypointsAlwaysOnTop()
end

function u111.SetFailureAnimationEnabled(a1, a2) -- Line: 1032; upvalues: u48 (ref)
    u48 = a2
end

function u111.GetFailureAnimationEnabled(a1) -- Line: 1036; upvalues: u48 (ref)
    return u48
end

function u111.SetIgnoredPartsTag(a1, a2) -- Line: 1040; upvalues: UpdateIgnoreTag (val)
    UpdateIgnoreTag(a2)
end

function u111.GetIgnoredPartsTag(a1) -- Line: 1044; upvalues: u80 (ref)
    return u80
end

function u111.SetUseDirectPath(a1, a2) -- Line: 1048; upvalues: u49 (ref)
    u49 = a2
end

function u111.GetUseDirectPath(a1) -- Line: 1052; upvalues: u49 (ref)
    return u49
end

function u111.SetAgentSizeIncreaseFactor(a1, a2) -- Line: 1056; upvalues: u50 (ref); types: a1: table, a2: number
    u50 = a2 / 100 + 1
end

function u111.GetAgentSizeIncreaseFactor(a1) -- Line: 1060; upvalues: u50 (ref)
    return (u50 - 1) * 100
end

function u111.SetUnreachableWaypointTimeout(a1, a2) -- Line: 1064; upvalues: u51 (ref)
    u51 = a2
end

function u111.GetUnreachableWaypointTimeout(a1) -- Line: 1068; upvalues: u51 (ref)
    return u51
end

function u111.SetUserJumpEnabled(a1, a2) -- Line: 1072
    a1.jumpEnabled = a2

    if a1.touchJumpController then
        a1.touchJumpController:Enable(a2)
    end
end

function u111.GetUserJumpEnabled(a1) -- Line: 1079
    return a1.jumpEnabled
end

function u111.MoveTo(a1, a2, a3, a4) -- Line: 1083; upvalues: LocalPlayer (val), Pather (val), HandleMoveTo (val)
    local Character = LocalPlayer.Character

    if Character == nil then
        return false
    end

    local v1 = Pather(a2, Vector3.new(0, 1, 0), a4)

    if v1 and v1:IsValidPath() then
        HandleMoveTo(v1, a2, nil, Character, a3)
        return true
    end

    return false
end

return u111