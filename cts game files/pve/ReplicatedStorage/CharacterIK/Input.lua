-- Script path: game:GetService("ReplicatedStorage").CharacterIK.Input
-- Decompile time: 185.28 ms

local Attribute, Value, v1
local UserInputService = game:GetService("UserInputService")
local RunService = game:GetService("RunService")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local Package = script:FindFirstChild("Package")

if not Package then
    Value = ReplicatedStorage:WaitForChild("CharacterIK")
else
    Value = Package.Value

    if not Value then
        Value = ReplicatedStorage:WaitForChild("CharacterIK")
    end
end

local u33 = require(Value:WaitForChild("Locomotion"))
local u40 = require(Value:WaitForChild("Net"))
local ZeroG = Value:FindFirstChild("ZeroG")
local u48 = ZeroG

if u48 then
    u48 = require(ZeroG)
end

local u49 = nil
task.spawn(function() -- Line: 30; upvalues: u49 (ref)
    local PlayerScripts = game:GetService("Players").LocalPlayer:WaitForChild("PlayerScripts", 10)
    local PlayerModule = PlayerScripts

    if PlayerModule then
        PlayerModule = PlayerScripts:WaitForChild("PlayerModule", 10)
    end

    if PlayerModule then
        pcall(function() -- Line: 35; upvalues: u49 (upval), PlayerModule (val)
            u49 = require(PlayerModule):GetControls()
        end)
    end
end)

local u53 = false
local u54 = false
local u55 = Vector3.new(0, 0, 0)

UserInputService.InputChanged:Connect(function(a1) -- Line: 45; upvalues: u55 (ref)
    if a1.KeyCode == Enum.KeyCode.Thumbstick1 then
        u55 = Vector3.new(a1.Position.X, 0, -a1.Position.Y)
    end
end)

local function moveInput() -- Line: 50; upvalues: u49 (ref), UserInputService (val), u55 (ref)
    local v1

    if u49 then
        v1 = u49
        local success, err = pcall(u49.GetMoveVector, v1)

        if success and typeof(err) == "Vector3" and 0.01 < err.Magnitude then
            return err
        end
    end

    if UserInputService:GetFocusedTextBox() then
        return (Vector3.new(0, 0, 0))
    end

    local KeyCode = Enum.KeyCode
    local v2 = 0
    v1 = 0

    if UserInputService:IsKeyDown(KeyCode.W) or UserInputService:IsKeyDown(KeyCode.Up) then
        v1 = v1 - 1
    end

    if UserInputService:IsKeyDown(KeyCode.S) or UserInputService:IsKeyDown(KeyCode.Down) then
        v1 = v1 + 1
    end

    if UserInputService:IsKeyDown(KeyCode.A) or UserInputService:IsKeyDown(KeyCode.Left) then
        v2 = v2 - 1
    end

    if UserInputService:IsKeyDown(KeyCode.D) or UserInputService:IsKeyDown(KeyCode.Right) then
        v2 = v2 + 1
    end

    local v3 = Vector3.new(v2, 0, v1)

    if 0.15 < u55.Magnitude then
        v3 = v3 + u55
    end

    return 1 < v3.Magnitude and v3.Unit or v3
end

local Parent = script.Parent
local Humanoid = Parent:WaitForChild("Humanoid")
local HumanoidRootPart = Parent:WaitForChild("HumanoidRootPart")

local function attached() -- Line: 79; upvalues: HumanoidRootPart (val), Humanoid (val), Parent (val)
    local AssemblyRootPart = HumanoidRootPart.AssemblyRootPart
    local v1 = false

    if Humanoid.SeatPart == nil then
        v1 = false

        if AssemblyRootPart ~= nil then
            v1 = not AssemblyRootPart:IsDescendantOf(Parent)
        end
    end

    return v1
end

local Climb = Value:FindFirstChild("Climb")

if Climb then
    Climb = require(Value.Climb)
end

local function climbing() -- Line: 89; upvalues: Humanoid (val)
    return (Humanoid:GetState()) == Enum.HumanoidStateType.Climbing
end

local Mantle = Value:FindFirstChild("Mantle")
local u94 = Mantle

if u94 then
    u94 = require(Mantle)
end

local u102 = require(Value:WaitForChild("Rig"))
local Space = require(Value:WaitForChild("Space"))
local u461 = 1
local u404 = (-1 / 0)

local function scale() -- Line: 100; upvalues: u404 (ref), u102 (val), Parent (val), u461 (ref)
    local v1 = os.clock()

    if 2 < v1 - u404 then
        u404 = v1
        local success, err = pcall(u102.scale, Parent)
        u461 = success and not (type(err) ~= "number") and err or 1
    end

    return u461
end

local v2 = os.clock()

if 2 < v2 - u404 then
    u404 = v2
    local success, err = pcall(u102.scale, Parent)
    u461 = success and not (type(err) ~= "number") and err or 1
end

local CollectionService = game:GetService("CollectionService")

local function holding() -- Line: 128; upvalues: Parent (val)
    local IKHold = Parent:FindFirstChild("IKHold")
    return IKHold and IKHold.Value
end

local nearestHatch = nil
local useHatch = nil

local function toggleGrab()
    -- Line: 133
    -- upvalues: u40 (val), Parent (val), nearestHatch (ref), u404 (ref), u102 (val), u461 (ref), HumanoidRootPart (val)
    -- upvalues: CollectionService (val), Value (val), useHatch (ref)
    local IKGrab = u40.get("IKGrab")

    if not IKGrab then
        return
    end

    local IKHold = Parent:FindFirstChild("IKHold")

    if IKHold and IKHold.Value then
        Parent:SetAttribute("IKPutDown", true)
        return
    end

    if not Parent:GetAttribute("IKBusy") and not Parent:FindFirstChild("IKUse") then
        local Position_2
        local v1 = nearestHatch()
        local v2 = os.clock()

        if 2 < v2 - u404 then
            u404 = v2
            local success, err = pcall(u102.scale, Parent)
            u461 = success and not (type(err) ~= "number") and err or 1
        end

        local u47 = u461
        local u48 = nil
        local u49 = u47 * 4
        local LookVector = HumanoidRootPart.CFrame.LookVector

        local function consider(a1, a2)
            -- Line: 151
            -- upvalues: HumanoidRootPart (upval), u49 (ref), u47 (val), LookVector (val), u48 (ref)
            local v1 = a2 - HumanoidRootPart.Position
            local v2 = Vector3.new(v1.X, 0, v1.Z)

            if v2.Magnitude < u49 then
                if v2.Magnitude < u47 * 0.5
                    or (math.acos((math.clamp(v2.Unit:Dot((Vector3.new(LookVector.X, 0, LookVector.Z)).Unit), -1, 1))))
                        < 1.3089969389957472 then
                    local Magnitude = v2.Magnitude
                    u48 = a1
                    u49 = Magnitude
                end
            end
        end

        for i, j in CollectionService:GetTagged("grab") do
            if j:IsA("BasePart") and not j.Anchored then
                consider(j, j.Position)
            end
        end

        for k, n in CollectionService:GetTagged("hold") do
            if n:IsA("Model") then
                consider(n, n:GetPivot().Position)
            elseif n:IsA("BasePart") then
                consider(n, n.Position)
            end
        end

        if not v1 then
            if u48 then
                Position_2 = u48:IsA("Model") and u48:GetPivot().Position or u48.Position
                IKGrab:FireServer("pick", u48, if not (HumanoidRootPart.CFrame:PointToObjectSpace(Position_2).X < 0) then "R" else "L")
            end

            return
        end

        local v3 = require(Value:WaitForChild("Hatch")).handle(v1, workspace:GetServerTimeNow())
        local Magnitude = v3
            and Vector3.new(v3.X - HumanoidRootPart.Position.X, 0, v3.Z - HumanoidRootPart.Position.Z).Magnitude
            or (1 / 0)

        if u48 and not (Magnitude < u49) then
            if u48 then
                Position_2 = u48:IsA("Model") and u48:GetPivot().Position or u48.Position
                IKGrab:FireServer("pick", u48, if not (HumanoidRootPart.CFrame:PointToObjectSpace(Position_2).X < 0) then "R" else "L")
            end

            return
        end

        useHatch(v1)
    end
end

local u164 = false
local u165 = false
local u166 = 0
local u167 = false
local u168 = false
local u169 = Vector3.new(0, 0, 0)
local u170 = 0

local function heldStyle() -- Line: 196; upvalues: Parent (val)
    local IKHold = Parent:FindFirstChild("IKHold")
    return IKHold and IKHold.Value and IKHold:GetAttribute("HoldStyle")
end

RunService.Heartbeat:Connect(function()
    -- Line: 200
    -- upvalues: Parent (val), u164 (ref), u165 (ref), u166 (ref), u167 (ref), u168 (ref), u170 (ref), u169 (ref)
    -- upvalues: u40 (val)
    local v1 = os.clock()
    local v2 = false
    local IKHold = Parent:FindFirstChild("IKHold")

    if (IKHold and IKHold.Value and IKHold:GetAttribute("HoldStyle")) == "Rifle" then
        v2 = not Parent:GetAttribute("IKBusy")
    end

    local v3 = v2 and (u164 or Parent:GetAttribute("IKTestAim") == true)

    if u165 and Parent:GetAttribute("IKCam") then
        u166 = v1 + 0.6
    end

    local v4 = v2

    if v4 then
        v4 = v3

        if not v4 then
            v4 = false

            if Parent:GetAttribute("IKCam") ~= nil then
                v4 = v1 < u166
            end
        end
    end

    if v4 ~= u167 then
        Parent:SetAttribute("IKAiming", v4 or nil)
    end

    if (Parent:GetAttribute("IKADS")) ~= (v3 or nil) then
        Parent:SetAttribute("IKADS", v3 or nil)
    end

    local CurrentCamera = workspace.CurrentCamera
    local LookVector = CurrentCamera and CurrentCamera.CFrame.LookVector
        or Vector3.new(0, 0, 0)

    if u167 ~= u168
        or u167 and 0.08 < v1 - u170 and (LookVector:Dot(u169)) < 0.9996573249755573 then
        local IKAim = u40.get("IKAim")

        if IKAim then
            IKAim:FireServer(u167, LookVector)
        end

        u168 = u167
        u169 = LookVector
        u170 = v1
    end
end)

local PathfindingService = game:GetService("PathfindingService")
local u190 = nil

