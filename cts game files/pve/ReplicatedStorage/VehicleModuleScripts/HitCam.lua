-- Script path: game:GetService("ReplicatedStorage").VehicleModuleScripts.HitCam
-- Decompile time: 162.39 ms

local LocalPlayer = game:GetService("Players").LocalPlayer
local RunService = game:GetService("RunService")
local Debris = game:GetService("Debris")
local TweenService = game:GetService("TweenService")
local u21 = 0
local hellowch = script.hellowch
local crewtbl = require(game.ReplicatedStorage:WaitForChild("crewtbl"))
local u32 = {dmgedTbl = {}}
local u34 = {}
local u35 = {}

for i, v in ipairs(crewtbl) do
    u35[v] = true
end

local u48 = {}
local u49 = {}
local u50 = {}
local u51 = {}
local u52 = 0
local u53 = 0
local u54 = 0
local u55 = nil
local u56 = 0
local u57 = nil
local u58 = {}

function u32.findLiveChassis(a1, a2) -- Line: 46; upvalues: u50 (val)
    local v1

    if a2 then
        local Parent, v2
        v1 = a2

        while v1 do
            if not v1.Parent then
                break
            end

            Parent = v1.Parent

            if Parent == workspace.Vehicles then
                return v1
            end

            if Parent == workspace.VehiclesSim then
                v2 = u50[v1]

                if not v2 or v2.live.Parent ~= workspace.Vehicles then
                    break
                end

                return v2.live
            end

            v1 = Parent
        end
    end

    v1 = nil

    for i, v in ipairs(workspace.Vehicles:GetChildren()) do
        if v.Name == a1 then
            if not v:GetAttribute("Dead") then
                return v
            end

            v1 = v
        end
    end

    return v1
end

function u32.stampSimSource(a1, a2) -- Line: 75
    local SimSource = a1:FindFirstChild("SimSource")

    if not SimSource then
        SimSource = Instance.new("ObjectValue")
        SimSource.Name = "SimSource"
        SimSource.Parent = a1
    end

    SimSource.Value = a2
end

local function hitcamVisualsOn() -- Line: 85
    local v1
    local HitCamViewport = shared.HitCamViewport

    if typeof(HitCamViewport) == "Instance" then
        v1 = false

        if HitCamViewport.Value ~= false then
            v1 = HitCamViewport.Value ~= 0
        end

        return v1
    end

    if HitCamViewport == nil then
        return true
    end

    v1 = false

    if HitCamViewport ~= false then
        v1 = HitCamViewport ~= 0
    end

    return v1
end

local function detailedHitcam() -- Line: 96
    local DetailedHitcam = shared.DetailedHitcam

    if typeof(DetailedHitcam) == "Instance" then
        return DetailedHitcam.Value == true
    end

    return DetailedHitcam == true
end

local function hitcamScale() -- Line: 107
    local v1 = tonumber(shared.HitCamScale)

    if not v1 then
        return 1
    end

    return (math.clamp(v1, 0.5, 2))
end

local function applyHitcamScale(a1) -- Line: 115
    local v1
    local v2 = tonumber(shared.HitCamScale)
    local v3 = if v2 then math.clamp(v2, 0.5, 2) else 1

    for i, v in ipairs({"VP1", "VP2", "VP3", "VP4"}) do
        v1 = a1:FindFirstChild(v)

        if v1 then
            v1.Size = UDim2.new(0.4 * v3, 0, 0.3 * v3, 0)
        end
    end

    local Labels = a1:FindFirstChild("Labels")

    if Labels then
        Labels.Size = UDim2.new(0.3 * v3, 0, 0.285 * v3, 0)
    end
end

local _shared = shared

function _shared.refreshHitCamScale() -- Line: 129; upvalues: LocalPlayer (val), applyHitcamScale (val)
    local HitCam = LocalPlayer.PlayerGui:FindFirstChild("HitCam")

    if HitCam then
        applyHitcamScale(HitCam)
    end
end

local function createTextLabel(a1, a2) -- Line: 136
    local TextLabel = Instance.new("TextLabel")
    TextLabel.Size = UDim2.new(0.4, 0, 0.05, 0)
    TextLabel.Name = a1
    TextLabel.TextXAlignment = Enum.TextXAlignment.Right
    TextLabel.TextScaled = true
    TextLabel.Font = Enum.Font.Gotham
    TextLabel.BackgroundTransparency = 1
    TextLabel.ZIndex = 999
    TextLabel.TextColor3 = Color3.fromRGB(200, 200, 200)
    TextLabel.LayoutOrder = 999
    TextLabel.TextStrokeColor3 = Color3.fromRGB(128, 0, 0)
    TextLabel.TextStrokeTransparency = 1
    TextLabel.Visible = false
    TextLabel.Parent = a2

    return TextLabel
end

function u32.updDmgedTbl(a1) -- Line: 154; upvalues: u32 (val)
    u32.dmgedTbl = a1
end

local function simKeepClass(a1) -- Line: 159
    return a1:IsA("BasePart")
        or a1:IsA("Model")
            or a1:IsA("Folder")
                or a1:IsA("Weld")
                    or a1:IsA("StringValue")
                        or a1:IsA("Vector3Value") or a1:IsA("HingeConstraint") or a1:IsA("Attachment")
end

local function simKeep(a1) -- Line: 163; upvalues: simKeepClass (val)
    if not simKeepClass(a1) then
        return false, true
    end

    if a1.Name == "Pen" and a1:IsA("BasePart") and not a1.CanQuery then
        return false
    end

    if a1:IsA("Part")
        and a1.Shape == Enum.PartType.Ball
        and not string.find(a1.Name, "Wheel")
        and a1:GetAttribute("Health") == nil
        and a1:GetAttribute("TotalHealth") == nil then
        return false
    end

    return true
end

