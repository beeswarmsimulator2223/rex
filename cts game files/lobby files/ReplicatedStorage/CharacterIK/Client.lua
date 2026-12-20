-- Script path: game:GetService("ReplicatedStorage").CharacterIK.Client
-- Decompile time: 15.73 ms

local Players = game:GetService("Players")
local RunService = game:GetService("RunService")
local CollectionService = game:GetService("CollectionService")
local Workspace = game:GetService("Workspace")
local Parent = script.Parent
local Locomotion = require(Parent:WaitForChild("Locomotion"))
local Hatch = Parent:FindFirstChild("Hatch")
local u35 = Hatch

if u35 then
    u35 = require(Hatch)
end

local u43 = require(Parent:WaitForChild("Rig"))
local Rep = require(Parent:WaitForChild("Rep"))
local Net = require(Parent:WaitForChild("Net"))
local Gun = Parent:FindFirstChild("Gun")

if Gun then
    task.spawn(function() -- Line: 23; upvalues: Gun (val)
        require(Gun).client()
    end)
end

local Launcher = Parent:FindFirstChild("Launcher")

if Launcher then
    task.spawn(function() -- Line: 30; upvalues: Launcher (val)
        require(Launcher).client()
    end)
end

local Shooter = Parent:FindFirstChild("Shooter")

if Shooter then
    task.spawn(function() -- Line: 38; upvalues: Shooter (val)
        require(Shooter).client()
    end)
end

local Selector = Parent:FindFirstChild("Selector")

if Selector then
    task.spawn(function() -- Line: 45; upvalues: Selector (val), Parent (val)
        require(Selector).start(Parent)
    end)
end

local LocalPlayer = Players.LocalPlayer
local u93 = {}
local u94 = {}
local u98 = setmetatable(
    {},
    {__mode = "k"}
)

;(game:GetService("UserInputService")).InputBegan:Connect(function(a1, a2) -- Line: 57; upvalues: Workspace (val)
    if not a2 and a1.KeyCode == Enum.KeyCode.F3 then
        local Attribute = Workspace:GetAttribute("IKDebug") or Workspace:GetAttribute("IKTrace")
        local v1 = not Attribute

        Workspace:SetAttribute("IKDebug", v1)
        Workspace:SetAttribute("IKTrace", v1)

        local v2 = if not v1 then "OFF" else "ON (F3 to stop)"
        print("[CharacterIK] debug " .. v2)
    end
end)

local u114 = {{400, 0.125}, {220, 0.06666666666666667}, {120, 0.03333333333333333}}

local function untrack(a1) -- Line: 74; upvalues: u93 (val)
    local v1 = u93[a1]

    if v1 then
        u93[a1] = nil
        pcall(v1.loco.destroy, v1.loco)
    end
end

local function track(a1)
    -- Line: 82
    -- upvalues: u93 (val), CollectionService (val), u43 (val), Workspace (val), Locomotion (val), LocalPlayer (val)
    -- upvalues: u98 (val), Rep (val)
    if not u93[a1] and a1:IsA("Model") then
        if not a1:GetAttribute("CharacterIK") and not CollectionService:HasTag(a1, "CharacterIK") then
            return
        end

        local HumanoidRootPart = a1:WaitForChild("HumanoidRootPart", 10)

        if HumanoidRootPart
            and HumanoidRootPart:WaitForChild((u43.get(a1)).Root, 10)
            and not u93[a1] then
            local v1 = Workspace

            if a1:IsDescendantOf(v1) then
                local err, success
                local Humanoid = a1:FindFirstChildOfClass("Humanoid")
                v1 = nil

                for i = 1, 20 do
                    success, err = pcall(Locomotion.new, a1, HumanoidRootPart, Humanoid)
                    v1 = err

                    if success or u93[a1] or not a1:IsDescendantOf(Workspace) then
                        break
                    end

                    task.wait(0.25)
                end

                if true then
                    if not u93[a1] and a1:IsDescendantOf(Workspace) then
                        warn("[CharacterIK] couldn't animate " .. (a1:GetFullName()) .. ": " .. tostring(v1))
                    end

                    return
                end

                if not u93[a1] and a1:IsDescendantOf(Workspace) then
                    v1.isLocal = a1 == LocalPlayer.Character
                    u93[a1] = {clock = 0, loco = v1}
                    local v2 = u98[a1]

                    if v2 then
                        u98[a1] = nil
                        pcall(Rep.apply, v1, v2)
                    end

                    a1.AncestryChanged:Connect(function()
                        -- Line: 121
                        -- upvalues: a1 (val), Workspace (upval), u93 (upval)
                        if not a1:IsDescendantOf(Workspace) then
                            local v1 = u93[a1]

                            if v1 then
                                u93[a1] = nil
                                pcall(v1.loco.destroy, v1.loco)
                            end
                        end
                    end)

                    if Humanoid then
                        Humanoid.Died:Connect(function() -- Line: 127; upvalues: a1 (val), u93 (upval)
                            local v1 = u93[a1]

                            if v1 then
                                u93[a1] = nil
                                pcall(v1.loco.destroy, v1.loco)
                            end
                        end)
                    end

                    return
                end

                pcall(v1.destroy, v1)
            end
        end
    end