function nearestHatch()
    -- Line: 234
    -- upvalues: Value (val), u404 (ref), u102 (val), Parent (val), u461 (ref), CollectionService (val)
    -- upvalues: HumanoidRootPart (val)
    local Door, Magnitude, WorldPosition
    local Hatch = require(Value:WaitForChild("Hatch"))
    local ServerTimeNow = workspace:GetServerTimeNow()
    local v1 = nil
    local v2 = os.clock()

    if 2 < v2 - u404 then
        u404 = v2
        local success, err = pcall(u102.scale, Parent)
        u461 = success and not (type(err) ~= "number") and err or 1
    end

    local v3 = u461 * 5

    for i, j in CollectionService:GetTagged("hatch") do
        WorldPosition = Hatch.handle(j, ServerTimeNow)

        if not WorldPosition then
            Door = j:FindFirstChild("Door")

            for k, n in Door and Door:GetDescendants() or {} do
                if n.Name == "Handle" and n:IsA("Attachment") then
                    WorldPosition = n.WorldPosition
                end
            end
        end

        if WorldPosition then
            Magnitude = (WorldPosition - HumanoidRootPart.Position).Magnitude

            if Magnitude < v3 then
                v1 = j
                v3 = Magnitude
            end
        end
    end

    return v1
end

function useHatch(a1)
    -- Line: 257
    -- upvalues: Value (val), Parent (val), HumanoidRootPart (val), u404 (ref), u102 (val), u461 (ref), Space (val)
    -- upvalues: u190 (ref), PathfindingService (val)
    local Hatch = require(Value:WaitForChild("Hatch"))
    local ServerTimeNow = workspace:GetServerTimeNow()
    local Attribute = a1:GetAttribute("T0")

    if typeof(Attribute) == "number" and ServerTimeNow < Attribute + Hatch.DUR then
        return
    end

    local WorldPosition = nil
    local WorldPosition_2 = nil
    local v1 = a1:FindFirstChild("Door")
    local v2 = v1 and v1:GetDescendants() or {}
    local v3 = nil
    local v4 = nil

    for i, j in v2, v3, v4 do
        if j:IsA("Attachment") then
            if j.Name == "Handle" then
                WorldPosition = j.WorldPosition
            elseif j.Name == "Hinge" then
                WorldPosition_2 = j.WorldPosition
            end
        end
    end

    if WorldPosition and WorldPosition_2 then
        local Magnitude, Y, v5, v6, v7, v8, v9, v10, v11, v12
        local v13 = OverlapParams.new()
        v13.FilterType = Enum.RaycastFilterType.Exclude
        v13.FilterDescendantsInstances = {Parent}
        v1 = RaycastParams.new()
        v1.FilterType = Enum.RaycastFilterType.Exclude
        v1.FilterDescendantsInstances = {Parent}
        local CollisionGroup = (HumanoidRootPart:FindFirstChild("Collider") or HumanoidRootPart).CollisionGroup
        v13.CollisionGroup = CollisionGroup
        v1.CollisionGroup = CollisionGroup
        v13.RespectCanCollide = true
        v1.RespectCanCollide = true
        local v14 = Vector3.new(HumanoidRootPart.Position.X, 0, HumanoidRootPart.Position.Z)
        local v15 = {}
        v3 = os.clock()

        if 2 < v3 - u404 then
            u404 = v3
            local success, err = pcall(u102.scale, Parent)
            u461 = success and not (type(err) ~= "number") and err or 1
        end

        local u418 = u461
        v3 = {0.75, 0.95}
        v4 = nil
        local v16 = nil
        local v17 = a1

        for k, n in v3, v4, v16 do
            v5 = n * u418

            for m = 0, 11 do
                v6 = m * 3.141592653589793 / 6
                v7 = Vector3.new(WorldPosition.X + math.cos(v6) * v5, 0, WorldPosition.Z + (math.sin(v6)) * v5)
                v6 = Space.cast(Vector3.new(v7.X, WorldPosition.Y + u418 * 3, v7.Z), Vector3.new(0, u418 * -9, 0), v1)

                if v6 and 0.7 < v6.Normal.Y and not v6.Instance:IsDescendantOf(v17) then
                    Y = v6.Position.Y
                    v8 = (WorldPosition.Y - Y) / u418
                    v9 = n == 0.75

                    if v9 == (v8 < 1.6) and v8 > -0.5 and v8 < 4.8 then
                        v9 = 0

                        for i5, i6 in workspace:GetPartBoundsInBox(CFrame.new(v7.X, Y + u418 * 2.7, v7.Z), Vector3.new(1.399999976158142, 4.599999904632568, 1.399999976158142) * u418, v13) do
                            if not Space.ignores(i6) then
                                v9 = v9 + 1
                            end
                        end

                        if v9 == 0 then
                            v10 = Vector3.new(HumanoidRootPart.Position.X, Y + u418 * 1.6, HumanoidRootPart.Position.Z)
                            v11 = Vector3.new(v7.X, Y + u418 * 1.6, v7.Z)
                            v12 = false
                            Magnitude = (v11 - v10).Magnitude

                            if u418 * 0.1 <= Magnitude then
                                v12 = workspace:Spherecast(v10, u418 * 0.6, v11 - v10, v1)
                            end

                            for i7 = 1, 8 do
                                if not v12 or not Space.ignores(v12.Instance) then
                                    break
                                end

                                v1:AddToFilter(v12.Instance)

                                v12 = workspace:Spherecast(v10, u418 * 0.6, v11 - v10, v1)
                            end

                            table.insert(
                                v15,
                                {
                                    p = Vector3.new(v7.X, Y, v7.Z),
                                    d = (v7 - v14).Magnitude,
                                    straight = not v12,
                                }
                            )
                        end
                    end
                end
            end
        end

        table.sort(
            v15,
            function(a1, a2) -- Line: 331
                if a1.straight ~= a2.straight then
                    return a1.straight
                end

                return a1.d < a2.d
            end
        )

        local u116 = v15[1]

        if not u116 then
            return
        end

        local u117 = {
            t = 0,
            best = (1 / 0),
            bestT = 0,
            model = v17,
            stand = u116.p,
            face = WorldPosition,
        }
        u117.open = v17:GetAttribute("Open") ~= true
        u190 = u117

        if not u116.straight then
            task.spawn(function()
                -- Line: 345
                -- upvalues: PathfindingService (upval), u418 (val), HumanoidRootPart (upval), u116 (val), u190 (upval)
                -- upvalues: u117 (val)
                local v1 = PathfindingService
                local v2 = {AgentCanJump = false, AgentRadius = u418 * 0.8, AgentHeight = u418 * 5.5}
                local u8 = v1:CreatePath(v2)

                if pcall(function()
                        -- Line: 347
                        -- upvalues: u8 (val), HumanoidRootPart (upval), u116 (upval), u418 (upval)
                        u8:ComputeAsync(HumanoidRootPart.Position, u116.p + (Vector3.new(0, u418 * 2.6, 0)))
                    end)
                    and u8.Status == Enum.PathStatus.Success
                    and u190 == u117 then
                    v2 = {}

                    for i, j in u8:GetWaypoints() do
                        table.insert(v2, j.Position)
                    end

                    table.remove(v2, 1)

                    u117.way = v2
                    u117.t = 0
                end
            end)
        end
    end
end

RunService.Heartbeat:Connect(function(a1)
    -- Line: 362
    -- upvalues: Parent (val), toggleGrab (val), u190 (ref), u404 (ref), u102 (val), u461 (ref), HumanoidRootPart (val)
    -- upvalues: moveInput (val), u40 (val)
    if Parent:GetAttribute("IKTestUse") then
        Parent:SetAttribute("IKTestUse", nil)
        toggleGrab()
    end

    local v1 = u190

    if not v1 then
        return
    end

    v1.t = v1.t + a1
    local v2 = os.clock()

    if 2 < v2 - u404 then
        u404 = v2
        local success, err = pcall(u102.scale, Parent)
        u461 = success and not (type(err) ~= "number") and err or 1
    end

    local v3 = u461

    if v1.way then
        v2 = #v1.way

        if v2 > 1 then
            v2 = v1.way[1]

            if not (Vector3.new(v2.X - HumanoidRootPart.Position.X, 0, v2.Z - HumanoidRootPart.Position.Z).Magnitude
                < v3 * 0.7) then
                if not (0.5 < moveInput().Magnitude) and not (8 < v1.t) then
                    Parent:SetAttribute("IKWalkTo", (Vector3.new(v2.X, HumanoidRootPart.Position.Y, v2.Z)))
                    Parent:SetAttribute("IKFace", nil)

                    return
                end

                u190 = nil
                Parent:SetAttribute("IKWalkTo", nil)
                Parent:SetAttribute("IKFace", nil)

                return
            else
                table.remove(v1.way, 1)
            end
        end
    end

    v2 = Vector3.new(v1.stand.X - HumanoidRootPart.Position.X, 0, v1.stand.Z - HumanoidRootPart.Position.Z)

    if v2.Magnitude < v1.best - 0.02 then
        local Magnitude = v2.Magnitude
        local t = v1.t
        v1.best = Magnitude
        v1.bestT = t
    end

    if not (0.5 < moveInput().Magnitude) and not (6 < v1.t) then
        local AssemblyLinearVelocity, LookVector, v4, v5

        if v2.Magnitude < v3 * 0.25 then
            Parent:SetAttribute("IKWalkTo", nil)
            Parent:SetAttribute("IKFace", v1.face)

            AssemblyLinearVelocity = HumanoidRootPart.AssemblyLinearVelocity
            LookVector = HumanoidRootPart.CFrame.LookVector
            v4 = Vector3.new(v1.face.X - HumanoidRootPart.Position.X, 0, v1.face.Z - HumanoidRootPart.Position.Z)
            v5 = true

            if not (v4.Magnitude < v3 * 0.2) then
                v5 = 0.9396926207859084
                    < ((Vector3.new(LookVector.X, 0, LookVector.Z)).Unit:Dot(v4.Unit))
            end

            if Vector3.new(AssemblyLinearVelocity.X, 0, AssemblyLinearVelocity.Z).Magnitude
                    < v3 * 0.5
                and v5 then
                u190 = nil
                v4 = u40.get("IKGrab")

                if v4 then
                    v4:FireServer("hatch", v1.model, v1.open)
                end

                task.delay(
                    1.5,
                    function() -- Line: 414; upvalues: u190 (upval), Parent (upval)
                        if not u190 then
                            Parent:SetAttribute("IKFace", nil)
                        end
                    end
                )

                return
            end

            return
        end

        if 0.3 < v1.t - v1.bestT and v2.Magnitude < v3 * 1 then
            Parent:SetAttribute("IKWalkTo", nil)
            Parent:SetAttribute("IKFace", v1.face)

            AssemblyLinearVelocity = HumanoidRootPart.AssemblyLinearVelocity
            LookVector = HumanoidRootPart.CFrame.LookVector
            v4 = Vector3.new(v1.face.X - HumanoidRootPart.Position.X, 0, v1.face.Z - HumanoidRootPart.Position.Z)
            v5 = true

            if not (v4.Magnitude < v3 * 0.2) then
                v5 = 0.9396926207859084
                    < ((Vector3.new(LookVector.X, 0, LookVector.Z)).Unit:Dot(v4.Unit))
            end

            if Vector3.new(AssemblyLinearVelocity.X, 0, AssemblyLinearVelocity.Z).Magnitude
                    < v3 * 0.5
                and v5 then
                u190 = nil
                v4 = u40.get("IKGrab")

                if v4 then
                    v4:FireServer("hatch", v1.model, v1.open)
                end

                task.delay(
                    1.5,
                    function() -- Line: 414; upvalues: u190 (upval), Parent (upval)
                        if not u190 then
                            Parent:SetAttribute("IKFace", nil)
                        end
                    end
                )

                return
            end

            return
        end

        Parent:SetAttribute("IKWalkTo", (Vector3.new(v1.stand.X, HumanoidRootPart.Position.Y, v1.stand.Z)))
        Parent:SetAttribute("IKFace", v1.face)

        return
    end

    u190 = nil
    Parent:SetAttribute("IKWalkTo", nil)
    Parent:SetAttribute("IKFace", nil)
end)

