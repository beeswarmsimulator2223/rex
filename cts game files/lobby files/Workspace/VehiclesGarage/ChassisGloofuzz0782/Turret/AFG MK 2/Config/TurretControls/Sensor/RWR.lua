-- Script path: game:GetService("Workspace").VehiclesGarage.ChassisGloofuzz0782.Turret["AFG MK 2"].Config.TurretControls.Sensor.RWR
-- Decompile time: 66.94 ms

local v1 = {}
local LocalPlayer = game:GetService("Players").LocalPlayer
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local RunService = game:GetService("RunService")
local CollectionService = game:GetService("CollectionService")
local acos = math.acos
local deg = math.deg
local clamp = math.clamp

local function hasLineOfSight(a1, a2, a3, a4) -- Line: 17; upvalues: CollectionService (val)
    local v1 = a2 - a1
    local Magnitude = v1.Magnitude
    local v2 = {a3, a4}

    for i, j in CollectionService:GetTagged("SmokeObj") do
        v2[#v2 + 1] = j
    end

    local v3 = RaycastParams.new()
    v3.ExcludeInstances = v2
    v3.IgnoreWater = true
    v2 = workspace:Raycast(a1, v1, v3)
    local Instance_2 = v2 and v2.Instance
    local Position = v2 and v2.Position or a1 + v1

    return not (Instance_2 and (Position - a1).Magnitude < Magnitude)
end

local function inPyramidSector(a1, a2) -- Line: 33; upvalues: deg (val)
    local Attribute = a1:GetAttribute("HzSect")
    local Attribute_2 = a1:GetAttribute("VtSect")
    local Attribute_3 = a1:GetAttribute("Range")

    if Attribute and Attribute_2 and Attribute_3 then
        local CFrame_2 = a1.CFrame
        local v1 = a2 - CFrame_2.Position
        local Magnitude = v1.Magnitude

        if Attribute_3 * 3.57 <= Magnitude then
            return false
        end

        local v2 = CFrame_2:VectorToObjectSpace(v1)

        if Attribute_2
            < math.abs((deg((math.atan2(v2.Y, (math.sqrt(v2.X * v2.X + v2.Z * v2.Z))))))) then
            return false
        end

        if Attribute >= 180 then
            return true
        end

        if 0 <= v2.Z then
            return false
        end

        return math.abs((deg((math.atan2(v2.X, -v2.Z))))) <= Attribute
    end

    return false
end

local function flatten(a1, a2) -- Line: 54
    local v1 = math.sqrt(a1 * a1 + a2 * a2)

    if v1 == 0 then
        return 0, 1
    end

    return a1 / v1, a2 / v1
end

local function radarPaintsSensor(a1, a2, a3) -- Line: 60; upvalues: clamp (val), acos (val), deg (val)
    local v1 = a1.Name == "APS Radar"
    local Attribute = a1:GetAttribute("GateWidth")
        or a1:GetAttribute("FOV") or (if not v1 then 3 else 10)
    local Attribute_2 = a1:GetAttribute("Range") or (if not v1 then 2 else 1)
    local CFrame_2 = a1.CFrame
    local Position = CFrame_2.Position
    local v2 = a3.X - Position.X
    local v3 = a3.Z - Position.Z
    local v4 = v2 * v2 + v3 * v3
    local v5 = Attribute_2 * 3570

    if v4 ~= 0 and not (v5 * v5 <= v4) then
        local v6, v7, v8, v9
        v5 = math.sqrt(v2 * v2 + v3 * v3)

        if v5 ~= 0 then
            v6 = v2 / v5
            v7 = v3 / v5
        else
            v6 = 0
            v7 = 1
        end

        local LookVector = CFrame_2.LookVector
        local X = LookVector.X
        local Z = LookVector.Z
        v2 = math.sqrt(X * X + Z * Z)

        if v2 ~= 0 then
            v8 = X / v2
            v9 = Z / v2
        else
            v8 = 0
            v9 = 1
        end

        v3 = clamp(v6 * v8 + v7 * v9, -1, 1)

        if deg((acos(v3))) <= Attribute then
            return true
        end

        if a2 then
            local v10, v11
            local LookVector_2 = a2.LookVector
            local X_2 = LookVector_2.X
            local Z_2 = LookVector_2.Z
            local v12 = math.sqrt(X_2 * X_2 + Z_2 * Z_2)

            if v12 ~= 0 then
                v10 = X_2 / v12
                v11 = Z_2 / v12
            else
                v10 = 0
                v11 = 1
            end

            if (v10 * v7 - v11 * v6) * (v8 * v7 - v9 * v6) < 0 then
                if not (v3 > 0) and not (0 < (clamp(v6 * v10 + v7 * v11, -1, 1))) then
                    return false
                end

                return true
            end
        end

        return false
    end

    return false
end

local function missilePaintsSensor(a1, a2) -- Line: 92; upvalues: clamp (val), acos (val), deg (val)
    local SeekerHead = a1:FindFirstChild("SeekerHead")

    if SeekerHead and SeekerHead:IsA("Attachment") then
        local Attribute = a1:GetAttribute("FoV") or a1:GetAttribute("FOV")

        if not Attribute then
            return false
        end

        local v1 = Attribute * 0.5
        local v2 = a2 - SeekerHead.WorldPosition

        if v2.Magnitude < 0.001 then
            return true
        end

        return deg((acos((clamp(SeekerHead.WorldCFrame.LookVector:Dot(v2.Unit), -1, 1)))))
            <= v1
    end

    return false
end

local u30 = {"radarsource", "apssource"}
local u33 = {}
local u34 = {}

local function findVehicle(a1) -- Line: 110
    if a1.Parent == workspace.Vehicles then
        return a1
    end

    local Parent = a1.Parent

    while Parent do
        if Parent == workspace then
            break
        end

        if Parent.Parent == workspace.Vehicles then
            return Parent
        end

        Parent = Parent.Parent
    end

    return nil
end

local function addEmitter(a1) -- Line: 120; upvalues: u33 (val), findVehicle (val), CollectionService (val)
    if u33[a1] or not a1:IsA("BasePart") then
        return
    end

    local v1 = findVehicle(a1)

    if not v1 then
        return
    end

    u33[a1] = {part = a1, vehicle = v1, isAPS = CollectionService:HasTag(a1, "apssource")}
end

local function removeEmitter(a1) -- Line: 128; upvalues: u30 (val), CollectionService (val), u33 (val)
    for i, j in u30 do
        if CollectionService:HasTag(a1, j) then
            return
        end
    end

    u33[a1] = nil
end

local function addMissile(a1) -- Line: 135; upvalues: u34 (val)
    if u34[a1] or not a1:IsA("BasePart") or a1:GetAttribute("SeekerType") ~= "ARH" then
        return
    end

    u34[a1] = {isMissile = true, part = a1, vehicle = a1}
end

local function removeMissile(a1) -- Line: 142; upvalues: u34 (val)
    u34[a1] = nil
end

local u40 = {}
local u41 = false

local function armEmitterWatch()
    -- Line: 149
    -- upvalues: u41 (ref), u30 (val), CollectionService (val), addEmitter (val), u40 (val), removeEmitter (val)
    -- upvalues: addMissile (val), removeMissile (val)
    if u41 then
        return
    end

    u41 = true
    local v1 = nil
    local v2 = nil

    for i, j in u30, v1, v2 do
        for k, n in CollectionService:GetTagged(j) do
            addEmitter(n)
        end

        table.insert(u40, ((CollectionService:GetInstanceAddedSignal(j)):Connect(addEmitter)))
        table.insert(u40, ((CollectionService:GetInstanceRemovedSignal(j)):Connect(removeEmitter)))
    end

    for m, i5 in CollectionService:GetTagged("ATGMShell") do
        addMissile(i5)
    end

    table.insert(u40, ((CollectionService:GetInstanceAddedSignal("ATGMShell")):Connect(addMissile)))
    table.insert(u40, ((CollectionService:GetInstanceRemovedSignal("ATGMShell")):Connect(removeMissile)))
end

local function disarmEmitterWatch() -- Line: 162; upvalues: u40 (val), u33 (val), u34 (val), u41 (ref)
    for i, v in ipairs(u40) do
        v:Disconnect()
    end

    table.clear(u40)
    table.clear(u33)
    table.clear(u34)

    u41 = false
end

local function buildEmitterList(a1, a2) -- Line: 172; upvalues: u33 (val), u34 (val)
    local v1 = {}
    local v2 = nil
    local v3 = nil
    local v4, v5 = a1, a2

    for i, j in u33, v2, v3 do
        if i.Parent
            and j.vehicle.Parent
            and j.vehicle ~= v4
            and not j.vehicle:GetAttribute("Dead")
            and 0 < (i:GetAttribute("Health") or 0) then
            if v5 or not j.isAPS then
                if j.isAPS or i:GetAttribute("Active") == true then
                    v1[#v1 + 1] = j
                end
            end
        end
    end

    for k, n in u34 do
        if k.Parent and k:GetAttribute("SeekerType") == "ARH" then
            v1[#v1 + 1] = n
        end
    end

    return v1
end

local function resolveSound(a1, a2) -- Line: 194; upvalues: LocalPlayer (val), ReplicatedStorage (val)
    local v1 = LocalPlayer.PlayerGui.Warnings:FindFirstChild(a2)

    if v1 then
        return v1
    end

    local v2 = (a1:FindFirstChild(a2, true) or ReplicatedStorage:WaitForChild(a2)):Clone()

    if a2 == "RWR_SOUND" and shared.rwr_vol then
        v2.Volume = shared.rwr_vol
    end

    v2.Parent = LocalPlayer.PlayerGui.Warnings

    return v2
end

local function radarBand(a1) -- Line: 214
    if not a1 then
        return nil
    end

    if a1 >= 500 then
        return "A"
    end

    if a1 >= 250 then
        return "B"
    end

    if a1 >= 150 then
        return "C"
    end

    if a1 >= 80 then
        return "D"
    end

    if a1 >= 40 then
        return "E"
    end

    if a1 >= 25 then
        return "F"
    end

    if a1 >= 15 then
        return "G"
    end

    if a1 >= 8 then
        return "H"
    end

    if a1 >= 4 then
        return "I"
    end

    if a1 >= 1 then
        return "J"
    end

    if a1 >= 0.3 then
        return "K"
    end

    if a1 >= 0.1 then
        return "L"
    end

    return "M"
end

local u47 = {}

local function abbreviate(a1) -- Line: 232; upvalues: u47 (val)
    local v1, v2, v3, v4, v5, v6, v7

    if u47[a1] then
        return u47[a1]
    end

    local v8 = {}

    for i in string.gmatch(a1, "[%w]+") do
        v8[#v8 + 1] = i
    end

    local function fromMixed(a1) -- Line: 238
        local v1 = string.match(a1, "^%a+")
        local v2 = string.match(a1, "%d+")

        if v1 and v2 then
            if #v1 + #v2 <= 3 then
                return string.upper(v1 .. v2)
            end

            return string.upper((string.sub(v1, 1, 1)) .. v2)
        end

        return nil
    end

    if not (#v8 >= 2) then
        if not (#v8 >= 2) then
            if not (#v8 >= 2) then
                v5 = v8[1] or a1
                v2 = fromMixed(v5)
                    or string.upper((string.sub(v5, 1, 1)) .. (string.gsub(string.sub(v5, 2), "[aeiouAEIOU]", "")))
                v1 = a1
            else
                v5 = {}
                v6 = nil
                v7 = nil
                v1 = a1

                for j, k in v8, v6, v7 do
                    v3 = string.match(k, "%d+")
                    v4 = #v5 + 1
                    v5[v4] = v3 or string.sub(k, 1, 1)

                    if #table.concat(v5) >= 3 then
                        break
                    end
                end

                v2 = string.upper(table.concat(v5))
            end
        elseif fromMixed(v8[1]) then
            v2 = fromMixed(v8[1])
            v1 = a1
        elseif not (#v8 >= 2) then
            v5 = v8[1] or a1
            v2 = fromMixed(v5)
                or string.upper((string.sub(v5, 1, 1)) .. (string.gsub(string.sub(v5, 2), "[aeiouAEIOU]", "")))
            v1 = a1
        else
            v5 = {}
            v6 = nil
            v7 = nil
            v1 = a1

            for n, m in v8, v6, v7 do
                v3 = string.match(m, "%d+")
                v4 = #v5 + 1
                v5[v4] = v3 or string.sub(m, 1, 1)

                if #table.concat(v5) >= 3 then
                    break
                end
            end

            v2 = string.upper(table.concat(v5))
        end
    elseif not string.match(v8[1], "^%a+$") then
        if not (#v8 >= 2) then
            if not (#v8 >= 2) then
                v5 = v8[1] or a1
                v2 = fromMixed(v5)
                    or string.upper((string.sub(v5, 1, 1)) .. (string.gsub(string.sub(v5, 2), "[aeiouAEIOU]", "")))
                v1 = a1
            else
                v5 = {}
                v6 = nil
                v7 = nil
                v1 = a1

                for i5, i6 in v8, v6, v7 do
                    v3 = string.match(i6, "%d+")
                    v4 = #v5 + 1
                    v5[v4] = v3 or string.sub(i6, 1, 1)

                    if #table.concat(v5) >= 3 then
                        break
                    end
                end

                v2 = string.upper(table.concat(v5))
            end
        elseif fromMixed(v8[1]) then
            v2 = fromMixed(v8[1])
            v1 = a1
        elseif not (#v8 >= 2) then
            v5 = v8[1] or a1
            v2 = fromMixed(v5)
                or string.upper((string.sub(v5, 1, 1)) .. (string.gsub(string.sub(v5, 2), "[aeiouAEIOU]", "")))
            v1 = a1
        else
            v5 = {}
            v6 = nil
            v7 = nil
            v1 = a1

            for i7, i8 in v8, v6, v7 do
                v3 = string.match(i8, "%d+")
                v4 = #v5 + 1
                v5[v4] = v3 or string.sub(i8, 1, 1)

                if #table.concat(v5) >= 3 then
                    break
                end
            end

            v2 = string.upper(table.concat(v5))
        end
    elseif string.match(v8[2], "^%d+$") then
        v5 = v8[1]
        local v9 = v8[2]
        v2 = if not (#v5 + #v9 <= 3) then
            string.upper((string.sub(v9, 1, 3)))
        else
            string.upper(v5 .. v9)
        v1 = a1
    elseif not (#v8 >= 2) then
        if not (#v8 >= 2) then
            v5 = v8[1] or a1
            v2 = fromMixed(v5)
                or string.upper((string.sub(v5, 1, 1)) .. (string.gsub(string.sub(v5, 2), "[aeiouAEIOU]", "")))
            v1 = a1
        else
            v5 = {}
            v6 = nil
            v7 = nil
            v1 = a1

            for i9, i10 in v8, v6, v7 do
                v3 = string.match(i10, "%d+")
                v4 = #v5 + 1
                v5[v4] = v3 or string.sub(i10, 1, 1)

                if #table.concat(v5) >= 3 then
                    break
                end
            end

            v2 = string.upper(table.concat(v5))
        end
    elseif fromMixed(v8[1]) then
        v2 = fromMixed(v8[1])
        v1 = a1
    elseif not (#v8 >= 2) then
        v5 = v8[1] or a1
        v2 = fromMixed(v5)
            or string.upper((string.sub(v5, 1, 1)) .. (string.gsub(string.sub(v5, 2), "[aeiouAEIOU]", "")))
        v1 = a1
    else
        v5 = {}
        v6 = nil
        v7 = nil
        v1 = a1

        for i11, i12 in v8, v6, v7 do
            v3 = string.match(i12, "%d+")
            v4 = #v5 + 1
            v5[v4] = v3 or string.sub(i12, 1, 1)

            if #table.concat(v5) >= 3 then
                break
            end
        end

        v2 = string.upper(table.concat(v5))
    end

    v2 = string.sub(v2, 1, 3)
    u47[v1] = v2

    return v2
end

local function setBlipTransparency(a1, a2) -- Line: 285
    if not a1:IsA("ImageLabel") and not a1:IsA("ImageButton") then
        if not a1:IsA("TextLabel") and not a1:IsA("TextButton") then
            if a1:IsA("Frame") then
                a1.BackgroundTransparency = a2
            end

            return
        end

        a1.TextTransparency = a2

        return
    end

    a1.ImageTransparency = a2
end

local function polarToScreen(a1, a2) -- Line: 295
    local v1 = math.rad(a1 - 90)
    return UDim2.fromScale(0.5 + a2 * 0.5 * math.cos(v1), 0.5 + a2 * 0.5 * math.sin(v1))
end

local function getCamYawVectors() -- Line: 300
    local v1
    _, v1 = workspace.CurrentCamera.CFrame:ToOrientation()
    local v2 = CFrame.Angles(0, v1, 0)

    return v2.RightVector, v2.LookVector
end

function v1.init(a1, a2)
    -- Line: 307
    -- upvalues: armEmitterWatch (val), resolveSound (val), LocalPlayer (val), ReplicatedStorage (val), RunService (val)
    -- upvalues: buildEmitterList (val), missilePaintsSensor (val), hasLineOfSight (val), inPyramidSector (val)
    -- upvalues: radarPaintsSensor (val), clamp (val), deg (val), setBlipTransparency (val), abbreviate (val), u40 (val)
    -- upvalues: u33 (val), u34 (val), u41 (ref)
    local u53, u81
    armEmitterWatch()

    local u4 = 0
    local u5 = 0
    local u6 = {}
    local u7 = {}
    local u8 = {}
    local u9 = {}
    local u10 = {}
    local u11 = 0
    local u12 = {}
    local u13 = {}
    local Notch = script:FindFirstChild("Notch")
    local u19 = {}

    local function getNotch(a1) -- Line: 321; upvalues: u19 (val), Notch (val), a2 (val)
        local v1 = u19[a1]

        if v1 then
            return v1
        end

        if not Notch then
            return nil
        end

        v1 = Notch:Clone()

        for i, j in v1:GetDescendants() do
            if j:IsA("BillboardGui") then
                j.Enabled = true
            end
        end

        v1.Parent = a2
        u19[a1] = v1

        return v1
    end

    local function destroyNotch(a1) -- Line: 334; upvalues: u19 (val)
        local v1 = u19[a1]

        if not v1 then
            return
        end

        v1:Destroy()

        u19[a1] = nil
    end

    local function updateNotchFor(a1) -- Line: 341; upvalues: Notch (val), getNotch (val), a2 (val)
        if not Notch then
            return
        end

        local v1 = getNotch(a1)

        if not v1 then
            return
        end

        local Position = a2.Position
        local Position_2 = a1.Position
        local v2 = Vector3.new(Position_2.X - Position.X, 0, Position_2.Z - Position.Z)

        if v2.Magnitude < 0.001 then
            return
        end

        local Unit = v2.Unit
        v1.WorldCFrame = CFrame.lookAt(Position, Position + (Vector3.new(-Unit.Z, 0, Unit.X)), (Vector3.new(0, 1, 0)))
    end

    local function clearAllNotches() -- Line: 354; upvalues: u19 (val)
        local v1

        for i in u19 do
            v1 = u19[i]

            if v1 then
                v1:Destroy()

                u19[i] = nil
            end
        end
    end

    local u27 = resolveSound(a1, "RWR_SOUND")
    local RWR_TONE = LocalPlayer.PlayerGui.Warnings:FindFirstChild("RWR_TONE")

    if not RWR_TONE then
        local v1 = (a1:FindFirstChild("RWR_TONE", true) or ReplicatedStorage:WaitForChild("RWR_TONE")):Clone()
        v1.Parent = LocalPlayer.PlayerGui.Warnings
        u53 = v1
    else
        u53 = RWR_TONE
    end

    local RWR_CONTACT = LocalPlayer.PlayerGui.Warnings:FindFirstChild("RWR_CONTACT")

    if not RWR_CONTACT then
        local v2 = (a1:FindFirstChild("RWR_CONTACT", true) or ReplicatedStorage:WaitForChild("RWR_CONTACT")):Clone()
        v2.Parent = LocalPlayer.PlayerGui.Warnings
        u81 = v2
    else
        u81 = RWR_CONTACT
    end

    u27.SoundGroup = game.SoundService.Unaffected
    u53.SoundGroup = game.SoundService.Unaffected
    u81.SoundGroup = game.SoundService.Unaffected
    local Container = script:FindFirstChild("Container")
    local Contact = Container

    if Contact then
        Contact = Container:FindFirstChild("Contact", true)
    end

    local u118 = nil
    local u136 = nil
    local u153 = nil
    local u160 = nil

    if Container then
        u118 = Instance.new("ScreenGui")
        u118.Name = "RWRDisplay"
        u118.ResetOnSpawn = false
        u118.IgnoreGuiInset = true
        u118.Enabled = false
        u118.Parent = LocalPlayer:WaitForChild("PlayerGui")
        local v3 = Container:Clone()
        v3.Parent = u118
        u136 = v3:FindFirstChild("Scope", true) or v3
        local Contact_2 = u136:FindFirstChild("Contact", true)
        local Grid = u136:FindFirstChild("Grid", true)
        u153 = Grid and Grid:FindFirstChild("Line")
        u160 = u136:FindFirstChild("Tracks", true) or u136

        if Contact_2 then
            Contact_2.Visible = false
        end

        if u153 then
            u153.Visible = false
        end
    end

    local function getBlip(a1) -- Line: 386; upvalues: u12 (val), u136 (ref), Contact (val), u153 (ref), u160 (ref)
        local v1 = u12[a1]

        if not v1 and u136 and Contact then
            local v2 = {lastPing = 0, contact = Contact:Clone()}
            v2.line = u153 and u153:Clone() or nil
            v1 = v2
            v1.contact.Visible = false
            v1.contact.Parent = u160

            if v1.line then
                v1.line.Visible = false
                v1.line.Parent = u153.Parent
            end

            u12[a1] = v1

            return v1
        end

        return v1
    end

    local function destroyBlip(a1) -- Line: 404; upvalues: u12 (val)
        local v1 = u12[a1]

        if not v1 then
            return
        end

        if v1.contact then
            v1.contact:Destroy()
        end

        if v1.line then
            v1.line:Destroy()
        end

        u12[a1] = nil
    end

    local function hideAllBlips() -- Line: 412; upvalues: u12 (val)
        local v1 = nil
        local v2 = nil

        for i, j in u12, v1, v2 do
            if j.contact then
                j.contact.Visible = false
            end

            if j.line then
                j.line.Visible = false
            end
        end
    end

    local function setTone(a1) -- Line: 419; upvalues: u53 (val)
        if a1 and not u53.IsPlaying then
            u53:Play()
            return
        end

        if not a1 and u53.IsPlaying then
            u53:Stop()
        end
    end

    local function silence() -- Line: 427; upvalues: u7 (val), u8 (val), u9 (val), u12 (val), u53 (val), u19 (val)
        local v1
        table.clear(u7)
        table.clear(u8)
        table.clear(u9)

        local v2 = nil
        local v3 = nil

        for i, j in u12, v2, v3 do
            if j.contact then
                j.contact.Visible = false
            end

            if j.line then
                j.line.Visible = false
            end
        end

        if u53.IsPlaying then
            u53:Stop()
        end

        for k in u19 do
            v1 = u19[k]

            if v1 then
                v1:Destroy()

                u19[k] = nil
            end
        end
    end

    local v4 = RunService.Heartbeat:Connect(function()
        -- Line: 436
        -- upvalues: a1 (val), u7 (val), u8 (val), u9 (val), u12 (val), u53 (val), u19 (val), a2 (val), u4 (ref)
        -- upvalues: u5 (ref), u13 (ref), buildEmitterList (upval), u6 (val), u10 (val), missilePaintsSensor (upval)
        -- upvalues: hasLineOfSight (upval), inPyramidSector (upval), radarPaintsSensor (upval), u81 (val), u136 (ref)
        -- upvalues: getBlip (val), clamp (upval), deg (upval), setBlipTransparency (upval), abbreviate (upval)
        -- upvalues: u11 (ref), u118 (ref), updateNotchFor (val), u27 (val)
        local v1, v2, v3

        if a1 and not a1:GetAttribute("Dead") then
            if a1:GetAttribute("BatteryOut") == true then
                table.clear(u7)
                table.clear(u8)
                table.clear(u9)

                v1 = nil
                v2 = nil

                for i21, i22 in u12, v1, v2 do
                    if i22.contact then
                        i22.contact.Visible = false
                    end

                    if i22.line then
                        i22.line.Visible = false
                    end
                end

                if u53.IsPlaying then
                    u53:Stop()
                end

                for i23 in u19 do
                    v3 = u19[i23]

                    if v3 then
                        v3:Destroy()

                        u19[i23] = nil
                    end
                end

                return
            end

            if a2 and a2.Parent then
                local v4 = a2:GetAttribute("Health") or 0

                if not (v4 <= 0) then
                    local Attribute, Attribute_2, Ident, Model, Turret, contact, part, v5, v6, v7, v8, v9, v10, v11,
                        v12, v13, v14, v15
                    v4 = tick()

                    if v4 - u4 < 0.01 then
                        return
                    end

                    u4 = v4
                    v1 = v4 - u5

                    if v1 >= 0.5 then
                        u5 = v4
                        u13 = buildEmitterList(a1, a2:GetAttribute("SIGINT"))
                        v1 = {}

                        for i, j in u13 do
                            v1[j.part] = true
                        end

                        for k in u6 do
                            if not v1[k] then
                                u6[k] = nil
                            end
                        end

                        for n in u7 do
                            if not v1[n] then
                                u7[n] = nil
                            end
                        end

                        for m in u8 do
                            if not v1[m] then
                                u8[m] = nil
                            end
                        end

                        for i5 in u9 do
                            if not v1[i5] then
                                u9[i5] = nil
                            end
                        end

                        for i6 in u10 do
                            if not v1[i6] then
                                u10[i6] = nil
                            end
                        end

                        v12 = nil
                        v13 = nil

                        for i7 in u12, v12, v13 do
                            if not v1[i7] then
                                v14 = u12[i7]

                                if v14 then
                                    if v14.contact then
                                        v14.contact:Destroy()
                                    end

                                    if v14.line then
                                        v14.line:Destroy()
                                    end

                                    u12[i7] = nil
                                end
                            end
                        end

                        for i8 in u19 do
                            if not v1[i8] then
                                v14 = u19[i8]

                                if v14 then
                                    v14:Destroy()

                                    u19[i8] = nil
                                end
                            end
                        end
                    end

                    local Position = a2.Position
                    v2 = false
                    v12 = false
                    _, v15 = workspace.CurrentCamera.CFrame:ToOrientation()
                    v14 = CFrame.Angles(0, v15, 0)
                    local RightVector = v14.RightVector
                    local LookVector = v14.LookVector
                    local v16 = a2:GetAttribute("AngularRes") or 10
                    v14 = {}
                    local v17 = nil
                    local v18 = nil

                    for i9, i10 in u13, v17, v18 do
                        part = i10.part

                        if not i10.isMissile then
                            v6 = part.Parent
                                and inPyramidSector(a2, part.Position)
                                    and radarPaintsSensor(part, u6[part], Position)
                                        and hasLineOfSight(Position, part.Position, a1, i10.vehicle)
                        else
                            v6 = part.Parent
                                and missilePaintsSensor(part, Position)
                                    and hasLineOfSight(Position, part.Position, a1, part)
                        end

                        v8 = u7[part]

                        if v6 then
                            if not v8 then
                                u7[part] = v4

                                if u81 and not u10[part] then
                                    u10[part] = true
                                    u81:Play()
                                end
                            end

                            u8[part] = v4
                        elseif u8[part] and 0.05 < v4 - u8[part] then
                            u7[part] = nil
                            u8[part] = nil
                        end

                        v7 = u7[part]
                        v8 = v7 and 0.5 <= v4 - v7

                        if v8 then
                            v2 = true
                        end

                        if v6 and not v8 and 0.1 <= v4 - (u9[part] or 0) then
                            u9[part] = v4
                            v12 = true
                        end

                        if u136 and part.Parent then
                            v7 = getBlip(part)

                            if v7 then
                                if v6 then
                                    v7.lastPing = v4
                                end

                                v10 = (v4 - v7.lastPing) / 0.6
                                v9 = clamp(v10, 0, 1)

                                if not (v9 < 1) then
                                    v7.contact.Visible = false

                                    if v7.line then
                                        v7.line.Visible = false
                                    end
                                else
                                    v10 = part.Position - Position
                                    v11 = math.atan2(RightVector:Dot(v10), (LookVector:Dot(v10)))
                                    v10 = deg(v11)
                                    v14[#v14 + 1] = {
                                        emitter = part,
                                        vehicle = i10.vehicle,
                                        blip = v7,
                                        az = v10,
                                        fade = v9,
                                        locked = v8,
                                        isMissile = i10.isMissile,
                                    }
                                end
                            end
                        end

                        u6[part] = part.CFrame
                    end

                    table.sort(
                        v14,
                        function(a1, a2) -- Line: 538
                            if a1.locked ~= a2.locked then
                                return a1.locked
                            end

                            return a1.fade < a2.fade
                        end
                    )

                    v3 = a2:GetAttribute("Advanced")
                    v13 = {}
                    v17 = nil
                    v18 = nil

                    for i11, i12 in v14, v17, v18 do
                        v5 = nil

                        if not i12.isMissile then
                            for i13, i14 in v13 do
                                if not i14.isMissile
                                    and math.abs((i12.az - i14.az + 540) % 360 - 180)
                                        <= v16 then
                                    v5 = i14
                                    break
                                end
                            end
                        end

                        if not v5 then
                            v13[#v13 + 1] = i12
                            v6 = if not i12.isMissile then 0.83 else 0.83
                            contact = i12.blip.contact
                            v10 = math.rad(i12.az - 90)
                            contact.Position = UDim2.fromScale(0.5 + v6 * 0.5 * math.cos(v10), 0.5 + v6 * 0.5 * math.sin(v10))

                            setBlipTransparency(i12.blip.contact, i12.fade)

                            i12.blip.contact.Visible = true
                            Ident = i12.blip.contact:FindFirstChild("Ident")

                            if Ident and Ident:IsA("TextLabel") then
                                if i12.isMissile then
                                    v7 = "M"
                                elseif not v3 then
                                    Attribute = i12.emitter:GetAttribute("Band")

                                    if not Attribute then
                                        Attribute_2 = i12.emitter:GetAttribute("Range")
                                        Attribute = (if Attribute_2 then
                                            if not (Attribute_2 >= 500) then
                                                if not (Attribute_2 >= 250) then
                                                    if not (Attribute_2 >= 150) then
                                                        if not (Attribute_2 >= 80) then
                                                            if not (Attribute_2 >= 40) then
                                                                if not (Attribute_2 >= 25) then
                                                                    if not (Attribute_2 >= 15) then
                                                                        if not (Attribute_2 >= 8) then
                                                                            if not (Attribute_2 >= 4) then
                                                                                if not (Attribute_2 >= 1) then
                                                                                    if not (Attribute_2 >= 0.3) then
                                                                                        if not (Attribute_2
                                                                                            >= 0.1) then
                                                                                            "M"
                                                                                        else
                                                                                            "L"
                                                                                    else
                                                                                        "K"
                                                                                else
                                                                                    "J"
                                                                            else
                                                                                "I"
                                                                        else
                                                                            "H"
                                                                    else
                                                                        "G"
                                                                else
                                                                    "F"
                                                            else
                                                                "E"
                                                        else
                                                            "D"
                                                    else
                                                        "C"
                                                else
                                                    "B"
                                            else
                                                "A"
                                        else
                                            nil)
                                            or "?"
                                    end

                                    v7 = Attribute
                                else
                                    v7 = i12.emitter:GetAttribute("Type")

                                    if not v7 and i12.vehicle then
                                        Turret = i12.vehicle:FindFirstChild("Turret")
                                        Model = Turret and Turret:FindFirstChildWhichIsA("Model")

                                        if Model then
                                            v7 = abbreviate(Model.Name)
                                        end
                                    end
                                end

                                if v7 then
                                    Ident.Text = v7
                                end
                            end

                            if i12.blip.line then
                                if not i12.locked then
                                    i12.blip.line.Visible = false
                                else
                                    i12.blip.line.Rotation = i12.az
                                    i12.blip.line.Visible = true
                                end
                            end
                        else
                            i12.blip.contact.Visible = false

                            if i12.blip.line then
                                i12.blip.line.Visible = false
                            end
                        end
                    end

                    if #v13 > 0 then
                        u11 = v4
                    end

                    if u118 then
                        u118.Enabled = v4 - u11 <= 2
                    end

                    v16 = {}

                    for i15, i16 in v14 do
                        if i16.locked then
                            v16[i16.emitter] = true
                            updateNotchFor(i16.emitter)
                        end
                    end

                    for i17 in u19 do
                        if not v16[i17] then
                            v14 = u19[i17]

                            if v14 then
                                v14:Destroy()

                                u19[i17] = nil
                            end
                        end
                    end

                    if not v2 then
                        if not v2 and u53.IsPlaying then
                            u53:Stop()
                        end
                    elseif not u53.IsPlaying then
                        u53:Play()
                    elseif not v2 and u53.IsPlaying then
                        u53:Stop()
                    end

                    if v12 then
                        u27:Play()
                    end

                    return
                end
            end

            table.clear(u7)
            table.clear(u8)
            table.clear(u9)

            v1 = nil
            v2 = nil

            for i18, i19 in u12, v1, v2 do
                if i19.contact then
                    i19.contact.Visible = false
                end

                if i19.line then
                    i19.line.Visible = false
                end
            end

            if u53.IsPlaying then
                u53:Stop()
            end

            for i20 in u19 do
                v3 = u19[i20]

                if v3 then
                    v3:Destroy()

                    u19[i20] = nil
                end
            end

            return
        end

        table.clear(u7)
        table.clear(u8)
        table.clear(u9)

        v1 = nil
        v2 = nil

        for i24, i25 in u12, v1, v2 do
            if i25.contact then
                i25.contact.Visible = false
            end

            if i25.line then
                i25.line.Visible = false
            end
        end

        if u53.IsPlaying then
            u53:Stop()
        end

        for i26 in u19 do
            v3 = u19[i26]

            if v3 then
                v3:Destroy()

                u19[i26] = nil
            end
        end
    end)

    table.insert(shared.turretConns, v4)

    a1.Destroying:Once(function()
        -- Line: 623
        -- upvalues: u40 (upval), u33 (upval), u34 (upval), u41 (upval), u53 (val), u27 (val), u81 (val)
        for i, v in ipairs(u40) do
            v:Disconnect()
        end

        table.clear(u40)
        table.clear(u33)
        table.clear(u34)

        u41 = false

        if u53 then
            u53:Stop()
        end

        if u27 then
            u27:Stop()
        end

        if u81 then
            u81:Stop()
        end
    end)
end

return v1