end

local function noDefaultAnimate(a1, a2) -- Line: 135
    if a2.Parent == a1 and a2:IsA("LocalScript") and #a2:GetChildren() > 0 then
        a2:Destroy()

        local Humanoid = a1:FindFirstChildOfClass("Humanoid")
        local Animator = Humanoid and Humanoid:FindFirstChildOfClass("Animator")

        if Animator then
            for i, j in Animator:GetPlayingAnimationTracks() do
                j:Stop(0)
            end
        end
    end
end

local function controls(a1) -- Line: 147; upvalues: CollectionService (val), noDefaultAnimate (val), Parent (val)
    if not a1:GetAttribute("CharacterIK") and not CollectionService:HasTag(a1, "CharacterIK") then
        return
    end

    local Animate = a1:FindFirstChild("Animate")

    if not Animate then
        local u24 = a1.ChildAdded:Connect(function(a1_2) -- Line: 156; upvalues: noDefaultAnimate (upval), a1 (val)
            if a1_2.Name == "Animate" then
                task.delay(0.1, noDefaultAnimate, a1, a1_2)
            end
        end)
        task.delay(
            10,
            function() -- Line: 161; upvalues: u24 (val)
                u24:Disconnect()
            end
        )
    else
        noDefaultAnimate(a1, Animate)
    end

    local Input = Parent:FindFirstChild("Input")

    if Input and not a1:FindFirstChild("IKInput") then
        local v1 = Input:Clone()
        v1.Name = "IKInput"
        local ObjectValue = Instance.new("ObjectValue")
        ObjectValue.Name = "Package"
        ObjectValue.Value = Parent
        ObjectValue.Parent = v1
        v1.Enabled = true
        v1.Parent = a1
    end
end

LocalPlayer.CharacterAdded:Connect(controls)

if LocalPlayer.Character then
    task.spawn(controls, LocalPlayer.Character)
end

Players.PlayerAdded:Connect(function(a1) -- Line: 182; upvalues: track (val)
    a1.CharacterAdded:Connect(function(a1) -- Line: 183; upvalues: track (upval)
        task.spawn(track, a1)
    end)

    if a1.Character then
        task.spawn(track, a1.Character)
    end
end)

for i, j in Players:GetPlayers() do
    j.CharacterAdded:Connect(function(a1) -- Line: 183; upvalues: track (val)
        task.spawn(track, a1)
    end)

    if j.Character then
        task.spawn(track, j.Character)
    end
end

;(CollectionService:GetInstanceAddedSignal("CharacterIK")):Connect(function(a1) -- Line: 194; upvalues: track (val)
    task.spawn(track, a1)
end)

for k, n in CollectionService:GetTagged("CharacterIK") do
    task.spawn(track, n)
end