local u206 = false
local u207 = false
local u208 = false

local function apply() -- Line: 429
end

UserInputService.InputBegan:Connect(function(a1, a2)
    -- Line: 430
    -- upvalues: HumanoidRootPart (val), Humanoid (val), Parent (val), u206 (ref), u207 (ref), u208 (ref)
    -- upvalues: toggleGrab (val), u164 (ref), u165 (ref)
    if not a2 then
        local AssemblyRootPart = HumanoidRootPart.AssemblyRootPart
        local v1 = false

        if Humanoid.SeatPart == nil then
            v1 = false

            if AssemblyRootPart ~= nil then
                v1 = not AssemblyRootPart:IsDescendantOf(Parent)
            end
        end

        if not v1 then
            if a1.KeyCode == Enum.KeyCode.LeftShift then
                u206 = true
                return
            end

            if a1.KeyCode == Enum.KeyCode.ButtonL3 then
                u206 = not u206
                return
            end

            if a1.KeyCode ~= Enum.KeyCode.C
                and a1.KeyCode ~= Enum.KeyCode.ButtonB then
                if a1.KeyCode == Enum.KeyCode.LeftControl then
                    u208 = true
                    return
                end

                if a1.KeyCode ~= Enum.KeyCode.E
                    and a1.KeyCode ~= Enum.KeyCode.ButtonX then
                    if a1.UserInputType ~= Enum.UserInputType.MouseButton2
                        and a1.KeyCode ~= Enum.KeyCode.ButtonL2 then
                        if a1.UserInputType == Enum.UserInputType.MouseButton1
                            or a1.KeyCode == Enum.KeyCode.ButtonR2 then
                            u165 = true
                        end

                        return
                    end

                    u164 = true

                    return
                end

                toggleGrab()

                return
            end

            u207 = not u207
        end
    end
end)

UserInputService.InputEnded:Connect(function(a1)
    -- Line: 452
    -- upvalues: u164 (ref), u165 (ref), u206 (ref), u208 (ref)
    if a1.UserInputType == Enum.UserInputType.MouseButton2
        or a1.KeyCode == Enum.KeyCode.ButtonL2 then
        u164 = false
    elseif a1.UserInputType == Enum.UserInputType.MouseButton1
        or a1.KeyCode == Enum.KeyCode.ButtonR2 then
        u165 = false
    end

    if a1.KeyCode == Enum.KeyCode.LeftShift then
        u206 = false
        return
    end

    if a1.KeyCode == Enum.KeyCode.LeftControl then
        u208 = false
    end
end)

local Collider = HumanoidRootPart:FindFirstChild("Collider")

if not Collider then
    Collider = Instance.new("Part")
    Collider.Name = "Collider"
    Collider.Shape = Enum.PartType.Cylinder
    local Y = HumanoidRootPart.Size.Y
    v1 = os.clock()

    if 2 < v1 - u404 then
        u404 = v1
        local success_2, err_2 = pcall(u102.scale, Parent)
        u461 = success_2 and not (type(err_2) ~= "number") and err_2 or 1
    end

    local v3 = u461 * 1.4
    local v4 = os.clock()

    if 2 < v4 - u404 then
        u404 = v4
        local success_3, err_3 = pcall(u102.scale, Parent)
        u461 = success_3 and not (type(err_3) ~= "number") and err_3 or 1
    end

    v1 = u461
    local v5 = v1 * 1.4
    Collider.Size = Vector3.new(Y, v3, v5)
    Collider.Transparency = 1
    Collider.CanTouch = false
    Collider.CanQuery = false
    Collider.Massless = true
    Collider.CastShadow = false
    Collider.CFrame = HumanoidRootPart.CFrame * CFrame.Angles(0, 0, 1.5707963267948966)
    local Y_2 = HumanoidRootPart.Size.Y
    local v6 = os.clock()

    if 2 < v6 - u404 then
        u404 = v6
        local success_4, err_4 = pcall(u102.scale, Parent)
        u461 = success_4 and not (type(err_4) ~= "number") and err_4 or 1
    end

    v4 = u461
    v5 = Y_2 / v4

    Collider:SetAttribute("StandHeight", v5)

    local Weld = Instance.new("Weld")
    Weld.Name = "ColliderWeld"
    Weld.Part0 = HumanoidRootPart
    Weld.Part1 = Collider
    Weld.C0 = CFrame.Angles(0, 0, 1.5707963267948966)
    Weld.Parent = Collider
    Collider.Parent = HumanoidRootPart
    HumanoidRootPart.CanCollide = false
end

local ColliderWeld = Collider

if ColliderWeld then
    ColliderWeld = Collider:FindFirstChild("ColliderWeld")
end

if not Collider then
    Attribute = 2
else
    Attribute = Collider:GetAttribute("StandHeight")

    if not Attribute then
        local X = Collider.Size.X
        v1 = os.clock()

        if 2 < v1 - u404 then
            u404 = v1
            local success_5, err_5 = pcall(u102.scale, Parent)
            u461 = success_5 and not (type(err_5) ~= "number") and err_5 or 1
        end

        Attribute = X / u461

        if not Attribute then
            Attribute = 2
        end
    end
end

local u436 = 0
local u437 = false
local u439 = RaycastParams.new()
u439.FilterType = Enum.RaycastFilterType.Exclude
u439.FilterDescendantsInstances = {Parent}
u439.RespectCanCollide = true

local function roomToStand()
    -- Line: 500
    -- upvalues: u404 (ref), u102 (val), Parent (val), u461 (ref), Attribute (val), HumanoidRootPart (val), Space (val)
    -- upvalues: u439 (val)
    local v1 = os.clock()

    if 2 < v1 - u404 then
        u404 = v1
        local success, err = pcall(u102.scale, Parent)
        u461 = success and not (type(err) ~= "number") and err or 1
    end

    local v2 = u461
    v1 = Attribute * v2
    local v3 = v2 * 1
    local v4 = HumanoidRootPart.Position + Vector3.new(0, -v1 / 2 + v3, 0)
    local v5 = v1 - v3 + v2 * 0.15

    for i, j in {
        Vector3.new(0, 0, 0),
        Vector3.new(0.6000000238418579, 0, 0),
        Vector3.new(-0.6000000238418579, 0, 0),
        Vector3.new(0, 0, 0.6000000238418579),
        (Vector3.new(0, 0, -0.6000000238418579)),
    } do
        if Space.cast(v4 + HumanoidRootPart.CFrame:VectorToWorldSpace(j * v2), Vector3.new(0, v5, 0), u439) then
            return false
        end
    end

    return true
end

RunService:BindToRenderStep(
    "IKCrouch",
    Enum.RenderPriority.Input.Value + 1,
    function(a1)
        -- Line: 513
        -- upvalues: u207 (ref), u208 (ref), Parent (val), u437 (ref), roomToStand (val), u436 (ref), Collider (ref)
        -- upvalues: ColliderWeld (val), u404 (ref), u102 (val), u461 (ref), Attribute (val)
        local v1 = u207 or u208 or Parent:GetAttribute("IKTestCrouch") == true

        if not v1 and u437 and not roomToStand() then
            v1 = true
        end

        u437 = v1
        local v2 = u436
        u436 = v2 + ((if not v1 then 0 else 1) - u436) * (1 - math.exp(-10 * a1))

        if Collider and ColliderWeld then
            v2 = os.clock()

            if 2 < v2 - u404 then
                u404 = v2
                local success, err = pcall(u102.scale, Parent)
                u461 = success and not (type(err) ~= "number") and err or 1
            end

            v1 = u461
            v2 = Attribute * v1
            local v3 = v2 + (v1 * 1 - v2) * u436
            Collider.Size = Vector3.new(v3, Collider.Size.Y, Collider.Size.Z)
            ColliderWeld.C0 = (CFrame.new(0, (v3 - v2) / 2, 0))
                * CFrame.Angles(0, 0, 1.5707963267948966)
        end

        v2 = math.floor(u436 * 100 + 0.5) / 100

        if Parent:GetAttribute("IKCrouch") ~= v2 then
            Parent:SetAttribute("IKCrouch", v2)
        end
    end
)

local u574 = Value:GetAttribute("Stamina") ~= false
local u575 = 1
local u576 = 1
local u577 = false
local u578 = 0
local u579 = 0
local u580 = nil
local u581 = {text = 12}
u581.back = Color3.fromRGB(5, 5, 5)
u581.ink = Color3.fromRGB(235, 235, 235)
u581.dim = Color3.fromRGB(160, 160, 160)
u581.cell = Color3.fromRGB(30, 30, 30)
u581.lost = Color3.fromRGB(58, 58, 58)
u581.amber = Color3.fromRGB(255, 170, 30)
u581.red = Color3.fromRGB(235, 64, 52)
u581.font = Font.new("rbxasset://fonts/families/RobotoMono.json", Enum.FontWeight.Medium)
u581.bold = Font.new("rbxasset://fonts/families/RobotoMono.json", Enum.FontWeight.Bold)

