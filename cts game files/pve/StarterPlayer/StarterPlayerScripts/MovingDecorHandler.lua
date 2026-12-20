-- Script path: game:GetService("StarterPlayer").StarterPlayerScripts.MovingDecorHandler
-- Decompile time: 34.95 ms

local v1

repeat
    task.wait()
until shared.GlobalShadows

repeat
    task.wait()
until shared.TankDetailShadows

repeat
    task.wait()
until shared.MapLights

repeat
    task.wait()
until shared.GunfireLights

repeat
    task.wait()
until shared.ImpactLight

repeat
    task.wait()
until shared.DeathLight

repeat
    task.wait()
until shared.DeathShadow

repeat
    task.wait()
until shared.GunfireParticles

local RunService = game:GetService("RunService")
local Vehicles = workspace:WaitForChild("Vehicles")

local function restoreLayout(a1) -- Line: 19
    local Attribute = a1:GetAttribute("OriginalOffset")

    if typeof(Attribute) ~= "CFrame" then
        return
    end

    local v1 = os.clock()

    while a1:GetAttribute("DecorRestStored") ~= true do
        if a1.Parent and not (2 < os.clock() - v1) then
            task.wait()
            continue
        end

        return
    end

    local Parent = a1.Parent and a1.Parent:FindFirstChild("Turret")
    local FollowHz = Parent and Parent:FindFirstChild("FollowHz")

    if FollowHz and FollowHz:IsA("BasePart") then
        local v2
        v1 = FollowHz.CFrame * Attribute
        local v3 = {}
        local v4 = {}

        for i, j in a1:GetDescendants() do
            v2 = j:GetAttribute("DecorRest")

            if typeof(v2) == "CFrame" then
                if j:IsA("BasePart") then
                    v3[#v3 + 1] = j
                    v4[#v4 + 1] = v1 * v2
                elseif j:IsA("Model") and not j.PrimaryPart then
                    j.WorldPivot = v1 * v2
                end
            end
        end

        if not a1.PrimaryPart then
            a1.WorldPivot = v1
        end

        workspace:BulkMoveTo(v3, v4, Enum.BulkMoveMode.FireCFrameChanged)
    end
end

local u43 = {}

local function arrived(a1) -- Line: 65
    local Attribute = a1:GetAttribute("DecorCount")

    if type(Attribute) == "number" and not (#a1:GetDescendants() < Attribute) then
        local Parent = a1.Parent and a1.Parent:FindFirstChild("Turret")
        local v1 = false

        if Parent ~= nil then
            v1 = Parent:FindFirstChild("FollowHz") ~= nil
        end

        return v1
    end

    return false
end

local function start(a1, a2) -- Line: 74; upvalues: u43 (val), arrived (val), restoreLayout (val)
    if u43[a1] then
        return
    end

    u43[a1] = true
    task.spawn(function()
        -- Line: 79
        -- upvalues: a1 (val), arrived (upval), u43 (upval), a2 (val), restoreLayout (upval)
        local Parent = a1.Parent

        if Parent and Parent:IsA("Model") then
            if typeof((Parent:GetAttribute("OriginalOffset"))) == "CFrame" then
                local v1
                local v2 = os.clock()

                while not arrived(Parent) do
                    v1 = os.clock() - v2

                    if not Parent:IsDescendantOf(workspace) then
                        u43[a1] = nil
                        return
                    end

                    if Parent:GetAttribute("DecorCount") == nil and v1 > 2 then
                        if a2 then
                            break
                        end

                        u43[a1] = nil

                        return
                    end

                    if v1 > 15 then
                        break
                    end

                    task.wait()
                end
            end

            restoreLayout(Parent)

            if not Parent:IsDescendantOf(workspace) then
                u43[a1] = nil
                return
            end
        end

        require(a1)
    end)
end

;(game.ReplicatedStorage:WaitForChild("LocalDecor")).OnClientEvent:Connect(function(a1)
    -- Line: 114
    -- upvalues: u43 (val), arrived (val), restoreLayout (val)
    if typeof(a1) == "Instance" and a1:IsA("ModuleScript") then
        if u43[a1] then
            return
        end

        u43[a1] = true
        local spawn = task.spawn
        local u13 = true

        spawn(function()
            -- Line: 79
            -- upvalues: a1 (val), arrived (upval), u43 (upval), u13 (val), restoreLayout (upval)
            local Parent = a1.Parent

            if Parent and Parent:IsA("Model") then
                if typeof((Parent:GetAttribute("OriginalOffset"))) == "CFrame" then
                    local v1
                    local v2 = os.clock()

                    while not arrived(Parent) do
                        v1 = os.clock() - v2

                        if not Parent:IsDescendantOf(workspace) then
                            u43[a1] = nil
                            return
                        end

                        if Parent:GetAttribute("DecorCount") == nil and v1 > 2 then
                            if u13 then
                                break
                            end

                            u43[a1] = nil

                            return
                        end

                        if v1 > 15 then
                            break
                        end

                        task.wait()
                    end
                end

                restoreLayout(Parent)

                if not Parent:IsDescendantOf(workspace) then
                    u43[a1] = nil
                    return
                end
            end

            require(a1)
        end)
    end
end)

local u57 = {Launcher = true, Vt = true}
local u58 = {}

local function isMovingDecor(a1) -- Line: 137
    return a1:IsA("Model") and typeof((a1:GetAttribute("OriginalOffset"))) == "CFrame"
end

local function unpin(a1) -- Line: 141; upvalues: u58 (val)
    local v1 = u58[a1]

    if not v1 then
        return
    end

    u58[a1] = nil

    for i, j in v1.conns do
        j:Disconnect()
    end
end

local function readLayout(a1) -- Line: 154; upvalues: u57 (val)
    local Attribute, Attribute_2, v1
    local decor = a1.decor
    local v2 = {}

    for i, j in decor:GetChildren() do
        if j:IsA("Model") and u57[j.Name] then
            Attribute_2 = j:GetAttribute("DecorRest")

            if typeof(Attribute_2) == "CFrame" then
                v2[j] = Attribute_2
            end
        end
    end

    local v3 = {}
    local v4 = a1

    for k, n in decor:GetDescendants() do
        if n:IsA("BasePart") then
            Attribute = n:GetAttribute("DecorRest")

            if typeof(Attribute) == "CFrame" then
                v1 = nil

                for m, i5 in v2 do
                    if n:IsDescendantOf(m) then
                        v1 = m
                        Attribute = i5:Inverse() * Attribute
                        break
                    end
                end

                v3[#v3 + 1] = {part = n, rest = Attribute, tilt = v1}
            end
        end
    end

    v4.tilts = v2
    v4.parts = v3
    v4.dirty = false
    v4.lastRef = nil
end

local function pin(a1)
    -- Line: 188
    -- upvalues: u58 (val), Vehicles (val), u43 (val), arrived (val), restoreLayout (val)
    if not u58[a1] and a1:IsDescendantOf(Vehicles) then
        local u7 = {
            dirty = true,
            hz = 0,
            vt = 0,
            seen = 0,
            decor = a1,
        }
        u7.offsetCF = a1:GetAttribute("OriginalOffset")
        u7.tilts = {}
        u7.parts = {}
        u7.moveParts = {}
        u7.moveCFs = {}
        u7.conns = {
            a1.DescendantAdded:Connect(function(a1_2)
                -- Line: 206
                -- upvalues: u7 (val), a1 (val), u43 (upval), arrived (upval), restoreLayout (upval)
                u7.dirty = true

                if a1_2:IsA("ModuleScript") and a1_2.Parent == a1 then
                    if u43[a1_2] then
                        return
                    end

                    u43[a1_2] = true
                    local spawn = task.spawn
                    local u14 = nil

                    spawn(function()
                        -- Line: 79
                        -- upvalues: a1_2 (val), arrived (upval), u43 (upval), u14 (val), restoreLayout (upval)
                        local Parent = a1_2.Parent

                        if Parent and Parent:IsA("Model") then
                            if typeof((Parent:GetAttribute("OriginalOffset"))) == "CFrame" then
                                local v1
                                local v2 = os.clock()

                                while not arrived(Parent) do
                                    v1 = os.clock() - v2

                                    if not Parent:IsDescendantOf(workspace) then
                                        u43[a1_2] = nil
                                        return
                                    end

                                    if Parent:GetAttribute("DecorCount") == nil and v1 > 2 then
                                        if u14 then
                                            break
                                        end

                                        u43[a1_2] = nil

                                        return
                                    end

                                    if v1 > 15 then
                                        break
                                    end

                                    task.wait()
                                end
                            end

                            restoreLayout(Parent)

                            if not Parent:IsDescendantOf(workspace) then
                                u43[a1_2] = nil
                                return
                            end
                        end

                        require(a1_2)
                    end)
                end
            end),
            a1.DescendantRemoving:Connect(function() -- Line: 212; upvalues: u7 (val)
                u7.dirty = true
            end),
            ((a1:GetAttributeChangedSignal("DecorRestStored")):Connect(function() -- Line: 215; upvalues: u7 (val)
                u7.dirty = true
            end)),
        }
        u58[a1] = u7
        local ModuleScript = a1:FindFirstChildWhichIsA("ModuleScript")

        if ModuleScript then
            if u43[ModuleScript] then
                return
            end

            u43[ModuleScript] = true
            local spawn = task.spawn
            local u45 = nil

            spawn(function()
                -- Line: 79
                -- upvalues: ModuleScript (val), arrived (upval), u43 (upval), u45 (val), restoreLayout (upval)
                local Parent = ModuleScript.Parent

                if Parent and Parent:IsA("Model") then
                    if typeof((Parent:GetAttribute("OriginalOffset"))) == "CFrame" then
                        local v1
                        local v2 = os.clock()

                        while not arrived(Parent) do
                            v1 = os.clock() - v2

                            if not Parent:IsDescendantOf(workspace) then
                                u43[ModuleScript] = nil
                                return
                            end

                            if Parent:GetAttribute("DecorCount") == nil and v1 > 2 then
                                if u45 then
                                    break
                                end

                                u43[ModuleScript] = nil

                                return
                            end

                            if v1 > 15 then
                                break
                            end

                            task.wait()
                        end
                    end

                    restoreLayout(Parent)

                    if not Parent:IsDescendantOf(workspace) then
                        u43[ModuleScript] = nil
                        return
                    end
                end

                require(ModuleScript)
            end)
        end
    end
end

local function refPart(a1) -- Line: 227
    local refPt = a1.refPt

    if refPt and refPt.Parent then
        return refPt
    end

    local Parent = a1.decor.Parent and a1.decor.Parent:FindFirstChild("Turret")
    local v1 = Parent and Parent:FindFirstChild("FollowHz")

    if v1 and v1:IsA("BasePart") then
        a1.refPt = v1
        return v1
    end

    a1.refPt = nil

    return nil
end

local function targets(a1) -- Line: 242
    local decor = a1.decor
    local v1 = tonumber((decor:GetAttribute("CurrentHzAngle"))) or 0
    local v2 = tonumber((decor:GetAttribute("CurrentVtAngle"))) or 0
    local Attribute_3 = decor:GetAttribute("HzLimit")
    local Attribute_4 = decor:GetAttribute("VtLimit")

    if typeof(Attribute_3) == "Vector2" then
        v1 = math.clamp(v1, Attribute_3.X, Attribute_3.Y)
    end

    if typeof(Attribute_4) == "Vector2" then
        v2 = math.clamp(v2, Attribute_4.X, Attribute_4.Y)
    end

    return (math.rad(v1)), (math.rad(v2))
end

local function readAngles(a1) -- Line: 262; upvalues: refPart (val)
    local v1 = refPart(a1)

    if v1 and not a1.dirty then
        local decor = a1.decor
        local CFrame_2 = v1.CFrame
        v1 = CFrame_2 * a1.offsetCF
        local Pivot = decor:GetPivot()
        local v2 = (Pivot.Position - v1.Position).Magnitude <= 0.05
        local v3 = false

        if a1.readRef ~= nil then
            v3 = 0.02 < (CFrame_2.Position - a1.readRef.Position).Magnitude
        end

        a1.readRef = CFrame_2

        if v3 then
            a1.live = v2
        end

        if v2 and a1.live ~= false then
            local v4
            v3 = v1:ToObjectSpace(Pivot)
            a1.hz = math.atan2(v3.ZVector.X, v3.ZVector.Z)

            for i, j in a1.tilts do
                v3 = Pivot * j
                v4 = i:GetPivot()

                if (v4.Position - v3.Position).Magnitude <= 0.05 then
                    v2 = v3:ToObjectSpace(v4)
                    a1.vt = math.atan2(v2.YVector.Z, v2.YVector.Y)
                    break
                end
            end

            a1.seen = os.clock()
        end
    end
end

local function place(a1, a2)
    -- Line: 294
    -- upvalues: Vehicles (val), u58 (val), refPart (val), readLayout (val), targets (val)
    local v1
    local decor = a1.decor

    if decor.Parent and decor:IsDescendantOf(Vehicles) then
        local v2

        if decor:GetAttribute("DecorRestStored") ~= true then
            return
        end

        v1 = refPart(a1)

        if not v1 then
            return
        end

        if a1.dirty then
            readLayout(a1)
        end

        local v3 = os.clock() - a1.seen

        if v3 > 0.25 then
            local v4
            v3, v4 = targets(a1)
            a1.hz = a1.hz + (v3 - a1.hz) * (1 - math.exp(-a2 / 0.25))
            a1.vt = a1.vt + (v4 - a1.vt) * (1 - math.exp(-a2 / 0.7))
        end

        local CFrame_2 = v1.CFrame

        if a1.lastRef == CFrame_2
            and a1.lastHz == a1.hz
            and a1.lastVt == a1.vt then
            return
        end

        local hz_2 = a1.hz
        local vt_2 = a1.vt
        a1.lastRef = CFrame_2
        a1.lastHz = hz_2
        a1.lastVt = vt_2
        v1 = CFrame_2 * a1.offsetCF * CFrame.Angles(0, a1.hz, 0)
        v3 = {}

        for i, j in a1.tilts do
            v3[i] = v1 * j * CFrame.Angles(a1.vt, 0, 0)
        end

        local moveParts = a1.moveParts
        local moveCFs = a1.moveCFs

        table.clear(moveParts)
        table.clear(moveCFs)

        local v5 = nil
        local v6 = nil

        for k, n in a1.parts, v5, v6 do
            if n.part.Parent then
                moveParts[#moveParts + 1] = n.part
                v2 = #moveCFs + 1
                moveCFs[v2] = (n.tilt and v3[n.tilt] or v1) * n.rest
            end
        end

        workspace:BulkMoveTo(moveParts, moveCFs, Enum.BulkMoveMode.FireCFrameChanged)

        if not decor.PrimaryPart then
            decor.WorldPivot = v1
        end

        for m, i5 in v3 do
            if not m.PrimaryPart then
                m.WorldPivot = i5
            end
        end

        return
    end

    v1 = u58[decor]

    if not v1 then
        return
    end

    u58[decor] = nil

    for i6, i7 in v1.conns do
        i7:Disconnect()
    end
end

RunService.Heartbeat:Connect(function() -- Line: 352; upvalues: u58 (val), readAngles (val)
    if next(u58) == nil then
        return
    end

    task.defer(function() -- Line: 357; upvalues: u58 (upval), readAngles (upval)
        for i, j in u58 do
            readAngles(j)
        end
    end)
end)

RunService.PreRender:Connect(function(a1) -- Line: 364; upvalues: u58 (val), place (val)
    for i, j in u58 do
        place(j, a1)
    end
end)

Vehicles.DescendantAdded:Connect(function(a1) -- Line: 370; upvalues: pin (val)
    local v1 = a1:IsA("Model") and typeof((a1:GetAttribute("OriginalOffset"))) == "CFrame"

    if v1 then
        pin(a1)
    end
end)

Vehicles.DescendantRemoving:Connect(function(a1) -- Line: 376; upvalues: u58 (val)
    if u58[a1] then
        local v1 = u58[a1]

        if not v1 then
            return
        end

        u58[a1] = nil

        for i, j in v1.conns do
            j:Disconnect()
        end
    end
end)

for i, j in Vehicles:GetDescendants() do
    v1 = j:IsA("Model") and typeof((j:GetAttribute("OriginalOffset"))) == "CFrame"

    if v1 then
        pin(j)
    end
end