local function received(a1, a2) -- Line: 203; upvalues: LocalPlayer (val), Rep (val), u93 (val), u98 (val)
    if type(a1) == "table" and type(a2) == "table" then
        local Character, err, success, v1, v2
        local v3 = nil
        local v4 = nil

        for i, j in a1, v3, v4 do
            v2 = a2[i]
            Character = if typeof(j) ~= "Instance" then
                nil
            else
                j:IsA("Player") and j.Character or j:IsA("Model") and j or nil

            if Character and Character ~= LocalPlayer.Character and typeof(v2) == "buffer" then
                success, err = pcall(Rep.decode, v2)

                if success then
                    v1 = u93[Character]

                    if not v1 then
                        u98[Character] = err
                    else
                        pcall(Rep.apply, v1.loco, err)
                    end
                end
            end
        end
    end
end

task.spawn(function() -- Line: 223; upvalues: Parent (val), received (val)
    local Remotes = Parent:WaitForChild("Remotes", 30)
    local IKState = Remotes and Remotes:WaitForChild("IKState", 30)

    if IKState then
        IKState.OnClientEvent:Connect(received)
    end
end)

RunService:BindToRenderStep(
    "CharacterIK",
    Enum.RenderPriority.Camera.Value - 10,
    function(a1)
        -- Line: 233
        -- upvalues: u35 (val), Workspace (val), LocalPlayer (val), u93 (val), u43 (val), Locomotion (val), u114 (val)
        -- upvalues: u94 (val), Net (val), Rep (val)
        local IKState, Magnitude, ViewportSize, X, Y, clock, err, err_2, err_3, isLocal, loco, rig, scale, stance,
            success, success_3, success_4, v1, v2, v3, v4, v5

        if u35 then
            u35.step()
        end

        local CurrentCamera = Workspace.CurrentCamera
        local Position = CurrentCamera and CurrentCamera.CFrame.Position
        local v6 = nil
        local v7 = nil

        for i, j in u93, v6, v7 do
            loco = j.loco
            v2 = os.clock()

            if 2 < v2 - (j.sizedAt or 0) then
                j.sizedAt = v2
                scale = u43.scale
                rig = loco.rig
                success, err = pcall(scale, i, rig)

                if success and type(err) == "number" then
                    v5 = math.abs(err - loco.k)

                    if 0.01 * loco.k < v5 then
                        v5 = Locomotion.new(i, loco.root, loco.humanoid, err)
                        v5.isLocal = loco.isLocal

                        pcall(loco.destroy, loco)

                        loco = v5
                        j.loco = v5
                    end
                end
            end

            if loco.root.Parent then
                loco.isLocal = i == LocalPlayer.Character
                Magnitude = Position and (loco.root.Position - Position).Magnitude or 0
                stance = loco.stance
                isLocal = true

                if not (Magnitude < 90) then
                    isLocal = loco.isLocal
                end

                stance.probes = isLocal
                v3 = 0
                v4 = u114

                for k2, n in v4 do
                    if n[1] < Magnitude then
                        v3 = n[2]
                        break
                    end
                end

                if not loco.isLocal and CurrentCamera and Magnitude > 12 then
                    v4 = CurrentCamera:WorldToViewportPoint(loco.root.Position)
                    ViewportSize = CurrentCamera.ViewportSize

                    if v4.Z < -4 or v4.X < -300 or v4.Y < -300 then
                        v3 = math.max(v3, 0.125)
                    else
                        X = v4.X

                        if ViewportSize.X + 300 < X then
                            v3 = math.max(v3, 0.125)
                        else
                            Y = v4.Y

                            if ViewportSize.Y + 300 < Y then
                                v3 = math.max(v3, 0.125)
                            end
                        end
                    end
                end

                j.clock = j.clock + v1

                if loco.isLocal or v3 <= j.clock then
                    clock = j.clock
                    j.clock = 0
                    success_3, err_2 = pcall(loco.update, loco, clock)

                    if not success_3 and not u94[i] then
                        u94[i] = true
                        warn("[CharacterIK] " .. (i:GetFullName()) .. ": " .. tostring(err_2))
                    end
                end

                if loco.isLocal then
                    IKState = Net.get("IKState")

                    if IKState then
                        success_4, err_3 = pcall(Rep.send, loco, IKState, (os.clock()))

                        if not success_4 and not u94.rep then
                            u94.rep = true
                            warn("[CharacterIK] sharing: " .. tostring(err_3))
                        end
                    end
                end
            end
        end
    end
)