local function staminaBar()
    -- Line: 587
    -- upvalues: u581 (val), HumanoidRootPart (val), u404 (ref), u102 (val), Parent (val), u461 (ref)
    local LocalPlayer = game:GetService("Players").LocalPlayer
    local PlayerGui = LocalPlayer and LocalPlayer:FindFirstChildOfClass("PlayerGui")

    if not PlayerGui then
        return nil
    end

    local function frame(a1, a2, a3) -- Line: 593
        local Frame = Instance.new("Frame")
        Frame.Name = a1
        Frame.BorderSizePixel = 0
        Frame.BackgroundColor3 = a3
        Frame.Parent = a2

        return Frame
    end

    local function text(a1, a2, a3, a4) -- Line: 601; upvalues: u581 (upval)
        local TextLabel = Instance.new("TextLabel")
        TextLabel.Name = a1
        TextLabel.BorderSizePixel = 0
        TextLabel.BackgroundTransparency = 1
        TextLabel.FontFace = u581.font
        TextLabel.TextSize = u581.text
        TextLabel.TextColor3 = u581.dim
        TextLabel.TextXAlignment = a4
        TextLabel.Text = a3
        TextLabel.Parent = a2

        return TextLabel
    end

    local BillboardGui = Instance.new("BillboardGui")
    BillboardGui.Name = "IKStamina"
    BillboardGui.ResetOnSpawn = true
    BillboardGui.Adornee = HumanoidRootPart
    BillboardGui.AlwaysOnTop = true
    BillboardGui.LightInfluence = 0
    local v1 = os.clock()

    if 2 < v1 - u404 then
        u404 = v1
        local success, err = pcall(u102.scale, Parent)
        u461 = success and not (type(err) ~= "number") and err or 1
    end

    BillboardGui.MaxDistance = u461 * 80
    BillboardGui.Size = UDim2.fromOffset(261, 56)
    local UIScale = Instance.new("UIScale")
    UIScale.Parent = BillboardGui
    BillboardGui.SizeOffset = Vector2.new(0.42337164750957856, 0)
    v1 = Vector3.new(0.949999988079071, 1.2999999523162842, 0)
    local v2 = os.clock()

    if 2 < v2 - u404 then
        u404 = v2
        local success_2, err_2 = pcall(u102.scale, Parent)
        u461 = success_2 and not (type(err_2) ~= "number") and err_2 or 1
    end

    BillboardGui.StudsOffset = v1 * u461
    local Frame = Instance.new("Frame")
    Frame.Name = "Stamina"
    Frame.BackgroundTransparency = 1
    Frame.BorderSizePixel = 0
    Frame.Size = UDim2.fromScale(1, 1)
    Frame.Parent = BillboardGui
    local back = u581.back
    local u97 = Instance.new("Frame")
    u97.Name = "Panel"
    u97.BorderSizePixel = 0
    u97.BackgroundColor3 = back
    u97.Parent = Frame
    u97.Position = UDim2.fromOffset(20, 20)
    u97.Size = UDim2.fromOffset(156, 16)
    local u108 = nil

    pcall(function() -- Line: 642; upvalues: u97 (val), u108 (ref)
        local UIShadow = Instance.new("UIShadow")
        UIShadow.Color = Color3.new(0, 0, 0)
        UIShadow.Transparency = 0.3
        UIShadow.BlurRadius = UDim.new(0, 15)
        UIShadow.Parent = u97
        u108 = UIShadow
    end)

    local cell = u581.cell
    local v3 = Instance.new("Frame")
    v3.Name = "Well"
    v3.BorderSizePixel = 0
    v3.BackgroundColor3 = cell
    v3.Parent = u97
    v3.Position = UDim2.fromOffset(3, 3)
    v3.Size = UDim2.fromOffset(150, 10)
    v3.ClipsDescendants = true
    local lost = u581.lost
    v2 = Instance.new("Frame")
    v2.Name = "Lost"
    v2.BorderSizePixel = 0
    v2.BackgroundColor3 = lost
    v2.Parent = v3
    local amber = u581.amber
    local v4 = Instance.new("Frame")
    v4.Name = "Used"
    v4.BorderSizePixel = 0
    v4.BackgroundColor3 = amber
    v4.Parent = v3
    local ink = u581.ink
    local v5 = Instance.new("Frame")
    v5.Name = "Level"
    v5.BorderSizePixel = 0
    v5.BackgroundColor3 = ink
    v5.Parent = v3
    local Center = Enum.TextXAlignment.Center
    local v6 = Instance.new("TextLabel")
    v6.Name = "Note"
    v6.BorderSizePixel = 0
    v6.BackgroundTransparency = 1
    v6.FontFace = u581.font
    v6.TextSize = u581.text
    v6.TextColor3 = u581.dim
    v6.TextXAlignment = Center
    v6.Text = "exhausted"
    v6.Parent = u97
    v6.FontFace = u581.bold
    v6.TextSize = 10
    v6.TextColor3 = u581.back
    v6.BackgroundTransparency = 0
    v6.BackgroundColor3 = u581.amber
    v6.Position = UDim2.fromOffset(156, 3)
    v6.Size = UDim2.fromOffset(62, 10)
    BillboardGui.Parent = PlayerGui

    return {
        w = 261,
        h = 56,
        barW = 150,
        shown = 0,
        usedAt = 1,
        usedHold = 0,
        phase = 0,
        gui = BillboardGui,
        zoom = UIScale,
        panel = u97,
        shadow = u108,
        well = v3,
        note = v6,
        lost = v2,
        used = v4,
        level = v5,
    }
end

local function staminaStep(a1, a2, a3)
    -- Line: 670
    -- upvalues: Parent (val), u575 (ref), u579 (ref), u576 (ref), Humanoid (val), u33 (val), u577 (ref), u578 (ref)
    -- upvalues: u580 (ref), staminaBar (val), u404 (ref), u102 (val), u461 (ref), HumanoidRootPart (val), u581 (val)
    -- types: a1: number, a2: number, a3: boolean
    local v1
    local Attribute = Parent:GetAttribute("IKTestStamina")

    if type(Attribute) == "number" then
        Parent:SetAttribute("IKTestStamina", nil)

        u575 = (math.clamp(Attribute, 0, 1))
        u579 = 0
    end

    local v2 = Parent:GetAttribute("IKTestEndurance")

    if type(v2) == "number" then
        Parent:SetAttribute("IKTestEndurance", nil)

        u576 = math.clamp(v2, 0.35, 1)
    end

    local Sit = true

    if not (a2 < 0.3) then
        Sit = Humanoid.Sit
    end

    if not a3 then
        if not Sit then
            u579 = 0
        else
            u579 = u579 + a1

            if u579 > 0.8 then
                u575 = u575 + 0.2 * (if not u577 then 1 else 0.5) * a1
            end

            if u579 > 3 or Humanoid.Sit then
                u576 = math.min(u576 + (if not Humanoid.Sit then 0.008333333333333333 else 0.025) * a1, 1)
            end
        end
    elseif u33.WalkSpeed + 1 < a2 then
        v1 = u575
        u575 = math.max(u575 - a1 / 9, 0)
        u576 = math.max(u576 - a1 / 150, 0.35)

        if v1 > 0 and u575 <= 0 then
            u576 = math.max(u576 - 0.1, 0.35)
        end

        u579 = 0
    elseif not Sit then
        u579 = 0
    else
        u579 = u579 + a1

        if u579 > 0.8 then
            u575 = u575 + 0.2 * (if not u577 then 1 else 0.5) * a1
        end

        if u579 > 3 or Humanoid.Sit then
            u576 = math.min(u576 + (if not Humanoid.Sit then 0.008333333333333333 else 0.025) * a1, 1)
        end
    end

    u575 = math.clamp(u575, 0, u576)

    if u575 <= 0 then
        u577 = true
    elseif u577 then
        v1 = u575

        if math.min(0.5, u576 - 0.01) <= v1 then
            u577 = false
        end
    end

    u578 = u577 and math.min(u578 + a1 * 3, 1)
        or math.max(u578 - a1 * 0.14285714285714285, 0)
    v1 = math.floor(u575 * 50 + 0.5) / 50
    local v3 = math.floor(u576 * 50 + 0.5) / 50
    local v4 = math.floor(u578 * 20 + 0.5) / 20

    if Parent:GetAttribute("IKStamina") ~= v1 then
        Parent:SetAttribute("IKStamina", v1)
    end

    if Parent:GetAttribute("IKEndurance") ~= v3 then
        Parent:SetAttribute("IKEndurance", v3)
    end

    local Attribute_2 = Parent:GetAttribute("IKTired")

    if Attribute_2 ~= (v4 > 0 and v4 or nil) then
        Parent:SetAttribute("IKTired", v4 > 0 and v4 or nil)
    end

    os.clock()

    local v5 = u580 or staminaBar()
    v4 = v5

    if not v4 then
        return
    end

    if not (v4.usedAt <= u575) then
        v4.usedHold = v4.usedHold + a1

        if 0.5 < v4.usedHold then
            v4.usedAt = math.max(v4.usedAt - a1 * 0.6, u575)
        end
    else
        v4.usedAt = u575
        v4.usedHold = 0
    end

    if u575 < u576 - 0.001 or u577 then
        v3 = 1
    else
        local usedAt = v4.usedAt
        v3 = if not (u575 + 0.005 < usedAt) then 0 else 1
    end

    v4.shown = v4.shown + math.clamp(v3 - v4.shown, -a1 / 0.6, a1 / 0.2)
    local gui = v4.gui
    local v6 = false

    if 0.005 < v4.shown then
        v6 = Parent:GetAttribute("IKCam") ~= "FPS"
    end

    gui.Enabled = v6
    v1 = os.clock()

    if 2 < v1 - u404 then
        u404 = v1
        local success, err = pcall(u102.scale, Parent)
        u461 = success and not (type(err) ~= "number") and err or 1
    end

    v3 = u461
    v4.gui.StudsOffset = Vector3.new(0.949999988079071, 1.2999999523162842, 0) * v3
    local CurrentCamera = workspace.CurrentCamera

    if CurrentCamera and v4.gui.Enabled then
        v5 = math.clamp(CurrentCamera.ViewportSize.Y / ((math.max((CurrentCamera.CFrame.Position - HumanoidRootPart.Position).Magnitude, 0.5)) * 2 * math.tan((math.rad(CurrentCamera.FieldOfView)) / 2)) * 1.3 * v3 / (v4.barW + 6), 0.15, 1.6)

        if 0.002 < (math.abs(v5 - v4.zoom.Scale)) then
            v4.zoom.Scale = v5
            v4.gui.Size = UDim2.fromOffset(v4.w * v5, v4.h * v5)
        end
    end

    local shown = v4.shown

    local function fade(a1) -- Line: 753; upvalues: shown (val)
        return 1 - (1 - a1) * shown
    end

    v5 = math.clamp(1 - u575 / 0.4, 0, 1)
    v6 = false

    if not (u575 < 0.4) then
        v4.phase = 0
    else
        v4.phase = (v4.phase + (v5 ^ 1.4 * 5 + 1) * a1) % 1
        v6 = 0.5 <= v4.phase
    end

    local v7 = u581.amber:Lerp(u581.red, v5)
    v4.level.Size = UDim2.fromScale(u575, 1)
    v4.level.BackgroundColor3 = if u575 < 0.4 then
        v7 or u581.ink
    else
        u577 and v7 or u581.ink
    local v8 = if not v6 then 0 else 0.85
    v4.level.BackgroundTransparency = 1 - (1 - v8) * shown
    v4.used.Size = UDim2.fromScale(v4.usedAt, 1)
    v8 = if not v6 then 0.45 else 0.9
    v4.used.BackgroundTransparency = 1 - (1 - v8) * shown
    v4.lost.Position = UDim2.fromScale(u576, 0)
    v4.lost.Size = UDim2.fromScale(1 - u576, 1)
    v4.lost.BackgroundTransparency = 1 - 1 * shown
    v4.well.BackgroundTransparency = 1 - 1 * shown
    v4.panel.BackgroundTransparency = 1 - 1 * shown

    if v4.shadow then
        v4.shadow.Transparency = 1 - 0.7 * shown
    end

    v4.note.Visible = u577
    v4.note.BackgroundColor3 = v7
    local note = v4.note
    local ink_2 = v5 > 0.5 and u581.ink or u581.back
    note.TextColor3 = ink_2
    v8 = if not v6 then 0 else 0.85
    v4.note.BackgroundTransparency = 1 - (1 - v8) * shown
    v8 = if not v6 then 0 else 0.8
    v4.note.TextTransparency = 1 - (1 - v8) * shown
    v4.panel.Size = UDim2.fromOffset(v4.barW + 6 + (if not u577 then 0 else 65), 16)