local function filteredClone(a1, a2, a3) -- Line: 176
    local u3 = {}
    local u4 = {}
    local Archivable = a1.Archivable
    local success, err = pcall(function() -- Line: 179; upvalues: a1 (val), a2 (val), u3 (val), u4 (val), a3 (val)
        local v1, v2
        local v3 = {[a1] = true}

        for i, v in ipairs(a1:GetDescendants()) do
            if v3[v.Parent] and v.Archivable then
                v1, v2 = a2(v)

                if not v1 then
                    v.Archivable = false
                    u4[#u4 + 1] = v

                    if v2 and a3 then
                        a3[v] = true
                    end
                else
                    v3[v] = true
                    u3[#u3 + 1] = v
                end
            end
        end

        a1.Archivable = true

        return a1:Clone()
    end)
    a1.Archivable = Archivable

    for i, v in ipairs(u4) do
        v.Archivable = true
    end

    if success and err then
        local v1
        local v2 = err:GetDescendants()

        if #v2 ~= #u3 then
            err:Destroy()
            return nil
        end

        for i2, i3 in ipairs(u3) do
            v1 = v2[i2]

            if v1.ClassName == i3.ClassName and v1.Name == i3.Name then
                if not v1:IsA("BasePart") then
                    continue
                end

                if v1.CFrame == i3.CFrame and v1.Size == i3.Size then
                    continue
                end

                err:Destroy()

                return nil
            end

            err:Destroy()

            return nil
        end

        return err, u3, v2
    end

    return nil
end

local function adopt(a1, a2, a3) -- Line: 221
    for i, v in ipairs(a3:GetTags()) do
        a3:RemoveTag(v)
    end

    a1.simOf[a2] = a3
    a1.liveOf[a3] = a2

    if a3:IsA("BasePart") then
        a3.Transparency = 1
        a3.CanCollide = false
        a3.CanTouch = false
        a3.Anchored = true
        a3.CanQuery = false
        a1.state[a3] = {
            query = false,
            size = a3.Size,
            name = a3.Name,
            mat = a3.Material,
            group = a3.CollisionGroup,
            attrs = a3:GetAttributes(),
        }
    end
end

local function unlinkLive(a1, a2) -- Line: 248
    local simOf = a1.simOf
    local liveOf = a1.liveOf

    if a2:IsA("JointInstance") then
        if a2.Part0 and not liveOf[a2.Part0] then
            a2.Part0 = simOf[a2.Part0]
        end

        if a2.Part1 and not liveOf[a2.Part1] then
            a2.Part1 = simOf[a2.Part1]
            return
        end

        return
    end

    if a2:IsA("Constraint") then
        if a2.Attachment0 and not liveOf[a2.Attachment0] then
            a2.Attachment0 = simOf[a2.Attachment0]
        end

        if a2.Attachment1 and not liveOf[a2.Attachment1] then
            a2.Attachment1 = simOf[a2.Attachment1]
        end
    end
end

local function unmap(a1, a2, a3) -- Line: 259
    a1.simOf[a2] = nil
    a1.seen[a2] = nil
    a1.liveOf[a3] = nil
    a1.state[a3] = nil
end

local function stateRef(a1) -- Line: 266
    return tonumber(a1.attrs.PartRef) or (1 / 0)
end

local function buildLists(a1) -- Line: 270
    local PartRef, v1, v2
    local v3 = {}
    local v4 = {}
    local v5 = {}
    local v6 = {}
    local v7 = {}
    local v8 = {}

    for k, v in pairs(a1.simOf) do
        v1 = a1.state[v]

        if v1 then
            v2 = #v3 + 1
            v3[v2] = k
            v4[v2] = v
            v5[v2] = v1
            PartRef = v1.attrs.PartRef

            if PartRef ~= nil then
                if not v6[PartRef] then
                    v6[PartRef] = {}
                    v7[PartRef] = {}
                end

                table.insert(v6[PartRef], v)
                table.insert(v7[PartRef], k)
            end

            if v1.attrs.TotalHealth ~= nil then
                table.insert(v8, k)
            end
        end
    end

    table.sort(
        v8,
        function(a1_2, a2) -- Line: 292; upvalues: a1 (val)
            return (tonumber(a1.state[a1.simOf[a1_2]].attrs.PartRef) or (1 / 0))
                < (tonumber(a1.state[a1.simOf[a2]].attrs.PartRef) or (1 / 0))
        end
    )

    local v9 = table.create(#v8)

    for i, i2 in ipairs(v8) do
        v9[i] = a1.simOf[i2]
    end

    a1.lp = v3
    a1.sp = v4
    a1.st = v5
    a1.cf = table.create(#v3)
    a1.byRef = v6
    a1.liveByRef = v7
    a1.moduleReal = v8
    a1.moduleRealSim = v9
end

local function reconcile(a1)
    -- Line: 305
    -- upvalues: simKeep (val), filteredClone (val), adopt (val), unlinkLive (val), buildLists (val)
    local Parent, v1, v2, v3, v4, v5, v6, v7
    local live = a1.live
    local sim = a1.sim
    local simOf = a1.simOf
    local seen = a1.seen
    local skip = a1.skip
    local v8 = a1.gen + 1
    a1.gen = v8
    local v9 = false
    local v10 = a1

    for i, v in ipairs(live:GetDescendants()) do
        if not skip[v] then
            Parent = v.Parent
            v2 = if Parent ~= live then simOf[Parent] else sim
            v1 = simOf[v]

            if v1 then
                if not v2 then
                    v10.simOf[v] = nil
                    v10.seen[v] = nil
                    v10.liveOf[v1] = nil
                    v10.state[v1] = nil

                    v1:Destroy()

                    v1 = nil
                    v9 = true
                elseif v1.Parent ~= v2 then
                    if v1.Parent ~= nil then
                        v1.Parent = v2
                    else
                        v10.simOf[v] = nil
                        v10.seen[v] = nil
                        v10.liveOf[v1] = nil
                        v10.state[v1] = nil
                        v1 = nil
                    end

                    v9 = true
                end
            end

            if v1 then
                seen[v] = v8
            elseif v2 and v.Archivable then
                v3, v4 = simKeep(v)

                if v3 then
                    v5, v6, v7 = filteredClone(v, simKeep, skip)

                    if v5 then
                        adopt(v10, v, v5)

                        seen[v] = v8

                        for i2, i3 in ipairs(v6) do
                            adopt(v10, i3, v7[i2])

                            seen[i3] = v8
                        end

                        unlinkLive(v10, v5)

                        for i4, j in ipairs(v7) do
                            unlinkLive(v10, j)
                        end

                        v5.Parent = v2
                        v9 = true
                    end
                elseif v4 then
                    skip[v] = true
                end
            end
        end
    end

    for k, k2 in pairs(simOf) do
        if seen[k] ~= v8 then
            v10.simOf[k] = nil
            v10.seen[k] = nil
            v10.liveOf[k2] = nil
            v10.state[k2] = nil

            k2:Destroy()

            v9 = true
        end
    end

    if v9 then
        v10.structGen = v10.structGen + 1
        buildLists(v10)
    end
end

local function poseSimTurret(a1) -- Line: 372
    local sim = a1.sim
    local live = a1.live
    local TurretStr = sim:FindFirstChild("TurretStr")
    local Turret = sim:FindFirstChild("Turret")
    local u16 = TurretStr

    if u16 then
        u16 = Turret

        if u16 then
            u16 = Turret:FindFirstChild(TurretStr.Value)
        end
    end

    local v1 = live:FindFirstChild("TurretStr")
    local v2 = live:FindFirstChild("Turret")
    local v3 = v1 and v2 and v2:FindFirstChild(v1.Value)

    if u16 and u16.PrimaryPart and v3 and v3.PrimaryPart and sim.PrimaryPart then
        pcall(function() -- Line: 384; upvalues: u16 (val), sim (val), live (val)
            u16:SetPrimaryPartCFrame((sim.PrimaryPart.CFrame:ToWorldSpace((CFrame.new(sim.Hull[sim.HullStr.Value].Config.HzPos.Value)))) * (CFrame.Angles(0, math.rad(live.HullNode.TurretHinge.CurrentAngle), 0)))
        end)

        pcall(function() -- Line: 391; upvalues: u16 (val), live (val)
            u16.Mantlet:SetPrimaryPartCFrame((u16.PrimaryPart.CFrame:ToWorldSpace((CFrame.new(u16.Config.VtPos.Value)))) * (CFrame.Angles(math.rad(-live.Turret.AlignPartVt.HingeConstraint.CurrentAngle), 0, 0)))
        end)

        pcall(function() -- Line: 398; upvalues: sim (val), u16 (val), live (val)
            sim.Gun[sim.GunStr.Value]:SetPrimaryPartCFrame((u16.PrimaryPart.CFrame:ToWorldSpace((CFrame.new(u16.Config.VtPos.Value - u16.Config.GunPos.Value)))) * (CFrame.Angles(math.rad(-live.Turret.AlignPartVt.HingeConstraint.CurrentAngle), 0, 0)))
        end)
    end
end

local function syncSim(a1) -- Line: 406; upvalues: reconcile (val), poseSimTurret (val), buildLists (val)
    local Attribute, Attributes, CanQuery, CollisionGroup, Health, Material, Name, Size, attrs, v1, v2, v3, v4, v5
    local v6 = os.clock()
    local live = a1.live
    local structDirty = a1.structDirty or a1.fullDue or 10 <= v6 - a1.lastFull

    if not structDirty then
        for i, v in ipairs(a1.lp) do
            if not v:IsDescendantOf(live) then
                structDirty = true
                break
            end
        end
    end

    if structDirty then
        a1.structDirty = false
        reconcile(a1)
    end

    local lp = a1.lp
    local sp = a1.sp
    local st = a1.st
    local cf = a1.cf
    local v7 = false
    local v8 = #lp

    for i2 = 1, v8 do
        v2 = lp[i2]
        v3 = sp[i2]
        v4 = st[i2]
        cf[i2] = v2.CFrame
        CollisionGroup = v2.CollisionGroup

        if v4.group ~= CollisionGroup then
            v3.CollisionGroup = CollisionGroup
            v4.group = CollisionGroup
        end

        attrs = v4.attrs

        if structDirty then
            Size = v2.Size

            if v4.size ~= Size then
                v3.Size = Size
                v4.size = Size
            end

            Name = v2.Name

            if v4.name ~= Name then
                v3.Name = Name
                v4.name = Name
            end

            Material = v2.Material

            if v4.mat ~= Material then
                v3.Material = Material
                v4.mat = Material
            end

            Attributes = v2:GetAttributes()

            for k, j in pairs(Attributes) do
                if attrs[k] ~= j then
                    v3:SetAttribute(k, j)

                    if k == "PartRef" or k == "TotalHealth" then
                        v7 = true
                    end
                end
            end

            for k2 in pairs(attrs) do
                if Attributes[k2] == nil then
                    v3:SetAttribute(k2, nil)

                    if k2 == "PartRef" or k2 == "TotalHealth" then
                        v7 = true
                    end
                end
            end

            v4.attrs = Attributes
            attrs = Attributes
        elseif attrs.Health ~= nil then
            Attribute = v2:GetAttribute("Health")

            if attrs.Health ~= Attribute then
                v3:SetAttribute("Health", Attribute)

                attrs.Health = Attribute
            end
        end

        if not string.find(v4.name, "Fuel Tank") then
            CanQuery = v2.CanQuery
        else
            Health = attrs.Health
            v5 = false

            if Health ~= nil then
                v5 = Health <= 0
            end

            CanQuery = not v5
        end

        if v4.query ~= CanQuery then
            v3.CanQuery = CanQuery
            v4.query = CanQuery
        end
    end

    workspace:BulkMoveTo(sp, cf, Enum.BulkMoveMode.FireCFrameChanged)

    local v9 = live:GetAttributes()

    for k3, k4 in pairs(v9) do
        if v1.rootAttrs[k3] ~= k4 then
            v1.sim:SetAttribute(k3, k4)
        end
    end

    for k5 in pairs(v1.rootAttrs) do
        if v9[k5] == nil then
            v1.sim:SetAttribute(k5, nil)
        end
    end

    v1.rootAttrs = v9
    poseSimTurret(v1)

    if v7 then
        buildLists(v1)
    end

    if structDirty then
        v1.fullDue = false
        v1.lastFull = v6
    end

    v1.active = true
    v1.syncedFrame = time()
end

local function deactivate(a1) -- Line: 512
    local v1
    a1.active = false
    local sp = a1.sp
    local st = a1.st
    local v2 = #sp

    for i = 1, v2 do
        v1 = st[i]

        if v1.query then
            sp[i].CanQuery = false
            v1.query = false
        end
    end
end

local function placeSim(a1, a2) -- Line: 524; upvalues: u50 (val)
    local sp, st, v1, v2, v3

    if a1.placed then
        return true
    end

    local VehiclesSim = workspace.VehiclesSim
    local v4 = VehiclesSim:FindFirstChild(a1.sim.Name)
    local v5, v6 = a2, a1

    while v4 do
        v2 = u50[v4]

        if not v2 then
            v4:Destroy()
        else
            if v2.active and not v5 then
                return false
            end

            v2.active = false
            sp = v2.sp
            st = v2.st
            v3 = #sp

            for i = 1, v3 do
                v1 = st[i]

                if v1.query then
                    sp[i].CanQuery = false
                    v1.query = false
                end
            end

            v2.placed = false
            v4.Parent = nil
        end

        v4 = VehiclesSim:FindFirstChild(v6.sim.Name)
    end

    v6.sim.Parent = VehiclesSim
    v6.placed = true

    return true
end

local function vpAlive(a1) -- Line: 549; upvalues: u57 (ref)
    if a1.dead then
        return false
    end

    if not a1.attached then
        return true
    end

    if a1.model.Parent ~= nil and a1.folder.Parent ~= nil then
        return true
    end

    a1.dead = true
    a1.attached = false

    if u57 == a1 then
        u57 = nil
    end

    return false
end

local function dropVp(a1) -- Line: 564; upvalues: u57 (ref)
    if a1 == u57 then
        local v1

        if a1.dead then
            v1 = false
        elseif not a1.attached then
            v1 = true
        elseif a1.model.Parent == nil then
            a1.dead = true
            a1.attached = false

            if u57 == a1 then
                u57 = nil
            end

            v1 = false
        elseif a1.folder.Parent ~= nil then
            v1 = true
        else
            a1.dead = true
            a1.attached = false

            if u57 == a1 then
                u57 = nil
            end

            v1 = false
        end

        if v1 then
            a1.orphan = true
            return
        end
    end

    if not a1.dead then
        a1.dead = true
        a1.model:Destroy()
        a1.folder:Destroy()
    end
end

local function dropEntry(a1) -- Line: 576; upvalues: u49 (val), u50 (val), u57 (ref), u51 (val)
    if u49[a1.live] == a1 then
        u49[a1.live] = nil
    end

    u50[a1.sim] = nil

    if a1.vp then
        local vp = a1.vp

        if vp == u57 then
            local v1

            if vp.dead then
                v1 = false
            elseif not vp.attached then
                v1 = true
            elseif vp.model.Parent == nil then
                vp.dead = true
                vp.attached = false

                if u57 == vp then
                    u57 = nil
                end

                v1 = false
            elseif vp.folder.Parent ~= nil then
                v1 = true
            else
                vp.dead = true
                vp.attached = false

                if u57 == vp then
                    u57 = nil
                end

                v1 = false
            end

            if v1 then
                vp.orphan = true
            elseif not vp.dead then
                vp.dead = true
                vp.model:Destroy()
                vp.folder:Destroy()
            end
        elseif not vp.dead then
            vp.dead = true
            vp.model:Destroy()
            vp.folder:Destroy()
        end

        a1.vp = nil
    end

    local v2 = a1

    for i = #u51, 1, -1 do
        if u51[i].live == v2.live then
            table.remove(u51, i)
        end
    end

    for i2, v in ipairs(v2.conns) do
        v:Disconnect()
    end

    v2.sim:Destroy()
end

local function trimCache() -- Line: 596; upvalues: u49 (val), u57 (ref), dropEntry (val)
    local v1
    local v2 = 0

    for k in pairs(u49) do
        v2 = v2 + 1
    end

    while v2 > 6 do
        v1 = nil

        for k2, v in pairs(u49) do
            if not v.active then
                if not v.vp or v.vp ~= u57 then
                    if not v1 or v.lastUse < v1.lastUse then
                        v1 = v
                    end
                end
            end
        end

        if not v1 then
            break
        end

        dropEntry(v1)

        v2 = v2 - 1
    end
end

local function buildEntry(a1)
    -- Line: 616
    -- upvalues: filteredClone (val), simKeep (val), adopt (val), unlinkLive (val), u32 (val), buildLists (val)
    -- upvalues: u52 (ref), u49 (val), u50 (val), trimCache (val)
    local v1 = setmetatable(
        {},
        {__mode = "k"}
    )
    local v2, v3, v4 = filteredClone(a1, simKeep, v1)

    if not v2 then
        return nil
    end

    for i, v in ipairs(v2:GetTags()) do
        v2:RemoveTag(v)
    end

    local u27 = {
        gen = 0,
        structGen = 0,
        active = false,
        placed = false,
        syncedFrame = -1,
        lastUse = 0,
        lastFull = 0,
        fullDue = true,
        structDirty = false,
        live = a1,
        sim = v2,
    }
    u27.simOf = {}
    u27.liveOf = {}
    u27.state = {}
    u27.seen = {}
    u27.skip = v1
    u27.lastUseAt = os.clock()
    u27.rootAttrs = v2:GetAttributes()

    for i2, i3 in ipairs(v3) do
        adopt(u27, i3, v4[i2])
    end

    for i4, j in ipairs(v4) do
        unlinkLive(u27, j)
    end

    u27.conns = {
        a1.DescendantAdded:Connect(function(a1) -- Line: 652; upvalues: u27 (val), simKeep (upval)
            if not u27.structDirty and a1.Archivable and simKeep(a1) then
                u27.structDirty = true
            end
        end),
        (a1.DescendantRemoving:Connect(function(a1) -- Line: 657; upvalues: u27 (val)
            if u27.simOf[a1] then
                u27.structDirty = true
            end
        end)),
    }
    v4 = v2:FindFirstChild("HullNode")

    if v4 then
        v2.PrimaryPart = v4
    end

    u32.stampSimSource(v2, a1)
    buildLists(u27)

    u52 = u52 + 1
    u27.lastUse = u52
    u49[a1] = u27
    u50[v2] = u27

    trimCache()

    return u27
end

function u32.acquireSim(a1)
    -- Line: 677
    -- upvalues: u49 (val), buildEntry (val), u52 (ref), placeSim (val), syncSim (val), dropEntry (val)
    if typeof(a1) == "Instance" and a1.Parent == workspace.Vehicles then
        local err, success
        local v1 = u49[a1]

        if v1 and v1.placed and v1.sim.Parent ~= workspace.VehiclesSim then
            v1.placed = false
        end

        for i = 1, 2 do
            if not v1 and not (buildEntry(a1)) then
                return nil
            end

            u52 = u52 + 1
            v1.lastUse = u52
            v1.lastUseAt = os.clock()

            if pcall(placeSim, v1, true) then
                if v1.active and v1.syncedFrame == time() then
                    return v1.sim, v1
                end

                success, err = pcall(syncSim, v1)

                if success then
                    return v1.sim, v1
                end

                warn("[HitCam] sim sync failed, rebuilding: " .. tostring(err))
            end

            dropEntry(v1)

            v1 = nil
        end

        return nil
    end

    return nil
end

function u32.simPartsByRef(a1, a2) -- Line: 712; upvalues: u49 (val), u48 (val)
    local v1 = a1 and u49[a1]
    return v1 and not (a2 == nil) and v1.byRef[a2] or u48
end

function u32.livePartsByRef(a1, a2) -- Line: 717; upvalues: u49 (val), u48 (val)
    local v1 = a1 and u49[a1]
    return v1 and not (a2 == nil) and v1.liveByRef[a2] or u48
end

function u32.releaseSims() -- Line: 722; upvalues: u49 (val), u50 (val)
    local sp, st, v1, v2

    for k, v in pairs(u49) do
        v.active = false
        sp = v.sp
        st = v.st
        v2 = #sp

        for i = 1, v2 do
            v1 = st[i]

            if v1.query then
                sp[i].CanQuery = false
                v1.query = false
            end
        end
    end

    for i2, j in ipairs(workspace.VehiclesSim:GetChildren()) do
        if not u50[j] then
            j:Destroy()
        end
    end
end

local function buildViewport(a1, a2) -- Line: 733; upvalues: filteredClone (val), simKeepClass (val)
    local Attribute, Attribute_2, Name, v1, v2, v3, v4
    local sim = a1.sim
    local liveOf = a1.liveOf
    local Tracks = sim:FindFirstChild("Tracks")
    local HullNode = sim:FindFirstChild("HullNode")
    local Wheels = HullNode

    if Wheels then
        Wheels = HullNode:FindFirstChild("Wheels")
    end

    local u471 = {}
    local u486, v5, v6 = filteredClone(
        sim,
        function(a1)
            -- Line: 739
            -- upvalues: Tracks (val), Wheels (val), simKeepClass (upval), liveOf (val), u471 (val), a2 (val)
            if a1 ~= Tracks
                and a1 ~= Wheels
                and a1.Name ~= "Pen"
                and a1.Name ~= "CrewSurrender"
                and simKeepClass(a1) then
                if a1:IsA("BasePart") then
                    local v1 = liveOf[a1]

                    if a1:IsA("MeshPart") then
                        if a1.CollisionGroup ~= "1IGNORED" then
                            if v1 and v1.CanQuery == false and a1:GetAttribute("RestOffset") == nil then
                                if a1:GetAttribute("Health") then
                                    table.insert(u471, a1)
                                end

                                return false
                            end

                            if not a2
                                and a1.Name ~= "HullNode"
                                and a1:GetAttribute("Health") == nil
                                and a1.Name ~= "FollowHz"
                                and a1.Name ~= "FollowVt"
                                and a1.Name ~= "GunMount"
                                and a1:GetAttribute("RestOffset") == nil then
                                return false
                            end

                            return true
                        end

                        if a1:GetAttribute("RestOffset") == nil then
                            if a1:GetAttribute("Health") then
                                table.insert(u471, a1)
                            end

                            return false
                        end
                    end

                    if not a2
                        and a1.Name ~= "HullNode"
                        and a1:GetAttribute("Health") == nil
                        and a1.Name ~= "FollowHz"
                        and a1.Name ~= "FollowVt"
                        and a1.Name ~= "GunMount"
                        and a1:GetAttribute("RestOffset") == nil then
                        return false
                    end
                end

                return true
            end

            return false
        end
    )

    if not u486 then
        return nil
    end

    local v7 = {}

    for i, v in ipairs(v6) do
        if v:IsA("BasePart") then
            v7[v] = liveOf[v5[i]]
        end
    end

    local HullNode_2 = u486:FindFirstChild("HullNode")

    if HullNode_2 then
        u486.PrimaryPart = HullNode_2
    end

    pcall(function() -- Line: 772; upvalues: u486 (val)
        u486:PivotTo((CFrame.new()))
    end)

    local Folder = Instance.new("Folder")
    v5 = Instance.new("Model", Folder)
    local v8 = Instance.new("Model", Folder)
    local v9 = Instance.new("Model", Folder)
    local Hull = u486:FindFirstChild("Hull")
    local WheelsFolder = u486:FindFirstChild("WheelsFolder")
    local TurretStr = u486:FindFirstChild("TurretStr") and u486:FindFirstChild("Turret")
    local GunStr = u486:FindFirstChild("GunStr") and u486:FindFirstChild("Gun")
    local v10 = {}
    local v11 = {}

    for i2, i3 in ipairs(u486:GetDescendants()) do
        if i3:IsDescendantOf(u486) and i3:IsA("BasePart") and i3.Name ~= "HullNode" then
            Name = i3.Name

            if i3:IsA("Part") then
                if i3.Shape == Enum.PartType.Ball
                    or Name == "alignturretweight"
                    or Name == "aligngunweight"
                    or Name == "GunnerSight"
                    or Name == "TopPoint" then
                    i3.Transparency = 1
                end
            end

            Attribute_2 = i3:GetAttribute("Health")

            if Attribute_2 then
                if not Hull then
                    if WheelsFolder and i3:IsDescendantOf(WheelsFolder) then
                        i3.Parent = v5

                        if not v5.PrimaryPart then
                            v5.PrimaryPart = i3
                        end
                    end
                elseif i3:IsDescendantOf(Hull) or WheelsFolder and i3:IsDescendantOf(WheelsFolder) then
                    i3.Parent = v5

                    if not v5.PrimaryPart then
                        v5.PrimaryPart = i3
                    end
                end

                if TurretStr and i3:IsDescendantOf(TurretStr) then
                    i3.Parent = v8

                    if not v8.PrimaryPart then
                        v8.PrimaryPart = i3
                    end
                end

                if GunStr and i3:IsDescendantOf(GunStr) then
                    i3.Parent = v9

                    if not v9.PrimaryPart then
                        v9.PrimaryPart = i3
                    end
                end

                table.insert(v10, i3)
            end

            if Name == "GunMount"
                or Name == "RecoilMount"
                or Name == "GunBrick"
                or Name == "Part"
                or string.find(Name, "Hz")
                or string.find(Name, "Vt")
                or string.find(Name, "Antenna")
                or Name == "TopPoint"
                or Name == "alignturretweight"
                or Name == "aligngunweight"
                or Name == "Float" then
                i3.Transparency = 1
            elseif Name ~= "Bounding Box" then
                v1 = tonumber((i3:GetAttribute("OrigTransp")))
                v2 = i3:GetAttribute("RestOffset") ~= nil
                v3 = false

                if Attribute_2 ~= nil then
                    v3 = string.find(Name, "Track") ~= nil
                end

                v4 = if not v1 then
                    0
                else
                    if not (v1 >= 1) then
                        0
                    else
                        if v3 then 0 else if v2 then 1 else if Attribute_2 ~= nil then 0 else 1

                if string.find(Name, "Ammunition") then
                    table.insert(
                        v11,
                        {i3, v4}
                    )
                end

                i3.Transparency = v4
                i3.Anchored = true
            else
                i3.Transparency = 1
            end
        end
    end

    local v12 = {}

    for i4, j in ipairs(u471) do
        v12[j] = liveOf[j]
        table.insert(v10, j)
    end

    local u124 = {}

    for i5, k in ipairs(v10) do
        Attribute = k:GetAttribute("PartRef")
        u124[k] = tonumber(Attribute) or (1 / 0)
    end

    table.sort(
        v10,
        function(a1, a2) -- Line: 850; upvalues: u124 (val)
            return u124[a1] < u124[a2]
        end
    )

    return {
        attached = false,
        model = u486,
        folder = Folder,
        h = v5,
        t = v8,
        g = v9,
        moduleSim = v10,
        live = v7,
        hidden = v12,
        ammo = v11,
        detailed = a2,
        gen = a1.structGen,
    }
end

local function vpReady(a1) -- Line: 870; upvalues: u57 (ref)
    local vp = a1.vp
    local v1 = false

    if vp ~= nil then
        if vp.dead then
            v1 = false
        elseif not vp.attached then
            v1 = true
        elseif vp.model.Parent == nil then
            vp.dead = true
            vp.attached = false

            if u57 == vp then
                u57 = nil
            end

            v1 = false
        elseif vp.folder.Parent ~= nil then
            v1 = true
        else
            vp.dead = true
            vp.attached = false

            if u57 == vp then
                u57 = nil
            end

            v1 = false
        end

        if v1 then
            v1 = false
            local detailed = vp.detailed
            local DetailedHitcam = shared.DetailedHitcam

            if detailed
                == (if typeof(DetailedHitcam) ~= "Instance" then
                    DetailedHitcam == true
                else
                    DetailedHitcam.Value == true) then
                v1 = vp.gen == a1.structGen
            end
        end
    end

    return v1
end

local function viewportFor(a1) -- Line: 875; upvalues: u57 (ref), buildViewport (val)
    local vp = a1.vp
    local v1 = false

    if vp ~= nil then
        if vp.dead then
            v1 = false
        elseif not vp.attached then
            v1 = true
        elseif vp.model.Parent == nil then
            vp.dead = true
            vp.attached = false

            if u57 == vp then
                u57 = nil
            end

            v1 = false
        elseif vp.folder.Parent ~= nil then
            v1 = true
        else
            vp.dead = true
            vp.attached = false

            if u57 == vp then
                u57 = nil
            end

            v1 = false
        end

        if v1 then
            v1 = false
            local detailed = vp.detailed
            local DetailedHitcam = shared.DetailedHitcam

            if detailed
                == (if typeof(DetailedHitcam) ~= "Instance" then
                    DetailedHitcam == true
                else
                    DetailedHitcam.Value == true) then
                v1 = vp.gen == a1.structGen
            end
        end
    end

    if not v1 then
        if a1.vp then
            local vp_2 = a1.vp

            if vp_2 == u57 then
                local v2

                if vp_2.dead then
                    v2 = false
                elseif not vp_2.attached then
                    v2 = true
                elseif vp_2.model.Parent == nil then
                    vp_2.dead = true
                    vp_2.attached = false

                    if u57 == vp_2 then
                        u57 = nil
                    end

                    v2 = false
                elseif vp_2.folder.Parent ~= nil then
                    v2 = true
                else
                    vp_2.dead = true
                    vp_2.attached = false

                    if u57 == vp_2 then
                        u57 = nil
                    end

                    v2 = false
                end

                if v2 then
                    vp_2.orphan = true
                elseif not vp_2.dead then
                    vp_2.dead = true
                    vp_2.model:Destroy()
                    vp_2.folder:Destroy()
                end
            elseif not vp_2.dead then
                vp_2.dead = true
                vp_2.model:Destroy()
                vp_2.folder:Destroy()
            end

            a1.vp = nil
        end

        local DetailedHitcam_2 = shared.DetailedHitcam
        a1.vp = buildViewport(a1, if typeof(DetailedHitcam_2) ~= "Instance" then DetailedHitcam_2 == true else DetailedHitcam_2.Value == true)
    end

    return a1.vp
end

local function attachViewport(a1, a2, a3, a4) -- Line: 886; upvalues: u57 (ref)
    local v1, v2, v3
    local HullNode = a1.live:FindFirstChild("HullNode")
    local HullNode_2 = a2.model:FindFirstChild("HullNode")

    if HullNode then
        local v4
        local CFrame_2 = HullNode_2 and HullNode_2.CFrame or CFrame.new()
        local v5 = CFrame_2 * HullNode.CFrame:Inverse()
        local v6 = {}
        local v7 = {}

        for k, v in pairs(a2.live) do
            if k ~= HullNode_2 and v.Parent then
                v4 = #v6 + 1
                v6[v4] = k
                v7[v4] = v5 * v.CFrame
            end
        end

        workspace:BulkMoveTo(v6, v7, Enum.BulkMoveMode.FireCFrameChanged)
    end

    for i, i2 in ipairs(a2.ammo) do
        v3 = a2.live[i2[1]]
        v2 = v3 and tonumber((v3:GetAttribute("Ammo")))
        v1 = v3 and tonumber((v3:GetAttribute("Health")))

        if not v2 then
            if not v1 or not (v1 <= 0) then
                i2[1].Transparency = i2[2]
            else
                i2[1].Transparency = 1
            end
        elseif v2 <= 0 then
            i2[1].Transparency = 1
        elseif not v1 or not (v1 <= 0) then
            i2[1].Transparency = i2[2]
        else
            i2[1].Transparency = 1
        end
    end

    a2.model.Parent = a3
    a2.folder.Parent = a4
    a2.attached = true
    u57 = a2
end

local function detachViewport(a1) -- Line: 917; upvalues: u57 (ref)
    local v1

    if a1.dead then
        v1 = false
    elseif not a1.attached then
        v1 = true
    elseif a1.model.Parent == nil then
        a1.dead = true
        a1.attached = false

        if u57 == a1 then
            u57 = nil
        end

        v1 = false
    elseif a1.folder.Parent ~= nil then
        v1 = true
    else
        a1.dead = true
        a1.attached = false

        if u57 == a1 then
            u57 = nil
        end

        v1 = false
    end

    if not v1 then
        return
    end

    if a1 == u57 then
        u57 = nil
    end

    a1.attached = false

    if not a1.orphan then
        a1.model.Parent = nil
        a1.folder.Parent = nil

        return
    end

    a1.dead = true
    a1.model:Destroy()
    a1.folder:Destroy()
end

function u32.HitCam(a1)
    -- Line: 935
    -- upvalues: u58 (val), u34 (val), LocalPlayer (val), u57 (ref), u32 (val), buildViewport (val)
    -- upvalues: createTextLabel (val), applyHitcamScale (val), attachViewport (val), Debris (val), u35 (val)
    -- upvalues: RunService (val), u21 (ref), TweenService (val), hellowch (val)
    local Attribute_2, Attribute_3, HitCam, Name, v1, v2, v3, v4
    local Attribute = a1:GetAttribute("Owner")
    local v5 = "Chassis" .. Attribute
    shared.countDown = 7

    table.clear(u58)

    if shared.lastHitChassisName and shared.lastHitChassisName ~= v5 then
        if u34[shared.lastHitChassisName] then
            local v6 = u34[shared.lastHitChassisName]

            for k, v in pairs(v6.fireConnections) do
                if typeof(v) == "RBXScriptConnection" then
                    v:Disconnect()
                end
            end

            v6.moduleSim = {}
            v6.moduleReal = {}
            v6.moduleRealSim = {}

            table.clear(v6.fireConnections)

            v6.isActive = false
        end

        if LocalPlayer.PlayerGui:FindFirstChild("HitCam") then
            local HitCam_2 = LocalPlayer.PlayerGui.HitCam

            if u57 then
                local v7
                local v8 = u57

                if v8.dead then
                    v7 = false
                elseif not v8.attached then
                    v7 = true
                elseif v8.model.Parent == nil then
                    v8.dead = true
                    v8.attached = false

                    if u57 == v8 then
                        u57 = nil
                    end

                    v7 = false
                elseif v8.folder.Parent ~= nil then
                    v7 = true
                else
                    v8.dead = true
                    v8.attached = false

                    if u57 == v8 then
                        u57 = nil
                    end

                    v7 = false
                end

                if v7 then
                    if v8 == u57 then
                        u57 = nil
                    end

                    v8.attached = false

                    if not v8.orphan then
                        v8.model.Parent = nil
                        v8.folder.Parent = nil
                    else
                        v8.dead = true
                        v8.model:Destroy()
                        v8.folder:Destroy()
                    end
                end
            end

            for k2, i in pairs({HitCam_2.VP2, HitCam_2.VP3, HitCam_2.VP4}) do
                for k3, j in pairs(i:GetChildren()) do
                    if j:IsA("Folder") then
                        j:Destroy()
                    end
                end
            end

            for k4, k5 in pairs(HitCam_2.Labels:GetChildren()) do
                if k5:IsA("TextLabel") and k5.Name ~= "ZZZCrewLeft" then
                    k5.Visible = false
                end
            end
        end
    end

    shared.lastHitChassisName = v5
    local u1540 = u32.findLiveChassis(v5, a1)

    if not u34[v5] then
        u34[v5] = {
            isActive = false,
            h = 0,
            t = 0,
            g = 0,
            lastPoseUpdate = 0,
            moduleSim = {},
            moduleReal = {},
            moduleRealSim = {},
            fireConnections = {},
        }
    end

    local u1018 = u34[v5]
    local HitCam_3 = LocalPlayer.PlayerGui:FindFirstChild("HitCam")

    if not HitCam_3 then
        for k7, m in pairs(u34) do
            for k8, i5 in pairs(m.fireConnections) do
                if typeof(i5) == "RBXScriptConnection" then
                    i5:Disconnect()
                end
            end

            table.clear(m.fireConnections)

            m.isActive = false
        end
    elseif u1018.isActive and u1018.sourceChassis ~= u1540 then
        for k6, n in pairs(u1018.fireConnections) do
            if typeof(n) == "RBXScriptConnection" then
                n:Disconnect()
            end
        end

        table.clear(u1018.fireConnections)

        u1018.isActive = false

        if u57 then
            local v9 = u57

            if v9.dead then
                v3 = false
            elseif not v9.attached then
                v3 = true
            elseif v9.model.Parent == nil then
                v9.dead = true
                v9.attached = false

                if u57 == v9 then
                    u57 = nil
                end

                v3 = false
            elseif v9.folder.Parent ~= nil then
                v3 = true
            else
                v9.dead = true
                v9.attached = false

                if u57 == v9 then
                    u57 = nil
                end

                v3 = false
            end

            if v3 then
                if v9 == u57 then
                    u57 = nil
                end

                v9.attached = false

                if not v9.orphan then
                    v9.model.Parent = nil
                    v9.folder.Parent = nil
                else
                    v9.dead = true
                    v9.model:Destroy()
                    v9.folder:Destroy()
                end
            end
        end

        local VP1_2 = HitCam_3:FindFirstChild("VP1") and HitCam_3.VP1:FindFirstChild(v5)

        if VP1_2 then
            VP1_2:Destroy()
        end
    end

    if u1018.isActive then
        return u1018.moduleSim, nil, u1018.moduleReal, u1018.moduleRealSim
    end

    u1018.moduleSim = {}
    u1018.moduleReal = {}
    u1018.moduleRealSim = {}
    u1018.isActive = true
    u1018.sourceChassis = u1540
    u1018.h = 0
    u1018.t = 0
    u1018.g = 0
    u1018.hm = nil
    u1018.tm = nil
    u1018.gm = nil
    u1018.vp4H = nil
    u1018.vp4T = nil
    u1018.vp4G = nil
    u1018.lastPoseUpdate = 0

    for k9, i6 in pairs(u1018.fireConnections) do
        if typeof(i6) == "RBXScriptConnection" then
            i6:Disconnect()
        end
    end

    table.clear(u1018.fireConnections)

    _, v3 = u32.acquireSim(u1540)
    local vp_3 = v3

    if vp_3 then
        local vp = v3.vp
        local v10 = false

        if vp ~= nil then
            if vp.dead then
                v10 = false
            elseif not vp.attached then
                v10 = true
            elseif vp.model.Parent == nil then
                vp.dead = true
                vp.attached = false

                if u57 == vp then
                    u57 = nil
                end

                v10 = false
            elseif vp.folder.Parent ~= nil then
                v10 = true
            else
                vp.dead = true
                vp.attached = false

                if u57 == vp then
                    u57 = nil
                end

                v10 = false
            end

            if v10 then
                v10 = false
                local detailed = vp.detailed
                local DetailedHitcam = shared.DetailedHitcam

                if detailed
                    == (if typeof(DetailedHitcam) ~= "Instance" then
                        DetailedHitcam == true
                    else
                        DetailedHitcam.Value == true) then
                    v10 = vp.gen == v3.structGen
                end
            end
        end

        if not v10 then
            if v3.vp then
                local vp_2 = v3.vp

                if vp_2 == u57 then
                    if vp_2.dead then
                        v4 = false
                    elseif not vp_2.attached then
                        v4 = true
                    elseif vp_2.model.Parent == nil then
                        vp_2.dead = true
                        vp_2.attached = false

                        if u57 == vp_2 then
                            u57 = nil
                        end

                        v4 = false
                    elseif vp_2.folder.Parent ~= nil then
                        v4 = true
                    else
                        vp_2.dead = true
                        vp_2.attached = false

                        if u57 == vp_2 then
                            u57 = nil
                        end

                        v4 = false
                    end

                    if v4 then
                        vp_2.orphan = true
                    elseif not vp_2.dead then
                        vp_2.dead = true
                        vp_2.model:Destroy()
                        vp_2.folder:Destroy()
                    end
                elseif not vp_2.dead then
                    vp_2.dead = true
                    vp_2.model:Destroy()
                    vp_2.folder:Destroy()
                end

                v3.vp = nil
            end

            local DetailedHitcam_2 = shared.DetailedHitcam
            v3.vp = buildViewport(v3, if typeof(DetailedHitcam_2) ~= "Instance" then DetailedHitcam_2 == true else DetailedHitcam_2.Value == true)
        end

        vp_3 = v3.vp
    end

    if not vp_3 then
        u1018.isActive = false
        return u1018.moduleSim, nil, u1018.moduleReal, u1018.moduleRealSim
    end

    if LocalPlayer.PlayerGui:FindFirstChild("HitCam") then
        HitCam = LocalPlayer.PlayerGui.HitCam

        for k10, i7 in pairs(HitCam.Labels:GetChildren()) do
            if i7:IsA("TextLabel") and i7.Name ~= "ZZZCrewLeft" then
                i7.Visible = false
            end
        end
    else
        HitCam = Instance.new("ScreenGui", LocalPlayer.PlayerGui)
        HitCam.Name = "HitCam"
        HitCam.IgnoreGuiInset = true
        HitCam.ResetOnSpawn = false
        v4 = shared.UI_HIDE and not shared.UI_HIDE or true
        HitCam.Enabled = v4

        if workspace:GetAttribute("lol") then
            HitCam.Enabled = false
        end

        v4 = Instance.new("Frame", HitCam)
        v4.Size = UDim2.new(0.3, 0, 0.285, 0)
        v4.AnchorPoint = Vector2.new(1, 0)
        v4.Position = UDim2.new(1, 0, 0, 0)
        v4.BackgroundTransparency = 1
        v4.Name = "Labels"
        local v11 = Instance.new("UIListLayout", v4)
        v11.SortOrder = Enum.SortOrder.LayoutOrder
        v11.VerticalAlignment = Enum.VerticalAlignment.Bottom
        v11.HorizontalAlignment = Enum.HorizontalAlignment.Right
        v11 = createTextLabel("ZZZCrewLeft", v4)
        v11.Visible = true
        v11 = Instance.new("ViewportFrame", HitCam)
        v11.Name = "VP1"
        v11.Size = UDim2.new(0.4, 0, 0.3, 0)
        v11.SizeConstraint = Enum.SizeConstraint.RelativeYY
        v11.AnchorPoint = Vector2.new(1, 0)
        v11.Position = UDim2.new(1, 0, 0, 0)
        v11.BackgroundColor3 = Color3.new(0, 0, 0)
        v11.BorderColor3 = Color3.new(0.6, 0.5, 0.4)
        v11.BorderSizePixel = 3
        v11.BackgroundTransparency = 1
        v4 = Instance.new("UICorner", v11)
        v4.CornerRadius = UDim.new(0.02, 0)
        v4 = Instance.new("ImageLabel", v11)
        v4.Size = UDim2.new(1, 0, 1, 0)
        v4.BackgroundTransparency = 1
        v4.ImageColor3 = Color3.fromRGB(50, 50, 50)
        v4.BorderSizePixel = 0
        v4.ImageTransparency = 0.7
        v4.Image = "rbxassetid://88565972160028"
        v4.ZIndex = -1
        local v12 = Instance.new("UICorner", v4)
        v12.CornerRadius = UDim.new(0.02, 0)

        ;(game:GetService("TweenService")):Create(
            v4,
            TweenInfo.new(0.2, Enum.EasingStyle.Quad, Enum.EasingDirection.Out, 0, false, 0),
            {ImageTransparency = 0.5}
        ):Play()

        v12 = Instance.new("Camera", v11)
        v11.CurrentCamera = v12
        v12.FieldOfView = 48
        v12 = Instance.new("ViewportFrame", HitCam)
        v12.Name = "VP2"
        v12.Size = UDim2.new(0.4, 0, 0.3, 0)
        v12.SizeConstraint = Enum.SizeConstraint.RelativeYY
        v12.AnchorPoint = Vector2.new(1, 0)
        v12.Position = UDim2.new(1, 0, 0, 0)
        v12.BackgroundColor3 = Color3.new(0, 0, 0)
        v12.BorderColor3 = Color3.new(0.6, 0.5, 0.4)
        v12.BorderSizePixel = 3
        v12.BackgroundTransparency = 1
        v12.ZIndex = 3
        v11 = Instance.new("UICorner", v12)
        v11.CornerRadius = UDim.new(0.02, 0)
        v11 = v12:Clone()
        v11.Name = "VP3"
        v11.Parent = HitCam
        v4 = v12:Clone()
        v4.Name = "VP4"
        v4.Parent = HitCam
        v4.ZIndex = 2
        local v13 = Instance.new("Camera", v12)
        v12.CurrentCamera = v13
        v13.FieldOfView = 48
        v13 = Instance.new("Camera", v11)
        v11.CurrentCamera = v13
        v13.FieldOfView = 48
        v13 = Instance.new("Camera", v4)
        v4.CurrentCamera = v13
        v13.FieldOfView = 48
    end

    applyHitcamScale(HitCam)

    shared.lasthit = tick()
    local VP1 = HitCam.VP1
    local VP2 = HitCam.VP2
    local VP3 = HitCam.VP3
    local VP4 = HitCam.VP4
    local Camera = VP1.Camera
    local Camera_2 = VP2.Camera
    local Camera_3 = VP3.Camera
    local Camera_4 = VP4.Camera
    local HitCamViewport = shared.HitCamViewport

    if typeof(HitCamViewport) == "Instance" then
        v1 = false

        if HitCamViewport.Value ~= false then
            v1 = HitCamViewport.Value ~= 0
        end
    elseif HitCamViewport ~= nil then
        v1 = false

        if HitCamViewport ~= false then
            v1 = HitCamViewport ~= 0
        end
    else
        v1 = true
    end

    VP1.Visible = v1
    VP2.Visible = v1
    VP3.Visible = v1
    VP4.Visible = v1

    if u57 and u57 ~= vp_3 then
        local v14
        v1 = u57

        if v1.dead then
            v14 = false
        elseif not v1.attached then
            v14 = true
        elseif v1.model.Parent == nil then
            v1.dead = true
            v1.attached = false

            if u57 == v1 then
                u57 = nil
            end

            v14 = false
        elseif v1.folder.Parent ~= nil then
            v14 = true
        else
            v1.dead = true
            v1.attached = false

            if u57 == v1 then
                u57 = nil
            end

            v14 = false
        end

        if v14 then
            if v1 == u57 then
                u57 = nil
            end

            v1.attached = false

            if not v1.orphan then
                v1.model.Parent = nil
                v1.folder.Parent = nil
            else
                v1.dead = true
                v1.model:Destroy()
                v1.folder:Destroy()
            end
        end
    end

    if u57 ~= vp_3 then
        local _next = next
        local Children, Children_2 = VP1:GetChildren()

        for k11, i8 in _next, Children, Children_2 do
            if i8:IsA("Actor") or i8:IsA("Model") or i8:IsA("Folder") then
                i8:Destroy()
            end
        end

        local _next_2 = next
        local Children_3, Children_4 = VP4:GetChildren()

        for k12, i9 in _next_2, Children_3, Children_4 do
            if i9:IsA("Actor") or i9:IsA("Model") or i9:IsA("Folder") then
                i9:Destroy()
            end
        end
    end

    attachViewport(v3, vp_3, VP1, VP4)

    local model = vp_3.model
    u1018.vp4H = vp_3.h
    u1018.vp4T = vp_3.t
    u1018.vp4G = vp_3.g
    u1018.moduleSim = vp_3.moduleSim
    u1018.moduleReal = v3.moduleReal
    u1018.moduleRealSim = v3.moduleRealSim
    local u1042 = nil
    local u1724 = nil
    local u1727 = nil

    if model:FindFirstChild("Hull") and model:FindFirstChild("HullStr") then
        u1042 = model.Hull:FindFirstChild(model.HullStr.Value)
    end

    if model:FindFirstChild("Turret") and model:FindFirstChild("TurretStr") then
        u1724 = model.Turret:FindFirstChild(model.TurretStr.Value)
    end

    if model:FindFirstChild("Gun") and model:FindFirstChild("GunStr") then
        u1727 = model.Gun:FindFirstChild(model.GunStr.Value)
    end

    if u1018.vp4H.PrimaryPart and model.PrimaryPart then
        u1018.h = 1
        u1018.hm = model.PrimaryPart.CFrame:ToObjectSpace(u1018.vp4H.PrimaryPart.CFrame)
    end

    if u1018.vp4T.PrimaryPart and u1724 and u1724.PrimaryPart then
        u1018.t = 1
        u1018.tm = u1724.PrimaryPart.CFrame:ToObjectSpace(u1018.vp4T.PrimaryPart.CFrame)
    end

    if u1018.vp4G.PrimaryPart and u1727 and u1727.PrimaryPart then
        u1018.g = 1
        u1018.gm = u1727.PrimaryPart.CFrame:ToObjectSpace(u1018.vp4G.PrimaryPart.CFrame)
    end

    local function createPart(a1, a2, a3) -- Line: 1263; upvalues: Debris (upval)
        if a1 and a1.Parent then
            local v1 = Instance.new("Part", a1)
            v1.Shape = Enum.PartType.Ball
            v1.Position = a3.CFrame:ToObjectSpace(a2.CFrame).Position
            v1.Anchored = true
            v1.Material = Enum.Material.Neon
            v1.Color = Color3.new(1, 0.5, 0)
            v1.Size = Vector3.new(1, 1, 1)
            local TweenService = game:GetService("TweenService")

            TweenService:Create(
                v1,
                TweenInfo.new(0.8, Enum.EasingStyle.Quad, Enum.EasingDirection.Out, 0, false, 0),
                {Size = Vector3.new(7, 7, 7)}
            ):Play()

            TweenService:Create(
                v1,
                TweenInfo.new(0.8, Enum.EasingStyle.Quad, Enum.EasingDirection.Out, 0, false, 0),
                {Transparency = 1}
            ):Play()

            Debris:AddItem(v1, 0.8)
        end
    end

    local function handleFire(a1, a2, a3, a4) -- Line: 1285; upvalues: createPart (val)
        task.defer(function() -- Line: 1286; upvalues: a1 (val), a2 (val), a4 (val), createPart (upval), a3 (val)
            while a1:GetAttribute("Fire") == 1 do
                if not a2 or not a2.Parent or not a4.isActive then
                    break
                end

                task.defer(function() -- Line: 1288; upvalues: createPart (upval), a2 (upval), a1 (upval), a3 (upval)
                    createPart(a2, a1, a3)
                end)

                task.wait(0.3)
            end

            if a2 and a2.Parent then
                a2:Destroy()
            end
        end)
    end

    for i2, i10 in ipairs(v3.lp) do
        Attribute_3 = i10:GetAttribute("Fire")

        if Attribute_3 == 0 or Attribute_3 == 1 then
            local u1414 = tostring((i10:GetAttribute("PartRef")))

            if not VP2:FindFirstChild(u1414) then
                if Attribute_3 ~= 0 then
                    local u1450 = Instance.new("Folder", VP2)
                    u1450.Name = u1414
                    local HullNode = u1540.HullNode

                    task.defer(function()
                        -- Line: 1286
                        -- upvalues: i10 (val), u1450 (val), u1018 (val), createPart (val), HullNode (val)
                        while i10:GetAttribute("Fire") == 1 do
                            if not u1450 or not u1450.Parent or not u1018.isActive then
                                break
                            end

                            task.defer(function()
                                -- Line: 1288
                                -- upvalues: createPart (upval), u1450 (upval), i10 (upval), HullNode (upval)
                                createPart(u1450, i10, HullNode)
                            end)

                            task.wait(0.3)
                        end

                        if u1450 and u1450.Parent then
                            u1450:Destroy()
                        end
                    end)
                else
                    if u1018.fireConnections[u1414] then
                        u1018.fireConnections[u1414]:Disconnect()
                    end

                    u1018.fireConnections[u1414] = ((i10:GetAttributeChangedSignal("Fire")):Connect(function()
                        -- Line: 1313
                        -- upvalues: VP2 (val), u1414 (val), u1018 (val), i10 (val), u1540 (val), createPart (val)
                        if not VP2:FindFirstChild(u1414) and u1018.isActive then
                            local u10 = Instance.new("Folder", VP2)
                            u10.Name = u1414
                            local u12 = i10
                            local HullNode = u1540.HullNode
                            local u15 = u1018

                            task.defer(function()
                                -- Line: 1286
                                -- upvalues: u12 (val), u10 (val), u15 (val), createPart (upval), HullNode (val)
                                while u12:GetAttribute("Fire") == 1 do
                                    if not u10 or not u10.Parent or not u15.isActive then
                                        break
                                    end

                                    task.defer(function()
                                        -- Line: 1288
                                        -- upvalues: createPart (upval), u10 (upval), u12 (upval), HullNode (upval)
                                        createPart(u10, u12, HullNode)
                                    end)

                                    task.wait(0.3)
                                end

                                if u10 and u10.Parent then
                                    u10:Destroy()
                                end
                            end)
                        end
                    end))
                end
            end
        end
    end

    local u1313 = CFrame.new()
    local u1382 = 0

    pcall(function() -- Line: 1331; upvalues: u1382 (ref), u1540 (val)
        u1382 = u1540.Hull[u1540.HullStr.Value].Config.HzPos.Value.Y
    end)

    local function updateTankPose()
        -- Line: 1335
        -- upvalues: u1540 (val), u32 (upval), Attribute (val), model (val), u1724 (ref), u1042 (ref), u1727 (ref)
        -- upvalues: u1018 (val), u1382 (ref)
        local u12 = if u1540.Parent ~= workspace.Vehicles then
            u32.findLiveChassis("Chassis" .. tostring(Attribute))
        else
            u1540

        if not u12 then
            return
        end

        if model and model.Parent then
            if not model.PrimaryPart then
                if not model:FindFirstChild("HullNode") then
                    local Part = Instance.new("Part")
                    Part.Name = "TempPrimaryPart"
                    Part.Anchored = true
                    Part.CanCollide = false
                    Part.Transparency = 1
                    Part.Size = Vector3.new(1, 1, 1)
                    Part.Parent = model
                    model.PrimaryPart = Part
                else
                    model.PrimaryPart = model.HullNode
                end
            end

            model:SetPrimaryPartCFrame((CFrame.new()))

            if u1724 and u1724.Parent and u1042 and u1042.Parent then
                if not u1724.PrimaryPart then
                    for k, v in pairs(u1724:GetChildren()) do
                        if v:IsA("BasePart") then
                            u1724.PrimaryPart = v
                            break
                        end
                    end

                    if not u1724.PrimaryPart then
                        return
                    end
                end

                pcall(function() -- Line: 1373; upvalues: u1724 (upval), model (upval), u1042 (upval), u12 (val)
                    u1724:SetPrimaryPartCFrame((model.PrimaryPart.CFrame:ToWorldSpace((CFrame.new(u1042.Config.HzPos.Value)))) * (CFrame.Angles(0, math.rad(u12.HullNode.TurretHinge.CurrentAngle), 0)))
                end)

                if u1724:FindFirstChild("Mantlet") and u1724.PrimaryPart then
                    pcall(function() -- Line: 1381; upvalues: u1724 (upval), u12 (val)
                        u1724.Mantlet:SetPrimaryPartCFrame((u1724.PrimaryPart.CFrame:ToWorldSpace((CFrame.new(u1724.Config.VtPos.Value)))) * (CFrame.Angles(math.rad(-u12.Turret.AlignPartVt.HingeConstraint.CurrentAngle), 0, 0)))
                    end)
                end

                if u1727 and u1727.Parent and u1724.PrimaryPart then
                    if not u1727.PrimaryPart then
                        for k2, i in pairs(u1727:GetChildren()) do
                            if i:IsA("BasePart") then
                                u1727.PrimaryPart = i
                                break
                            end
                        end

                        if not u1727.PrimaryPart then
                            return
                        end
                    end

                    pcall(function() -- Line: 1401; upvalues: u1727 (upval), u1724 (upval), u12 (val)
                        u1727:SetPrimaryPartCFrame((u1724.PrimaryPart.CFrame:ToWorldSpace((CFrame.new(u1724.Config.VtPos.Value - u1724.Config.GunPos.Value)))) * (CFrame.Angles(math.rad(-u12.Turret.AlignPartVt.HingeConstraint.CurrentAngle), 0, 0)))
                    end)
                end

                if u1018.hm
                    and u1018.vp4H
                    and u1018.vp4H.Parent
                    and u1018.vp4H.PrimaryPart
                    and model.PrimaryPart then
                    pcall(function() -- Line: 1410; upvalues: u1018 (upval), model (upval)
                        u1018.vp4H:SetPrimaryPartCFrame((model.PrimaryPart.CFrame:ToWorldSpace(u1018.hm)))
                    end)
                end

                if u1018.tm
                    and u1018.vp4T
                    and u1018.vp4T.Parent
                    and u1018.vp4T.PrimaryPart
                    and u1724.PrimaryPart then
                    pcall(function() -- Line: 1416; upvalues: u1018 (upval), u1724 (upval)
                        u1018.vp4T:SetPrimaryPartCFrame((u1724.PrimaryPart.CFrame:ToWorldSpace(u1018.tm)))
                    end)
                end

                if u1018.gm
                    and u1018.vp4G
                    and u1018.vp4G.Parent
                    and u1018.vp4G.PrimaryPart
                    and u1727
                    and u1727.PrimaryPart then
                    pcall(function() -- Line: 1422; upvalues: u1018 (upval), u1727 (upval)
                        u1018.vp4G:SetPrimaryPartCFrame((u1727.PrimaryPart.CFrame:ToWorldSpace(u1018.gm)))
                    end)
                end

                if u12
                    and u12:FindFirstChild("Hull")
                    and u12.Hull:FindFirstChild(u12.HullStr.Value)
                    and (u12.Hull:FindFirstChild(u12.HullStr.Value)):FindFirstChild("Config")
                    and ((u12.Hull:FindFirstChild(u12.HullStr.Value)):FindFirstChild("Config")):FindFirstChild("HzPos") then
                    u1382 = u12.Hull[u12.HullStr.Value].Config.HzPos.Value.Y
                end
            end
        end
    end

    updateTankPose()

    if tostring((typeof(shared.rshc))) == "RBXScriptConnection" then
        shared.rshc:Disconnect()
    end

    local u1286 = {}

    for i3, i11 in ipairs(u1018.moduleSim) do
        v2 = vp_3.live[i11] or vp_3.hidden[i11]
        Attribute_2 = i11:GetAttribute("TotalHealth")

        if v2 and Attribute_2 then
            Name = v2.Name
            table.insert(
                u1286,
                {
                    v = if not vp_3.live[i11] then nil else i11,
                    real = v2,
                    name = Name,
                    thp = Attribute_2,
                    ref = v2:GetAttribute("PartRef"),
                    crew = u35[Name] == true,
                    mesh = i11:IsA("MeshPart"),
                    color = i11:GetAttribute("OriginalColor"),
                    tex = i11:GetAttribute("OriginalTexture"),
                    fuel = string.find(Name, "Fuel Tank") ~= nil,
                    faded = i11:GetAttribute("HitCamFuelFaded") == true,
                }
            )
        end
    end

    local u1188 = {}
    local u1189 = {}
    local u1190 = nil
    local u1191 = nil
    local _shared_2 = shared
    _shared_2.rshc = RunService.Heartbeat:Connect(function(a1)
        -- Line: 1465
        -- upvalues: HitCam (ref), u34 (upval), u58 (upval), u32 (upval), u21 (upval), u57 (upval), VP1 (val), VP2 (val)
        -- upvalues: VP3 (val), VP4 (val), u1191 (ref), u1286 (val), u1018 (val), updateTankPose (val), u1189 (val)
        -- upvalues: TweenService (upval), u1188 (val), createTextLabel (upval), hellowch (upval), u1540 (val)
        -- upvalues: u1190 (ref), u1313 (val), Camera (val), u1382 (ref), Camera_2 (val), Camera_3 (val), Camera_4 (val)
        local v1

        if not (shared.countDown <= 0) and HitCam.Parent then
            local HitCamViewport = shared.HitCamViewport

            if typeof(HitCamViewport) == "Instance" then
                v1 = false

                if HitCamViewport.Value ~= false then
                    v1 = HitCamViewport.Value ~= 0
                end
            elseif HitCamViewport ~= nil then
                v1 = false

                if HitCamViewport ~= false then
                    v1 = HitCamViewport ~= 0
                end
            else
                v1 = true
            end

            if VP1.Visible ~= v1 then
                VP1.Visible = v1
                VP2.Visible = v1
                VP3.Visible = v1
                VP4.Visible = v1
            end

            if v1 ~= u1191 then
                u1191 = v1

                for i, i2 in ipairs(u1286) do
                    i2.shown = nil
                end
            end

            u1018.lastPoseUpdate = u1018.lastPoseUpdate + a1

            if v1 and 0.2 <= u1018.lastPoseUpdate then
                u1018.lastPoseUpdate = 0
                updateTankPose()
            end

            local Labels = HitCam:FindFirstChild("Labels")

            if Labels then
                local label, lowestHP, lowestHPRatio, totalHP, tt, v2, v3, v4, v5, v6, v7
                local v8 = 0
                local v9 = 0

                table.clear(u1189)

                if u1018.isActive then
                    local Attribute, thp, v, v10

                    for i3, j in ipairs(u1286) do
                        Attribute = j.real:GetAttribute("Health")

                        if Attribute then
                            thp = j.thp
                            v3 = Attribute / thp
                            v10 = u1189[j.name]

                            if not v10 then
                                u1189[j.name] = {
                                    lowestHP = Attribute,
                                    lowestHPRatio = v3,
                                    totalHP = thp,
                                    actual = j.real,
                                    isCrew = j.crew,
                                }
                            elseif v3 < v10.lowestHPRatio then
                                v10.lowestHP = Attribute
                                v10.lowestHPRatio = v3
                                v10.totalHP = thp
                            end

                            v = j.v

                            if not (thp <= Attribute) then
                                if v1 and v and j.shown ~= Attribute then
                                    j.shown = Attribute

                                    if j.mesh then
                                        v.TextureID = ""
                                    end

                                    if not (Attribute <= 0) then
                                        v.Color = Color3.fromHSV(v3 / 3, 1, 1)
                                    else
                                        v.Color = Color3.fromRGB(61, 0, 0)
                                    end
                                end

                                if u32.dmgedTbl[j.ref] then
                                    u58[j.real] = true
                                end
                            elseif v1 and v and j.shown ~= "full" then
                                j.shown = "full"

                                if j.color then
                                    v.Color = j.color
                                end

                                if j.mesh and j.tex then
                                    v.TextureID = j.tex
                                end
                            end

                            if v1 and v and j.fuel then
                                if not (Attribute <= 0) then
                                    if Attribute > 0 and j.faded then
                                        j.faded = false
                                        v:SetAttribute("HitCamFuelFaded", nil)

                                        TweenService:Create(
                                            v,
                                            TweenInfo.new(0.4, Enum.EasingStyle.Quad, Enum.EasingDirection.Out),
                                            {Transparency = 0}
                                        ):Play()
                                    end
                                elseif not j.faded then
                                    j.faded = true
                                    v:SetAttribute("HitCamFuelFaded", true)

                                    TweenService:Create(
                                        v,
                                        TweenInfo.new(0.4, Enum.EasingStyle.Quad, Enum.EasingDirection.Out),
                                        {Transparency = 1}
                                    ):Play()
                                elseif Attribute > 0 and j.faded then
                                    j.faded = false
                                    v:SetAttribute("HitCamFuelFaded", nil)

                                    TweenService:Create(
                                        v,
                                        TweenInfo.new(0.4, Enum.EasingStyle.Quad, Enum.EasingDirection.Out),
                                        {Transparency = 0}
                                    ):Play()
                                end
                            end
                        end
                    end
                end

                for k, k2 in pairs(u1189) do
                    if k2.isCrew then
                        v8 = v8 + 1

                        if 0 < k2.lowestHP then
                            v9 = v9 + 1
                        end
                    end
                end

                for k3, n in pairs(u1188) do
                    if not u1189[k3] and n.visible then
                        n.visible = false
                        n.label.Visible = false
                    end
                end

                local v11 = tick() - shared.lasthit <= 2

                for k4, m in pairs(u1189) do
                    v2 = u1188[k4]

                    if not v2 then
                        v3 = Labels:FindFirstChild(k4) or createTextLabel(k4, Labels)
                        v2 = {label = v3, tt = v3.TextTransparency}
                        u1188[k4] = v2
                    end

                    label = v2.label
                    lowestHP = m.lowestHP
                    totalHP = m.totalHP
                    lowestHPRatio = m.lowestHPRatio

                    if not (totalHP <= lowestHP) then
                        if v2.visible ~= true then
                            v2.visible = true
                            label.Visible = true
                        end

                        v6 = if not m.isCrew then "     " else "🧍‍     "
                        v4 = k4 .. v6

                        if v2.text ~= v4 then
                            v2.text = v4
                            label.Text = v4
                        end

                        tt = v2.tt
                        v4 = if m.isCrew then
                            0
                        else
                            if not v11 then
                                math.max(tt - a1 / 0.4, 0)
                            else
                                if not u58[m.actual] then
                                    math.min(tt + a1 / 0.6, 0.5)
                                else
                                    math.max(tt - a1 / 0.4, 0)

                        if v2.ttSet ~= v4 then
                            v2.ttSet = v4
                            label.TextTransparency = v4
                        end

                        v2.tt = v4

                        if not (lowestHP > 0) then
                            v5 = Color3.new(61, 0, 0)
                            v6 = 0
                            v7 = -1
                        else
                            v5 = Color3.fromHSV(lowestHPRatio / 3, 1, 1)
                            v6 = 1
                            v7 = lowestHPRatio * 500
                        end

                        if v2.color ~= v5 then
                            v2.color = v5
                            label.TextColor3 = v5
                        end

                        if v2.stroke ~= v6 then
                            v2.stroke = v6
                            label.TextStrokeTransparency = v6
                        end

                        if v2.order ~= v7 then
                            v2.order = v7
                            label.LayoutOrder = v7
                        end
                    elseif v2.visible ~= false then
                        v2.visible = false
                        label.Visible = false
                    end
                end

                local RightVector = hellowch.Value.RightVector
                local v12 = math.atan2(RightVector.X, RightVector.Z)
                u21 = if not (tick() - shared.lasthit <= 2) then
                    u21 + a1 / 5
                else
                    if u1540:GetAttribute("Dead") then u21 + a1 / 5 else v12
                v11 = math.cos(-1.5707963267948966 + (math.clamp(not u1540:GetAttribute("Dead") and tick() - shared.lasthit - 2 or 1, 0, 1)) * 3.141592653589793 / 2)
                local v13 = v9 .. "/" .. v8 .. " 🙍‍     "

                if v13 ~= u1190 then
                    u1190 = v13
                    v9 = Labels:FindFirstChild("ZZZCrewLeft")

                    if v9 then
                        v9.Text = v13
                    end
                end

                if v1 then
                    v13 = u1313
                        * CFrame.Angles(0, v12 * (1 - v11) + u21 * v11 + -0.7155849933176751, 0)
                        * CFrame.Angles(0, 0.7853981633974483, 0)
                        * CFrame.Angles(-0.17453292519943295, 0, 0)
                    Camera.CFrame = Camera.CFrame:Lerp(CFrame.new(0, u1382, 0) * v13 * CFrame.new(0, 0, v11 * 10 + 25), a1 * 5)
                    Camera_2.CFrame = Camera.CFrame
                    Camera_3.CFrame = Camera.CFrame
                    Camera_4.CFrame = Camera.CFrame
                end
            end

            return
        end

        for k5, i5 in pairs(u34) do
            for k6, i6 in pairs(i5.fireConnections) do
                if typeof(i6) == "RBXScriptConnection" then
                    i6:Disconnect()
                end
            end

            table.clear(i5.fireConnections)

            i5.isActive = false
            i5.sourceChassis = nil
        end

        table.clear(u34)
        table.clear(u58)
        u32.releaseSims()

        shared.lastHitChassisName = nil
        u21 = 0

        if u57 then
            local v14
            v1 = u57

            if v1.dead then
                v14 = false
            elseif not v1.attached then
                v14 = true
            elseif v1.model.Parent == nil then
                v1.dead = true
                v1.attached = false

                if u57 == v1 then
                    u57 = nil
                end

                v14 = false
            elseif v1.folder.Parent ~= nil then
                v14 = true
            else
                v1.dead = true
                v1.attached = false

                if u57 == v1 then
                    u57 = nil
                end

                v14 = false
            end

            if v14 then
                if v1 == u57 then
                    u57 = nil
                end

                v1.attached = false

                if not v1.orphan then
                    v1.model.Parent = nil
                    v1.folder.Parent = nil
                else
                    v1.dead = true
                    v1.model:Destroy()
                    v1.folder:Destroy()
                end
            end
        end

        shared.rshc:Disconnect()
        HitCam:Destroy()
    end)

    return u1018.moduleSim, nil, u1018.moduleReal, u1018.moduleRealSim
end

local function isEnemyChassis(a1) -- Line: 1714; upvalues: LocalPlayer (val)
    local HullNode = a1:FindFirstChild("HullNode")

    if HullNode and HullNode:GetAttribute("waaa") ~= nil and not a1:GetAttribute("Dead") then
        local v1

        if not a1:GetAttribute("Server") and not HullNode:GetAttribute("Server") then
            local v2 = game.Players:FindFirstChild((tostring((HullNode:GetAttribute("Owner")))))
            v1 = false

            if v2 ~= nil then
                v1 = v2.Team ~= LocalPlayer.Team
            end

            return v1
        end

        local Attribute_2 = a1:GetAttribute("team")
        v1 = true

        if Attribute_2 ~= nil then
            v1 = true

            if LocalPlayer.Team ~= nil then
                v1 = Attribute_2 ~= LocalPlayer.Team.Name
            end
        end

        return v1
    end

    return false
end

local function prewarmDone(a1) -- Line: 1727; upvalues: u57 (ref)
    local placed = false

    if a1 ~= nil then
        placed = a1.placed

        if placed then
            local vp = a1.vp
            placed = false

            if vp ~= nil then
                if vp.dead then
                    placed = false
                elseif not vp.attached then
                    placed = true
                elseif vp.model.Parent == nil then
                    vp.dead = true
                    vp.attached = false

                    if u57 == vp then
                        u57 = nil
                    end

                    placed = false
                elseif vp.folder.Parent ~= nil then
                    placed = true
                else
                    vp.dead = true
                    vp.attached = false

                    if u57 == vp then
                        u57 = nil
                    end

                    placed = false
                end

                if placed then
                    placed = false
                    local detailed = vp.detailed
                    local DetailedHitcam = shared.DetailedHitcam

                    if detailed
                        == (if typeof(DetailedHitcam) ~= "Instance" then
                            DetailedHitcam == true
                        else
                            DetailedHitcam.Value == true) then
                        placed = vp.gen == a1.structGen
                    end
                end
            end

            if placed then
                placed = a1.active or os.clock() - a1.lastFull < 6
            end
        end
    end

    return placed
end

local function aimRoom() -- Line: 1731; upvalues: u49 (val), u57 (ref)
    local v1 = 0
    local v2 = false
    local v3 = os.clock()

    for k, v in pairs(u49) do
        v1 = v1 + 1

        if not v.active then
            if not v.vp then
                if 20 <= v3 - v.lastUseAt then
                    v2 = true
                end
            elseif v.vp ~= u57 and 20 <= v3 - v.lastUseAt then
                v2 = true
            end
        end
    end

    local v4 = true

    if not (v1 < 6) then
        v4 = v2
    end

    return v4
end

function u32.prewarm(a1, a2) -- Line: 1743; upvalues: u49 (val), u57 (ref), u51 (val), aimRoom (val)
    if typeof(a1) == "Instance" and a1.Parent == workspace.Vehicles then
        local v1 = u49[a1]
        local placed = false

        if v1 ~= nil then
            placed = v1.placed

            if placed then
                local vp = v1.vp
                placed = false

                if vp ~= nil then
                    if vp.dead then
                        placed = false
                    elseif not vp.attached then
                        placed = true
                    elseif vp.model.Parent == nil then
                        vp.dead = true
                        vp.attached = false

                        if u57 == vp then
                            u57 = nil
                        end

                        placed = false
                    elseif vp.folder.Parent ~= nil then
                        placed = true
                    else
                        vp.dead = true
                        vp.attached = false

                        if u57 == vp then
                            u57 = nil
                        end

                        placed = false
                    end

                    if placed then
                        placed = false
                        local detailed = vp.detailed
                        local DetailedHitcam = shared.DetailedHitcam

                        if detailed
                            == (if typeof(DetailedHitcam) ~= "Instance" then
                                DetailedHitcam == true
                            else
                                DetailedHitcam.Value == true) then
                            placed = vp.gen == v1.structGen
                        end
                    end
                end

                if placed then
                    placed = v1.active or os.clock() - v1.lastFull < 6
                end
            end
        end

        if placed then
            return
        end

        for i, v in ipairs(u51) do
            if v.live == a1 then
                if a2 then
                    v.urgent = true

                    if i > 1 then
                        table.remove(u51, i)
                        table.insert(u51, 1, v)
                    end
                end

                return
            end
        end

        if not a2 and not u49[a1] and not aimRoom() then
            return
        end

        table.insert(
            u51,
            if not a2 then #u51 + 1 else 1,
            {live = a1, urgent = a2}
        )

        while true do
            if not (#u51 > 4) then
                break
            end

            table.remove(u51)
        end
    end
end

function u32.prewarmShot(a1, a2, a3, a4, a5, a6) -- Line: 1771; upvalues: u32 (val), u49 (val), u57 (ref)
    if typeof(a6) == "Instance" then
        local v1 = u32.findLiveChassis(nil, a6)

        if v1 then
            u32.prewarm(v1, true)
            return
        end
    end

    if typeof(a1) == "Vector3"
        and typeof(a2) == "Vector3"
        and not (a2.Magnitude < 1e-06)
        and type(a5) == "table" then
        local DetailedHitcam, HullNode, detailed, placed, v2, v3, v4, vp
        local Unit = a2.Unit
        local v5 = math.max((tonumber(a3) or 0) * 3.57, 1)
        local v6 = tonumber(a4) or 0
        local v7 = nil
        local v8 = nil

        for i, v in ipairs(a5) do
            v2 = u49[v]
            placed = false

            if v2 ~= nil then
                placed = v2.placed

                if placed then
                    vp = v2.vp
                    placed = false

                    if vp ~= nil then
                        if vp.dead then
                            placed = false
                        elseif not vp.attached then
                            placed = true
                        elseif vp.model.Parent == nil then
                            vp.dead = true
                            vp.attached = false

                            if u57 == vp then
                                u57 = nil
                            end

                            placed = false
                        elseif vp.folder.Parent ~= nil then
                            placed = true
                        else
                            vp.dead = true
                            vp.attached = false

                            if u57 == vp then
                                u57 = nil
                            end

                            placed = false
                        end

                        if placed then
                            placed = false
                            detailed = vp.detailed
                            DetailedHitcam = shared.DetailedHitcam

                            if detailed
                                == (if typeof(DetailedHitcam) ~= "Instance" then
                                    DetailedHitcam == true
                                else
                                    DetailedHitcam.Value == true) then
                                placed = vp.gen == v2.structGen
                            end
                        end
                    end

                    if placed then
                        placed = v2.active or os.clock() - v2.lastFull < 6
                    end
                end
            end

            if not placed then
                HullNode = v:FindFirstChild("HullNode")

                if HullNode then
                    v2 = HullNode.Position - a1
                    v3 = v2:Dot(Unit)

                    if v3 > 0 then
                        v4 = v3 / v5
                        v4 = (v2 - Unit * v3 + Vector3.new(0, 0.5 * v6 * v4 * v4, 0)).Magnitude
                            / (20 + v3 * 0.02)

                        if v4 < 1 then
                            if not v8 or v4 < v8 then
                                v7 = v
                                v8 = v4
                            end
                        end
                    end
                end
            end
        end

        if v7 then
            u32.prewarm(v7, true)
        end
    end
end

local function aimScan(a1, a2, a3, a4, a5) -- Line: 1808; upvalues: isEnemyChassis (val)
    local HullNode, v1, v2, v3
    local v4, v5, v6, v7, v8 = a4, a5, a3, a1, a2

    for i, v in ipairs(workspace.Vehicles:GetChildren()) do
        if v.Name ~= v6 then
            HullNode = v:FindFirstChild("HullNode")

            if HullNode then
                v1 = HullNode.Position - v7
                v2 = v1:Dot(v8)

                if v2 > 0 and v2 < 15000 then
                    v3 = (v1 - v8 * v2).Magnitude / (25 + v2 * 0.03)

                    if v3 < 1 then
                        if not v5 then
                            if isEnemyChassis(v) then
                                v4 = v
                                v5 = v3
                            end
                        elseif v3 < v5 and isEnemyChassis(v) then
                            v4 = v
                            v5 = v3
                        end
                    end
                end
            end
        end
    end

    return v4, v5
end

local function aimWatch() -- Line: 1827; upvalues: LocalPlayer (val), aimScan (val), u55 (ref), u56 (ref), u32 (val)
    local v1, v2
    local Attribute = LocalPlayer:GetAttribute("CrewChassis") or "Chassis" .. LocalPlayer.Name

    if not workspace.Vehicles:FindFirstChild(Attribute) then
        return
    end

    local v3 = nil
    local v4 = nil
    local gunBrick = shared.gunBrick

    if typeof(gunBrick) == "Instance" and gunBrick:IsA("BasePart") and gunBrick.Parent then
        v1, v2 = aimScan(gunBrick.Position, gunBrick.CFrame.LookVector, Attribute, v3, v4)
        v3 = v1
        v4 = v2
    end

    local CurrentCamera = workspace.CurrentCamera

    if CurrentCamera then
        v1, v2 = aimScan(CurrentCamera.CFrame.Position, CurrentCamera.CFrame.LookVector, Attribute, v3, v4)
        v3 = v1
    end

    if not v3 or v3 ~= u55 then
        u55 = v3
        u56 = if not v3 then 0 else 1
    else
        u56 = u56 + 1
    end

    if v3 and u56 >= 2 then
        u32.prewarm(v3, false)
    end
end

local function prewarmStep(a1)
    -- Line: 1852
    -- upvalues: u51 (val), u53 (ref), u49 (val), aimRoom (val), buildEntry (val), placeSim (val), u57 (ref)
    -- upvalues: buildViewport (val), syncSim (val), dropEntry (val)
    local v1 = u51[1]

    if v1 and not (a1 - u53 < 0.1) then
        local live = v1.live

        if live.Parent ~= workspace.Vehicles then
            table.remove(u51, 1)
            return
        end

        u53 = a1
        local v2 = u49[live]

        if not v2 then
            if not v1.urgent and not aimRoom() then
                table.remove(u51, 1)
                return
            end

            if not buildEntry(live) then
                table.remove(u51, 1)
            end

            return
        end

        if not v2.placed then
            if not placeSim(v2, false) then
                table.remove(u51, 1)
            end

            return
        end

        local vp = v2.vp
        local v3 = false

        if vp ~= nil then
            if vp.dead then
                v3 = false
            elseif not vp.attached then
                v3 = true
            elseif vp.model.Parent == nil then
                vp.dead = true
                vp.attached = false

                if u57 == vp then
                    u57 = nil
                end

                v3 = false
            elseif vp.folder.Parent ~= nil then
                v3 = true
            else
                vp.dead = true
                vp.attached = false

                if u57 == vp then
                    u57 = nil
                end

                v3 = false
            end

            if v3 then
                v3 = false
                local detailed = vp.detailed
                local DetailedHitcam = shared.DetailedHitcam

                if detailed
                    == (if typeof(DetailedHitcam) ~= "Instance" then
                        DetailedHitcam == true
                    else
                        DetailedHitcam.Value == true) then
                    v3 = vp.gen == v2.structGen
                end
            end
        end

        if v3 then
            table.remove(u51, 1)

            if not v2.active then
                v3 = a1 - v2.lastFull

                if v3 >= 6 then
                    if not pcall(syncSim, v2) then
                        dropEntry(v2)
                        return
                    end

                    v2.active = false
                    local sp = v2.sp
                    local st = v2.st
                    local v4 = #sp

                    for i = 1, v4 do
                        v3 = st[i]

                        if v3.query then
                            sp[i].CanQuery = false
                            v3.query = false
                        end
                    end
                end
            end

            return
        end

        local vp_2 = v2.vp
        local v5 = false

        if vp_2 ~= nil then
            if vp_2.dead then
                v5 = false
            elseif not vp_2.attached then
                v5 = true
            elseif vp_2.model.Parent == nil then
                vp_2.dead = true
                vp_2.attached = false

                if u57 == vp_2 then
                    u57 = nil
                end

                v5 = false
            elseif vp_2.folder.Parent ~= nil then
                v5 = true
            else
                vp_2.dead = true
                vp_2.attached = false

                if u57 == vp_2 then
                    u57 = nil
                end

                v5 = false
            end

            if v5 then
                v5 = false
                local detailed_2 = vp_2.detailed
                local DetailedHitcam_2 = shared.DetailedHitcam

                if detailed_2
                    == (if typeof(DetailedHitcam_2) ~= "Instance" then
                        DetailedHitcam_2 == true
                    else
                        DetailedHitcam_2.Value == true) then
                    v5 = vp_2.gen == v2.structGen
                end
            end
        end

        if not v5 then
            if v2.vp then
                local vp_3 = v2.vp

                if vp_3 == u57 then
                    local v6

                    if vp_3.dead then
                        v6 = false
                    elseif not vp_3.attached then
                        v6 = true
                    elseif vp_3.model.Parent == nil then
                        vp_3.dead = true
                        vp_3.attached = false

                        if u57 == vp_3 then
                            u57 = nil
                        end

                        v6 = false
                    elseif vp_3.folder.Parent ~= nil then
                        v6 = true
                    else
                        vp_3.dead = true
                        vp_3.attached = false

                        if u57 == vp_3 then
                            u57 = nil
                        end

                        v6 = false
                    end

                    if v6 then
                        vp_3.orphan = true
                    elseif not vp_3.dead then
                        vp_3.dead = true
                        vp_3.model:Destroy()
                        vp_3.folder:Destroy()
                    end
                elseif not vp_3.dead then
                    vp_3.dead = true
                    vp_3.model:Destroy()
                    vp_3.folder:Destroy()
                end

                v2.vp = nil
            end

            local DetailedHitcam_3 = shared.DetailedHitcam
            v2.vp = buildViewport(v2, if typeof(DetailedHitcam_3) ~= "Instance" then DetailedHitcam_3 == true else DetailedHitcam_3.Value == true)
        end

        if not v2.vp then
            table.remove(u51, 1)
        end
    end
end

if RunService:IsClient() and LocalPlayer then
    workspace.Vehicles.ChildRemoved:Connect(function(a1) -- Line: 1898; upvalues: u49 (val), dropEntry (val)
        local v1 = u49[a1]

        if v1 then
            dropEntry(v1)
        end
    end)

    local u124 = false
    local u125 = false

    RunService.Heartbeat:Connect(function()
        -- Line: 1906
        -- upvalues: u54 (ref), aimWatch (val), u124 (ref), u51 (val), prewarmStep (val), u125 (ref)
        local v1 = os.clock()

        if 0.25 <= v1 - u54 then
            u54 = v1
            local success, err = pcall(aimWatch)

            if not success and not u124 then
                u124 = true
                warn("[HitCam] aim prewarm failed: " .. tostring(err))
            end
        end

        if u51[1] then
            local success_2, err_2 = pcall(prewarmStep, v1)

            if not success_2 then
                table.remove(u51, 1)

                if not u125 then
                    u125 = true
                    warn("[HitCam] prewarm failed: " .. tostring(err_2))
                end
            end
        end
    end)
end

return u32