end

local u672 = Vector3.new(0, 0, 0)
local u673 = Vector3.new(0, 0, 0)
local u674 = nil
local u675 = nil
local u676 = nil
local u677 = {0.7, 1.1, 1.6}
local u681 = 0
local u682 = {-1.2, 0, 1.2}
local u687 = RaycastParams.new()
u687.FilterType = Enum.RaycastFilterType.Exclude
u687.FilterDescendantsInstances = {Parent}
u687.RespectCanCollide = true
local u692 = false
local u693 = (-1 / 0)
local u694 = Vector3.new(0, 0, 0)

local function climbAhead(a1, a2)
    -- Line: 809
    -- upvalues: u693 (ref), u694 (ref), u692 (ref), Climb (val), HumanoidRootPart (val), u687 (val)
    -- types: a1: vector, a2: number
    local v1 = os.clock()

    if 0.15 < v1 - u693 or (a1:Dot(u694)) < 0.95 then
        u693 = v1
        u694 = a1
        u692 = Climb.ahead(HumanoidRootPart, a1, u687, a2)
    end

    return u692
end

local u718 = nil
local u719 = 0
local u720 = {low = 0.04, high = 0.1, vault = 0.04}

local function tryMantle(a1)
    -- Line: 824
    -- upvalues: u94 (val), Parent (val), HumanoidRootPart (val), Humanoid (val), u53 (ref), u404 (ref), u102 (val)
    -- upvalues: u461 (ref), Climb (val), u687 (val), u676 (ref), u574 (val), u577 (ref), u575 (ref), u579 (ref)
    -- upvalues: u720 (val), u207 (ref), u672 (ref)
    -- types: a1: string
    if u94 and not u94.busy(Parent) then
        local IKHold = Parent:FindFirstChild("IKHold")

        if not IKHold or not IKHold.Value then
            local AssemblyRootPart = HumanoidRootPart.AssemblyRootPart
            local v1 = false

            if Humanoid.SeatPart == nil then
                v1 = false

                if AssemblyRootPart ~= nil then
                    v1 = not AssemblyRootPart:IsDescendantOf(Parent)
                end
            end

            if not v1 and not u53 and not (Humanoid.Health <= 0) and not Humanoid.Sit then
                local v2 = os.clock()

                if 2 < v2 - u404 then
                    u404 = v2
                    local success, err = pcall(u102.scale, Parent)
                    u461 = success and not (type(err) ~= "number") and err or 1
                end

                v1 = u461

                if not (if a1 ~= "ladder" then
                    u676 or HumanoidRootPart.CFrame.LookVector
                else
                    Climb and Climb.face(HumanoidRootPart, u687, v1)) then
                    return false
                end

                local v3 = Vector3.new(v2.X, 0, v2.Z)
                local v4 = 0.001 < v3.Magnitude
                    and math.max(HumanoidRootPart.AssemblyLinearVelocity:Dot(v3.Unit) / v1, 0)
                    or 0
                v3 = u94.find(HumanoidRootPart, v2, u687, v1, Humanoid.HipHeight + HumanoidRootPart.Size.Y / 2, a1, v4)

                if not v3 then
                    return false
                end

                if u574 then
                    if v3.kind == "high" and u577 then
                        return false
                    end

                    u575 = (math.max(u575 - (u720[v3.kind] or 0.05), 0))
                    u579 = 0
                end

                if v3.crouch then
                    u207 = true
                end

                u672 = Vector3.new(0, 0, 0)
                u94.start(Parent, HumanoidRootPart, Humanoid, v3, v1, a1)

                return true
            end
        end
    end

    return false
end

local u767 = (-1 / 0)
local u768 = false
local u769 = nil

local function spaceHeld() -- Line: 859; upvalues: UserInputService (val), Parent (val)
    return UserInputService:IsKeyDown(Enum.KeyCode.Space)
        or UserInputService:IsGamepadButtonDown(Enum.UserInputType.Gamepad1, Enum.KeyCode.ButtonA)
            or Parent:GetAttribute("IKTestSpaceHeld") == true
end

RunService:BindToRenderStep(
    "IKMomentum",
    Enum.RenderPriority.Input.Value + 2,
    function(a1)
        -- Line: 864
        -- upvalues: Humanoid (val), u206 (ref), Parent (val), u574 (val), staminaStep (val), u672 (ref), u577 (ref)
        -- upvalues: HumanoidRootPart (val), u94 (val), u53 (ref), u767 (ref), UserInputService (val), tryMantle (val)
        -- upvalues: u48 (val), moveInput (val), u54 (ref), u674 (ref), u673 (ref), u404 (ref), u102 (val), u461 (ref)
        -- upvalues: u437 (ref), u167 (ref), u33 (val), Climb (val), u769 (ref), u687 (val), u768 (ref), Space (val)
        -- upvalues: Collider (ref), u439 (val), u682 (val), u693 (ref), u694 (ref), u692 (ref), u677 (val), u681 (ref)
        -- upvalues: u676 (ref), u675 (ref), u718 (ref), u719 (ref)
        local AssemblyRootPart, Attribute, Attribute_2, Attribute_3, Attribute_4, CollisionGroup, CurrentCamera,
            IKHold, IKHold_2, LookVector, LookVector_2, Magnitude, Magnitude_3, Magnitude_4, MoveDirection,
            MoveDirection_2, RunSpeed, State, Unit, Unit_10, Unit_11, Unit_12, Unit_4, Unit_8, Unit_9, Value, Y, err,
            success, v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17
        local dispatch = 0

        while true do
            if dispatch < 88 then
                if dispatch < 44 then
                    if dispatch < 22 then
                        if dispatch < 11 then
                            if dispatch < 5 then
                                if dispatch < 2 then
                                    if not (dispatch < 1) then
                                        return
                                    end

                                    dispatch = if not (Humanoid.Health <= 0) then 2 else 1
                                elseif dispatch < 3 then
                                    v2 = u206
                                    dispatch = if v2 then 6 else 3
                                elseif dispatch < 4 then
                                    dispatch = if Parent:GetAttribute("IKTestRun") == true then 5 else 4
                                else
                                    v2 = false
                                    dispatch = 6
                                end
                            elseif dispatch < 8 then
                                if dispatch < 6 then
                                    v2 = true
                                    dispatch = 6
                                elseif dispatch < 7 then
                                    dispatch = if not u574 then 10 else 7
                                else
                                    v10 = staminaStep
                                    Magnitude = u672.Magnitude
                                    v13 = v2
                                    dispatch = if not v13 then 9 else 8
                                end
                            elseif dispatch < 9 then
                                v13 = not u577
                                dispatch = 9
                            elseif dispatch < 10 then
                                v10(a1, Magnitude, v13)

                                dispatch = 10
                            else
                                AssemblyRootPart = HumanoidRootPart.AssemblyRootPart
                                v10 = false
                                dispatch = if Humanoid.SeatPart ~= nil then 13 else 11
                            end
                        elseif dispatch < 16 then
                            if dispatch < 13 then
                                if dispatch < 12 then
                                    v10 = false
                                    dispatch = if AssemblyRootPart == nil then 13 else 12
                                else
                                    v10 = not AssemblyRootPart:IsDescendantOf(Parent)
                                    dispatch = 13
                                end
                            elseif dispatch < 14 then
                                dispatch = if not v10 then 15 else 14
                            elseif dispatch < 15 then
                                u672 = Vector3.new(0, 0, 0)
                                return
                            else
                                dispatch = if not u94 then 18 else 16
                            end
                        elseif dispatch < 19 then
                            if dispatch < 17 then
                                dispatch = if not u94.busy(Parent) then 18 else 17
                            elseif dispatch < 18 then
                                u672 = Vector3.new(0, 0, 0)
                                return
                            else
                                dispatch = if not u94 then 31 else 19
                            end
                        elseif dispatch < 20 then
                            dispatch = if u53 then 31 else 20
                        elseif dispatch < 21 then
                            dispatch = if not (0.1 < os.clock() - u767) then 31 else 21
                        else
                            State = Humanoid:GetState()
                            dispatch = if State == Enum.HumanoidStateType.Freefall then 23 else 22
                        end
                    elseif dispatch < 33 then
                        if dispatch < 27 then
                            if dispatch < 24 then
                                if dispatch < 23 then
                                    dispatch = if State ~= Enum.HumanoidStateType.Jumping then
                                        31
                                    else
                                        23
                                else
                                    v11 = UserInputService:IsKeyDown(Enum.KeyCode.Space)
                                    dispatch = if v11 then 28 else 24
                                end
                            elseif dispatch < 25 then
                                v11 = UserInputService:IsGamepadButtonDown(Enum.UserInputType.Gamepad1, Enum.KeyCode.ButtonA)
                                dispatch = if v11 then 28 else 25
                            elseif dispatch < 26 then
                                dispatch = if Parent:GetAttribute("IKTestSpaceHeld") == true then 27 else 26
                            else
                                v11 = false
                                dispatch = 28
                            end
                        elseif dispatch < 30 then
                            if dispatch < 28 then
                                v11 = true
                                dispatch = 28
                            elseif dispatch < 29 then
                                dispatch = if not v11 then 31 else 29
                            else
                                u767 = os.clock()
                                dispatch = if not tryMantle("air") then 31 else 30
                            end
                        elseif dispatch < 31 then
                            return
                        elseif dispatch < 32 then
                            dispatch = if not u48 then 43 else 32
                        else
                            CurrentCamera = workspace.CurrentCamera
                            v11 = moveInput()
                            Attribute = Parent:GetAttribute("IKTestMove")
                            dispatch = if typeof(Attribute) ~= "Vector3" then 34 else 33
                        end
                    elseif dispatch < 38 then
                        if dispatch < 35 then
                            if dispatch < 34 then
                                v11 = Attribute
                                dispatch = 34
                            else
                                dispatch = if not CurrentCamera then 36 else 35
                            end
                        elseif dispatch < 36 then
                            MoveDirection = CurrentCamera.CFrame:VectorToWorldSpace(v11)
                            dispatch = if MoveDirection then 37 else 36
                        elseif dispatch < 37 then
                            MoveDirection = Humanoid.MoveDirection
                            dispatch = 37
                        else
                            v10 = Parent:GetAttribute("IKTestWish")
                            dispatch = if typeof(v10) ~= "Vector3" then 39 else 38
                        end
                    elseif dispatch < 41 then
                        if dispatch < 39 then
                            MoveDirection = v10
                            dispatch = 39
                        elseif dispatch < 40 then
                            dispatch = if not Parent:GetAttribute("IKTestJump") then 41 else 40
                        else
                            Parent:SetAttribute("IKTestJump", nil)

                            u54 = true
                            dispatch = 41
                        end
                    elseif dispatch < 42 then
                        u53 = u48.step(Parent, HumanoidRootPart, Humanoid, a1, MoveDirection, u54, v11)
                        u54 = false
                        dispatch = if not u53 then 43 else 42
                    elseif dispatch < 43 then
                        u672 = Vector3.new(0, 0, 0)
                        return
                    else
                        MoveDirection_2 = Humanoid.MoveDirection
                        dispatch = if not u674 then 46 else 44
                    end
                elseif dispatch < 66 then
                    if dispatch < 55 then
                        if dispatch < 49 then
                            if dispatch < 46 then
                                if dispatch < 45 then
                                    dispatch = if not ((MoveDirection_2 - u674).Magnitude < 0.0001) then
                                        46
                                    else
                                        45
                                else
                                    MoveDirection_2 = u673
                                    dispatch = 46
                                end
                            elseif dispatch < 47 then
                                u673 = MoveDirection_2
                                Attribute_2 = Parent:GetAttribute("IKTestWish")
                                dispatch = if typeof(Attribute_2) ~= "Vector3" then 51 else 47
                            elseif dispatch < 48 then
                                dispatch = if not (1 < Attribute_2.Magnitude) then 49 else 48
                            else
                                Unit = Attribute_2.Unit
                                dispatch = if Unit then 50 else 49
                            end
                        elseif dispatch < 52 then
                            if dispatch < 50 then
                                Unit = Attribute_2
                                dispatch = 50
                            elseif dispatch < 51 then
                                MoveDirection_2 = Unit
                                dispatch = 51
                            else
                                v12 = os.clock()
                                dispatch = if not (2 < v12 - u404) then 57 else 52
                            end
                        elseif dispatch < 53 then
                            u404 = v12
                            success, err = pcall(u102.scale, Parent)
                            dispatch = if not success then 55 else 53
                        elseif dispatch < 54 then
                            dispatch = if type(err) ~= "number" then 55 else 54
                        else
                            v15 = err
                            dispatch = if v15 then 56 else 55
                        end
                    elseif dispatch < 60 then
                        if dispatch < 57 then
                            if dispatch < 56 then
                                v15 = 1
                                dispatch = 56
                            else
                                u461 = v15
                                dispatch = 57
                            end
                        elseif dispatch < 58 then
                            v11 = u461
                            v12 = Parent:GetAttribute("IKCaution") or 0
                            v13 = true
                            dispatch = if Parent:GetAttribute("IKCam") ~= "FPS" then 64 else 58
                        elseif dispatch < 59 then
                            dispatch = if not (0.1 < MoveDirection_2.Magnitude) then 64 else 59
                        else
                            LookVector = HumanoidRootPart.CFrame.LookVector
                            v15 = Vector3.new(LookVector.X, 0, LookVector.Z)
                            v16 = false
                            dispatch = if not (0.001 < v15.Magnitude) then 63 else 60
                        end
                    elseif dispatch < 63 then
                        if dispatch < 61 then
                            dispatch = if 0.6 < (MoveDirection_2.Unit:Dot(v15.Unit)) then 62 else 61
                        else
                            v16 = not (dispatch < 62)
                            dispatch = 63
                        end
                    elseif dispatch < 64 then
                        v13 = v16
                        dispatch = 64
                    elseif dispatch < 65 then
                        dispatch = if not u437 then 66 else 65
                    else
                        RunSpeed = 2.4
                        dispatch = 73
                    end
                elseif dispatch < 77 then
                    if dispatch < 71 then
                        dispatch = if dispatch < 68 then
                            if dispatch < 67 then
                                if not v2 then 72 else 67
                            else
                                if not v13 then 72 else 68
                        else
                            if dispatch < 69 then
                                if u577 then 72 else 69
                            else
                                if dispatch < 70 then
                                    if not (v12 < 0.5) then 72 else 70
                                else
                                    if u167 then 72 else 71
                    elseif dispatch < 74 then
                        if dispatch < 72 then
                            RunSpeed = u33.RunSpeed
                            dispatch = if RunSpeed then 73 else 72
                        elseif dispatch < 73 then
                            RunSpeed = u33.WalkSpeed
                            dispatch = 73
                        else
                            v14 = RunSpeed * (1 - 0.5 * v12)
                            dispatch = if not u577 then 76 else 74
                        end
                    elseif dispatch < 75 then
                        dispatch = if u437 then 76 else 75
                    elseif dispatch < 76 then
                        v14 = math.min(v14, u33.WalkSpeed * 0.8)
                        dispatch = 76
                    else
                        dispatch = if (Humanoid:GetState()) == Enum.HumanoidStateType.Climbing then
                            78
                        else
                            77
                    end
                elseif dispatch < 82 then
                    if dispatch < 79 then
                        v13 = not (dispatch < 78)
                        dispatch = 79
                    elseif dispatch < 80 then
                        dispatch = if not v13 then 91 else 80
                    elseif dispatch < 81 then
                        v14 = 2.4
                        v12 = os.clock()
                        dispatch = if not Climb then 92 else 81
                    else
                        dispatch = if not (0.1 < v12 - u767) then 92 else 82
                    end
                elseif dispatch < 85 then
                    if dispatch < 83 then
                        u767 = v12
                        u769 = Climb.face(HumanoidRootPart, u687, v11)
                        u768 = false
                        v2 = u769
                        dispatch = if not v2 then 87 else 83
                    elseif dispatch < 84 then
                        v2 = true
                        Y = HumanoidRootPart.AssemblyLinearVelocity.Y
                        dispatch = if v11 * 0.3 < Y then 87 else 84
                    else
                        dispatch = if 0.3 < (MoveDirection_2:Dot(u769)) then 86 else 85
                    end
                elseif dispatch < 86 then
                    v2 = false
                    dispatch = 87
                elseif dispatch < 87 then
                    v2 = true
                    dispatch = 87
                else
                    dispatch = if not v2 then 92 else 88
                end
            elseif dispatch < 138 then
                if dispatch < 110 then
                    if dispatch < 99 then
                        if dispatch < 93 then
                            if dispatch < 90 then
                                if not (dispatch < 89) then
                                    return
                                end

                                dispatch = if not tryMantle("ladder") then 90 else 89
                            elseif dispatch < 91 then
                                u768 = not Space.cast(HumanoidRootPart.Position + Vector3.new(0, v11 * 0.9, 0), u769 * 2.6 * v11, u687)
                                dispatch = 92
                            elseif dispatch < 92 then
                                u768 = false
                                dispatch = 92
                            else
                                IKHold = Parent:FindFirstChild("IKHold")
                                Value = IKHold
                                dispatch = if not Value then 94 else 93
                            end
                        elseif dispatch < 96 then
                            if dispatch < 94 then
                                Value = IKHold.Value
                                dispatch = 94
                            elseif dispatch < 95 then
                                dispatch = if not Value then 99 else 95
                            else
                                IKHold_2 = Parent:FindFirstChild("IKHold")
                                dispatch = if not IKHold_2 then 97 else 96
                            end
                        elseif dispatch < 97 then
                            Attribute_3 = IKHold_2:GetAttribute("Mass")
                            dispatch = if Attribute_3 then 98 else 97
                        elseif dispatch < 98 then
                            Attribute_3 = 1
                            dispatch = 98
                        else
                            v14 = math.min(v14, (math.max(10 - 1.5 * Attribute_3, 4)))
                            dispatch = 99
                        end
                    elseif dispatch < 104 then
                        if dispatch < 101 then
                            if dispatch < 100 then
                                Attribute_4 = Parent:GetAttribute("IKWalkTo")
                                dispatch = if typeof(Attribute_4) ~= "Vector3" then 104 else 100
                            else
                                v17 = Vector3.new(Attribute_4.X - HumanoidRootPart.Position.X, 0, Attribute_4.Z - HumanoidRootPart.Position.Z)
                                    / v11
                                dispatch = if not (0.05 < v17.Magnitude) then 102 else 101
                            end
                        elseif dispatch < 102 then
                            Unit_4 = v17.Unit
                            dispatch = if Unit_4 then 103 else 102
                        elseif dispatch < 103 then
                            Unit_4 = Vector3.new(0, 0, 0)
                            dispatch = 103
                        else
                            MoveDirection_2 = Unit_4
                            v14 = math.min(1 + v17.Magnitude * 4, u33.WalkSpeed)
                            dispatch = 107
                        end
                    elseif dispatch < 107 then
                        if dispatch < 105 then
                            dispatch = if Parent:GetAttribute("IKBusy") then 106 else 105
                        elseif dispatch < 106 then
                            dispatch = if not Parent:FindFirstChild("IKUse") then 107 else 106
                        else
                            v14 = 0
                            dispatch = 107
                        end
                    elseif dispatch < 108 then
                        dispatch = if u687.FilterDescendantsInstances[2] == Value then 112 else 108
                    elseif dispatch < 109 then
                        v17 = u687
                        dispatch = if not Value then 110 else 109
                    else
                        v3 = {Parent, Value}
                        dispatch = if v3 then 111 else 110
                    end
                elseif dispatch < 121 then
                    if dispatch < 115 then
                        if dispatch < 112 then
                            if dispatch < 111 then
                                v3 = {Parent}
                                dispatch = 111
                            else
                                v17.FilterDescendantsInstances = v3
                                dispatch = 112
                            end
                        elseif dispatch < 113 then
                            v16 = Collider
                            dispatch = if v16 then 114 else 113
                        elseif dispatch < 114 then
                            v16 = HumanoidRootPart
                            dispatch = 114
                        else
                            CollisionGroup = v16.CollisionGroup
                            dispatch = if u687.CollisionGroup == CollisionGroup then 116 else 115
                        end
                    elseif dispatch < 118 then
                        if dispatch < 116 then
                            u687.CollisionGroup = CollisionGroup
                            u439.CollisionGroup = CollisionGroup
                            dispatch = 116
                        elseif dispatch < 117 then
                            v16 = MoveDirection_2 * v14
                            dispatch = if not v13 then 121 else 117
                        else
                            dispatch = if not u768 then 121 else 118
                        end
                    elseif dispatch < 119 then
                        dispatch = if not u769 then 121 else 119
                    elseif dispatch < 120 then
                        dispatch = if not (0 < (v16:Dot(u769))) then 121 else 120
                    else
                        v16 = v16 - u769 * v16:Dot(u769)
                        dispatch = 121
                    end
                elseif dispatch < 126 then
                    if dispatch < 123 then
                        dispatch = if dispatch < 122 then
                            if not (0.01 < v16.Magnitude) then 127 else 122
                        else
                            if v13 then 127 else 123
                    elseif dispatch < 124 then
                        LookVector_2 = HumanoidRootPart.CFrame.LookVector
                        v10 = math.deg((math.acos((math.clamp(v16.Unit:Dot((Vector3.new(LookVector_2.X, 0, LookVector_2.Z)).Unit), -1, 1)))))
                        dispatch = if UserInputService.MouseBehavior
                            == Enum.MouseBehavior.LockCenter then
                            125
                        else
                            124
                    elseif dispatch < 125 then
                        dispatch = if not u167 then 126 else 125
                    else
                        v17 = math.clamp((v10 - 95) / 45, 0, 1)
                        v17 = v14 + (math.min(v14, 4.5) - v14) * v17
                        v16 = v16.Unit * math.min(v16.Magnitude, v17)
                        dispatch = 127
                    end
                elseif not (dispatch < 135) then
                    dispatch = if dispatch < 136 then
                        if not v3 then 143 else 136
                    else
                        if dispatch < 137 then if not Climb then 143 else 137 else if v13 then 142 else 138
                elseif dispatch < 127 then
                    v17 = math.clamp((v10 - 100) / 60, 0, 1)
                    v16 = v16 * (1 - v17 * 0.7 * v17 * (3 - v17 * 2))
                    dispatch = 127
                elseif dispatch < 128 then
                    dispatch = if not (0.01 < v16.Magnitude) then 149 else 128
                else
                    Unit_8 = v16.Unit
                    v3 = nil
                    v4 = u682
                    v5 = nil
                    v6 = nil
                    local dispatchExit = nil
                    v1 = a1

                    for i8, i9 in v4, v5, v6 do
                        local dispatch2 = 129

                        while true do
                            if dispatch2 < 131 then
                                if dispatch2 < 130 then
                                    v9 = Space.cast(HumanoidRootPart.Position + Vector3.new(0, i9 * v11, 0), Unit_8 * 4 * v11, u687)

                                    if not v9 then
                                        break
                                    else
                                        dispatch2 = 130
                                    end
                                elseif not ((math.abs(v9.Normal.Y)) < 0.5) then
                                    break
                                else
                                    dispatch2 = 131
                                end
                            elseif dispatch2 < 132 then
                                dispatch2 = if not v3 then 133 else 132
                            else
                                if not (dispatch2 < 133) then
                                    v3 = v9
                                    break
                                end

                                if not (v9.Distance < v3.Distance) then
                                    break
                                else
                                    dispatch2 = 133
                                end
                            end
                        end

                        if dispatchExit then
                            break
                        end
                    end

                    dispatch = 135
                end
            elseif dispatch < 163 then
                if dispatch < 149 then
                    if dispatch < 143 then
                        if dispatch < 140 then
                            if dispatch < 139 then
                                v5 = os.clock()
                                dispatch = if 0.15 < v5 - u693 then 140 else 139
                            else
                                dispatch = if not ((Unit_8:Dot(u694)) < 0.95) then 141 else 140
                            end
                        elseif dispatch < 141 then
                            u693 = v5
                            u694 = Unit_8
                            u692 = Climb.ahead(HumanoidRootPart, Unit_8, u687, v11)
                            dispatch = 141
                        elseif dispatch < 142 then
                            dispatch = if not u692 then 143 else 142
                        else
                            v3 = nil
                            dispatch = 143
                        end
                    elseif dispatch < 146 then
                        if dispatch < 144 then
                            dispatch = if not v3 then 149 else 144
                        elseif dispatch < 145 then
                            Unit_9 = Vector3.new(v3.Normal.X, 0, v3.Normal.Z).Unit
                            v5 = -v16:Dot(Unit_9)
                            dispatch = if not (v5 > 0) then 149 else 145
                        else
                            v6 = v3.Distance / v11 * math.abs((Unit_8:Dot(Unit_9)))
                            dispatch = if not Collider then 147 else 146
                        end
                    elseif dispatch < 147 then
                        v7 = Collider.Size.Y / 2 / v11
                        dispatch = if v7 then 148 else 147
                    elseif dispatch < 148 then
                        v7 = 0.7
                        dispatch = 148
                    else
                        v8 = 1 - math.clamp((v6 - v7 - 0.08) / 1.1199999999999999, 0, 1)
                        v16 = v16 + Unit_9 * v5 * v8 * v8 * (3 - v8 * 2)
                        dispatch = 149
                    end
                elseif dispatch < 157 then
                    if dispatch < 151 then
                        if dispatch < 150 then
                            v17 = 0
                            dispatch = if not (0.01 < v16.Magnitude) then 159 else 150
                        else
                            dispatch = if Humanoid.FloorMaterial == Enum.Material.Air then
                                159
                            else
                                151
                        end
                    elseif dispatch < 152 then
                        dispatch = if v13 then 159 else 152
                    elseif dispatch < 156 then
                        Unit_10 = v16.Unit
                        v4 = nil
                        v5 = Humanoid.HipHeight + HumanoidRootPart.Size.Y / 2 + v11 * 2.5
                        v6 = u677
                        v7 = nil
                        v8 = nil
                        local dispatchExit2 = nil

                        for i10, i11 in v6, v7, v8 do
                            local dispatch3 = 153

                            while true do
                                if not (dispatch3 < 154) then
                                    v4 = i11
                                    dispatchExit2 = 156
                                    break
                                end

                                if Space.cast(HumanoidRootPart.Position + Unit_10 * i11 * v11, Vector3.new(0, -v5, 0), u687) then
                                    break
                                else
                                    dispatch3 = 154
                                end
                            end

                            if dispatchExit2 then
                                break
                            end
                        end

                        if not dispatchExit2 then end

                        dispatch = 156
                    else
                        dispatch = if not v4 then 158 else 157
                    end
                elseif dispatch < 160 then
                    if dispatch < 158 then
                        u681 = u681 + v1
                        v5 = math.clamp((u681 - 1.4) / 0.5, 0, 1)
                        v17 = (1
                            - math.clamp((v4 - u677[1]) / (u677[#u677] - u677[1]), 0, 1))
                            * (1 - v5 * v5 * (3 - v5 * 2))
                        v16 = v16 - Unit_10 * v16:Dot(Unit_10) * v17
                    else
                        if dispatch < 159 then end

                        u681 = 0
                    end

                    dispatch = 160
                elseif dispatch < 161 then
                    v13 = math.floor(v17 * 20 + 0.5) / 20
                    dispatch = if Parent:GetAttribute("IKEdgeResist") == v13 then 162 else 161
                elseif dispatch < 162 then
                    Parent:SetAttribute("IKEdgeResist", v13)

                    dispatch = 162
                else
                    Magnitude_3 = v16.Magnitude
                    dispatch = if not (0.15 * v14 < Magnitude_3) then 164 else 163
                end
            elseif dispatch < 174 then
                if dispatch < 168 then
                    if dispatch < 165 then
                        if dispatch < 164 then
                            Unit_11 = v16.Unit
                            dispatch = if Unit_11 then 165 else 164
                        else
                            Unit_11 = nil
                            dispatch = 165
                        end
                    elseif dispatch < 166 then
                        u676 = Unit_11
                        v17 = v16 / v14
                        dispatch = if not (0.001
                            < (v17 - (u675 or Vector3.new(1, 1, 1))).Magnitude) then
                            167
                        else
                            166
                    elseif dispatch < 167 then
                        u675 = v17
                        Parent:SetAttribute("IKIntent", v17)

                        dispatch = 167
                    else
                        Magnitude_4 = u672.Magnitude
                        dispatch = if not (0.01 < v16.Magnitude) then 169 else 168
                    end
                elseif dispatch < 171 then
                    if dispatch < 169 then
                        u718 = nil
                        u719 = 0
                        dispatch = 172
                    elseif dispatch < 170 then
                        dispatch = if u718 then 171 else 170
                    else
                        u718 = Magnitude_4
                        u719 = 0
                        dispatch = 172
                    end
                elseif dispatch < 172 then
                    u719 = u719 + v1
                    dispatch = 172
                else
                    dispatch = if dispatch < 173 then
                        if not (Magnitude_4 <= v16.Magnitude) then 176 else 173
                    else
                        if not (Magnitude_4 < u33.WalkSpeed) then 175 else 174
                end
            elseif dispatch < 180 then
                if dispatch < 177 then
                    v3 = if dispatch < 175 then
                        math.max(u33.WalkSpeed / 0.2, 8)
                    else
                        if dispatch < 176 then
                            math.max((v16 - u672).Magnitude / 0.4, 2.5)
                        else
                            u33.decelRate(Magnitude_4, u718, u719)
                    dispatch = 177
                elseif dispatch < 178 then
                    v17 = v16 - u672
                    v14 = v3 * v1
                    dispatch = if not (v14 < v17.Magnitude) then 179 else 178
                elseif dispatch < 179 then
                    v17 = v17.Unit * v14
                    dispatch = 179
                else
                    u672 = u672 + v17
                    dispatch = if not (u672.Magnitude < 0.05) then 182 else 180
                end
            elseif dispatch < 183 then
                if dispatch < 181 then
                    dispatch = if not (v16.Magnitude < 0.01) then 182 else 181
                elseif dispatch < 182 then
                    u672 = Vector3.new(0, 0, 0)
                    dispatch = 182
                else
                    Humanoid.WalkSpeed = u672.Magnitude * v11
                    dispatch = if not (0.001 < u672.Magnitude) then 184 else 183
                end
            elseif dispatch < 184 then
                Unit_12 = u672.Unit
                dispatch = if Unit_12 then 185 else 184
            else
                if not (dispatch < 185) then
                    Humanoid:Move(Unit_12, false)

                    u674 = Humanoid.MoveDirection

                    return
                end

                Unit_12 = Vector3.new(0, 0, 0)
                dispatch = 185
            end
        end
    end
)

RunService:BindToRenderStep(
    "IKTurn",
    Enum.RenderPriority.Input.Value + 1,
    function(a1)
        -- Line: 1113
        -- upvalues: Parent (val), UserInputService (val), u94 (val), Humanoid (val), u676 (ref), HumanoidRootPart (val)
        -- upvalues: u404 (ref), u102 (val), u461 (ref), u33 (val), u167 (ref), Climb (val), u687 (val)
        local v1, v2
        local Attribute = Parent:GetAttribute("IKCam")

        if UserInputService.MouseBehavior == Enum.MouseBehavior.LockCenter and not Attribute then
            return
        end

        if u94 and u94.busy(Parent) then
            return
        end

        Humanoid.AutoRotate = false
        local v3 = u676 or Vector3.new(0, 0, 0)
        local Attribute_2 = Parent:GetAttribute("IKFace")

        if typeof(Attribute_2) == "Vector3" then
            v1 = Vector3.new(Attribute_2.X - HumanoidRootPart.Position.X, 0, Attribute_2.Z - HumanoidRootPart.Position.Z)
            v3 = 0.05 < v1.Magnitude and v1.Unit or v3
        end

        local CurrentCamera = workspace.CurrentCamera
        local AssemblyLinearVelocity = HumanoidRootPart.AssemblyLinearVelocity
        local v4 = os.clock()

        if 2 < v4 - u404 then
            u404 = v4
            local success, err = pcall(u102.scale, Parent)
            u461 = success and not (type(err) ~= "number") and err or 1
        end

        v1 = AssemblyLinearVelocity / u461
        v1 = math.clamp((Vector3.new(v1.X, 0, v1.Z).Magnitude - u33.WalkSpeed) / (u33.RunSpeed - u33.WalkSpeed), 0, 1)
        local v5 = u167

        if not v5 then
            v5 = true

            if Attribute ~= "FPS" then
                v5 = false

                if Attribute == "TPS" then
                    v5 = not (u676 and v1 > 0.3)
                end
            end
        end

        if v5 and CurrentCamera then
            local Attribute_3 = Parent:GetAttribute("IKTestAimDir")
            local LookVector = not (typeof(Attribute_3) ~= "Vector3") and Attribute_3
                or CurrentCamera.CFrame.LookVector
            v2 = Vector3.new(LookVector.X, 0, LookVector.Z)
            v3 = 0.05 < v2.Magnitude and v2.Unit or v3
        end

        local v6 = Climb and (Humanoid:GetState()) == Enum.HumanoidStateType.Climbing

        if v6 then
            local face = Climb.face
            local v7 = os.clock()

            if 2 < v7 - u404 then
                u404 = v7
                local success_2, err_2 = pcall(u102.scale, Parent)
                u461 = success_2 and not (type(err_2) ~= "number") and err_2 or 1
            end

            v3 = face(HumanoidRootPart, u687, u461) or Vector3.new(0, 0, 0)
        end

        if not (v3.Magnitude < 0.1) and not Humanoid.Sit and not Humanoid.PlatformStand then
            local AssemblyRootPart = HumanoidRootPart.AssemblyRootPart
            v2 = false

            if Humanoid.SeatPart == nil then
                v2 = false

                if AssemblyRootPart ~= nil then
                    v2 = not AssemblyRootPart:IsDescendantOf(Parent)
                end
            end

            if not v2 then
                local LookVector_2 = HumanoidRootPart.CFrame.LookVector
                v4 = math.atan2(-LookVector_2.X, -LookVector_2.Z)
                v3 = (math.atan2(-v3.X, -v3.Z) - v4 + 3.141592653589793)
                    % 6.283185307179586
                    - 3.141592653589793
                v2 = v1 * -2.094395102393195 + 5.759586531581287
                v1 = 9

                if u167 or v5 and Attribute then
                    v2 = 9.42477796076938
                    v1 = 14.4
                end

                v5 = math.clamp(v3 * (1 - math.exp(-v1 * a1)), -v2 * a1, v2 * a1)

                if Attribute == "FPS" and not v6 then
                    v5 = v3
                end

                HumanoidRootPart.CFrame = (CFrame.new(HumanoidRootPart.Position))
                    * CFrame.Angles(0, v4 + v5, 0)
            end
        end
    end
)

Humanoid:SetStateEnabled(Enum.HumanoidStateType.Jumping, false)

local u910 = false

local function onJump()
    -- Line: 1166
    -- upvalues: u53 (ref), u54 (ref), u910 (ref), Humanoid (val), HumanoidRootPart (val), Parent (val), u94 (val)
    -- upvalues: tryMantle (val), u574 (val), u575 (ref), u579 (ref), u33 (val), u404 (ref), u102 (val), u461 (ref)
    if u53 then
        u54 = true
        return
    end

    if not u910 and not (Humanoid.Health <= 0) then
        local AssemblyRootPart = HumanoidRootPart.AssemblyRootPart
        local v1 = false

        if Humanoid.SeatPart == nil then
            v1 = false

            if AssemblyRootPart ~= nil then
                v1 = not AssemblyRootPart:IsDescendantOf(Parent)
            end
        end

        if not v1 then
            if u94 and u94.busy(Parent) then
                return
            end

            if Humanoid.Sit then
                Humanoid.Sit = false
                return
            end

            if (Humanoid:GetState()) == Enum.HumanoidStateType.Climbing then
                if tryMantle("ladder") then
                    return
                end

                Humanoid:SetStateEnabled(Enum.HumanoidStateType.Jumping, true)
                Humanoid:ChangeState(Enum.HumanoidStateType.Jumping)

                task.delay(
                    0.15,
                    function() -- Line: 1187; upvalues: Humanoid (upval)
                        Humanoid:SetStateEnabled(Enum.HumanoidStateType.Jumping, false)
                    end
                )

                return
            end

            local State_2 = Humanoid:GetState()

            if Humanoid.FloorMaterial ~= Enum.Material.Air
                and State_2 ~= Enum.HumanoidStateType.Freefall
                and State_2 ~= Enum.HumanoidStateType.Jumping
                and State_2 ~= Enum.HumanoidStateType.Seated then
                if tryMantle("ground") then
                    return
                end

                u910 = true

                if u574 then
                    u575 = (math.max(u575 - 0.05, 0))
                    u579 = 0
                end

                local AssemblyLinearVelocity = HumanoidRootPart.AssemblyLinearVelocity
                local Magnitude = Vector3.new(AssemblyLinearVelocity.X, 0, AssemblyLinearVelocity.Z).Magnitude
                local v2 = u33.WalkSpeed * 2
                local v3 = os.clock()

                if 2 < v3 - u404 then
                    u404 = v3
                    local success, err = pcall(u102.scale, Parent)
                    u461 = success and not (type(err) ~= "number") and err or 1
                end

                local v4 = if not (v2 * u461 < Magnitude) then 0.24 else 0.13
                Parent:SetAttribute("IKJumpPrep", v4)

                task.delay(
                    v4,
                    function() -- Line: 1211; upvalues: Parent (upval), Humanoid (upval), u910 (upval)
                        Parent:SetAttribute("IKJumpPrep", nil)

                        if Humanoid.Parent
                            and 0 < Humanoid.Health
                            and Humanoid.FloorMaterial ~= Enum.Material.Air then
                            Humanoid:SetStateEnabled(Enum.HumanoidStateType.Jumping, true)
                            Humanoid:ChangeState(Enum.HumanoidStateType.Jumping)
                            task.wait(0.15)
                            Humanoid:SetStateEnabled(Enum.HumanoidStateType.Jumping, false)
                        end

                        u910 = false
                    end
                )

                return
            end

            if State_2 ~= Enum.HumanoidStateType.Seated then
                tryMantle("air")
            end
        end
    end
end

UserInputService.JumpRequest:Connect(onJump)

RunService.Heartbeat:Connect(function() -- Line: 1223; upvalues: Parent (val), onJump (val)
    if Parent:GetAttribute("IKTestSpace") then
        Parent:SetAttribute("IKTestSpace", nil)
        onJump()
    end
end)