-- Script path: game:GetService("Workspace").VehiclesGarage.ChassisGloofuzz0782.Turret["AFG MK 2"].Config.TurretControls.Sensor.ESM
-- Decompile time: 42.59 ms

local v1 = {}
local LocalPlayer = game:GetService("Players").LocalPlayer
local RunService = game:GetService("RunService")
local CollectionService = game:GetService("CollectionService")
local acos = math.acos
local deg = math.deg
local clamp = math.clamp
local atan2 = math.atan2
local log10 = math.log10
local max = math.max
local u167 = Color3.fromRGB(230, 210, 40)
local u173 = Color3.fromRGB(255, 140, 30)
local u174 = Color3.fromRGB(255, 70, 70)
local u39 = {"radarsource", "apssource"}
local u175 = {}
local u176 = {}

local function findVehicle(a1) -- Line: 28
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

local function addEmitter(a1) -- Line: 38; upvalues: u175 (val), findVehicle (val), CollectionService (val)
    if u175[a1] or not a1:IsA("BasePart") then
        return
    end

    local v1 = findVehicle(a1)

    if not v1 then
        return
    end

    u175[a1] = {part = a1, vehicle = v1, isAPS = CollectionService:HasTag(a1, "apssource")}
end

local function removeEmitter(a1) -- Line: 46; upvalues: u39 (val), CollectionService (val), u175 (val)
    for i, j in u39 do
        if CollectionService:HasTag(a1, j) then
            return
        end
    end

    u175[a1] = nil
end

local function addMissile(a1) -- Line: 53; upvalues: u176 (val)
    if u176[a1] or not a1:IsA("BasePart") or a1:GetAttribute("SeekerType") ~= "ARH" then
        return
    end

    u176[a1] = {isMissile = true, part = a1}
end

local function removeMissile(a1) -- Line: 60; upvalues: u176 (val)
    u176[a1] = nil
end

local v2 = nil
local v3 = nil

for i, j in u39, v2, v3 do
    for k, n in CollectionService:GetTagged(j) do
        addEmitter(n)
    end

    ;(CollectionService:GetInstanceAddedSignal(j)):Connect(addEmitter)
    ;(CollectionService:GetInstanceRemovedSignal(j)):Connect(removeEmitter)
end

for m, i5 in CollectionService:GetTagged("ATGMShell") do
    addMissile(i5)
end

;(CollectionService:GetInstanceAddedSignal("ATGMShell")):Connect(addMissile)
;(CollectionService:GetInstanceRemovedSignal("ATGMShell")):Connect(removeMissile)

local function hasLineOfSight(a1, a2, a3, a4) -- Line: 73; upvalues: CollectionService (val)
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

local function inPyramidSector(a1, a2) -- Line: 89; upvalues: atan2 (val), deg (val)
    local Attribute = a1:GetAttribute("HzSect")
    local Attribute_2 = a1:GetAttribute("VtSect")
    local Attribute_3 = a1:GetAttribute("Range")

    if Attribute and Attribute_2 and Attribute_3 then
        local CFrame = a1.CFrame
        local v1 = a2 - CFrame.Position
        local Magnitude = v1.Magnitude

        if Attribute_3 * 3570 <= Magnitude then
            return false
        end

        local v2 = CFrame:VectorToObjectSpace(v1)

        if Attribute_2
            < math.abs((deg((atan2(v2.Y, (math.sqrt(v2.X * v2.X + v2.Z * v2.Z))))))) then
            return false
        end

        if Attribute >= 180 then
            return true
        end

        if 0 <= v2.Z then
            return false
        end

        return math.abs((deg((atan2(v2.X, -v2.Z))))) <= Attribute
    end

    return false
end

local function bearingDegrees(a1, a2) -- Line: 110; upvalues: atan2 (val), deg (val)
    local v1 = a1.CFrame:VectorToObjectSpace(a2 - a1.Position)
    return (deg((atan2(v1.X, -v1.Z))))
end

local function signalStrength(a1, a2) -- Line: 116
    local v1 = (a1:GetAttribute("Range") or 1) * 3570

    if not (v1 <= 0) and not (a2 <= 0) then
        local v2 = v1 / a2
        return v2 * v2
    end

    return 0
end

local function radarBand(a1) -- Line: 124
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

local u99 = {}

local function abbreviate(a1) -- Line: 142; upvalues: u99 (val)
    local v1

    if u99[a1] then
        return u99[a1]
    end

    local v2 = {}

    for i in string.gmatch(a1, "[%w]+") do
        v2[#v2 + 1] = i
    end

    local v3 = v2[1]
        and string.match(v2[1], "%a") and string.match(v2[1], "%d") and v2[1]

    if v3 then
        v1 = string.upper(v3)
    else
        local v4

        if not (#v2 >= 2) then
            v4 = {}

            for j, k in v2 do
                v4[#v4 + 1] = (string.sub(k, 1, 1))

                if #table.concat(v4) >= 4 then
                    break
                end
            end

            v1 = string.upper(table.concat(v4))
        elseif not string.match(v2[1], "^%a+$") then
            v4 = {}

            for n, m in v2 do
                v4[#v4 + 1] = (string.sub(m, 1, 1))

                if #table.concat(v4) >= 4 then
                    break
                end
            end

            v1 = string.upper(table.concat(v4))
        elseif not string.match(v2[2], "^%d+$") then
            v4 = {}

            for i5, i6 in v2 do
                v4[#v4 + 1] = (string.sub(i6, 1, 1))

                if #table.concat(v4) >= 4 then
                    break
                end
            end

            v1 = string.upper(table.concat(v4))
        else
            v4 = v2[1]
            local v5 = v2[2]
            v1 = if not (#v4 + #v5 <= 4) then
                string.upper(v4 .. string.sub(v5, 1, 3))
            else
                string.upper(v4 .. v5)
        end
    end

    v1 = string.sub(v1, 1, 4)
    u99[a1] = v1

    return v1
end

function v1.init(a1, a2)
    -- Line: 174
    -- upvalues: LocalPlayer (val), u175 (val), u176 (val), RunService (val), inPyramidSector (val)
    -- upvalues: hasLineOfSight (val), atan2 (val), deg (val), clamp (val), log10 (val), max (val), abbreviate (val)
    -- upvalues: u174 (val), u173 (val), u167 (val)
    local u6 = a2:GetAttribute("HzSect") or 90
    local u11 = a2:GetAttribute("MinPower") or -40
    local u16 = a2:GetAttribute("MaxPower") or 40
    local u21 = a2:GetAttribute("NameBelowRange") or 5
    local Container = script:FindFirstChild("Container")
    local u33 = nil
    local u57 = nil
    local u80 = nil

    if Container then
        u33 = Instance.new("ScreenGui")
        u33.Name = "ESMDisplay"
        u33.ResetOnSpawn = false
        u33.IgnoreGuiInset = true
        u33.Enabled = false
        u33.Parent = LocalPlayer:WaitForChild("PlayerGui")
        local v1 = Container:Clone()
        v1.Parent = u33
        local v2 = v1:FindFirstChild("Scope", true) or v1
        u57 = v2:FindFirstChild("Tracks", true) or v2
        v1 = v2:FindFirstChild("Blips", true)

        if v1 then
            for i, j in v1:GetChildren() do
                if j:IsA("GuiObject") then
                    u80 = j
                    break
                end
            end
        end
    end

    local u81 = {}
    local u82 = {}
    local u83 = 0
    local u84 = 0
    local u85 = nil

    local function deselect() -- Line: 209; upvalues: u85 (ref)
        u85 = nil
        shared.trackedTarget = nil
        shared.trackedTargetOffset = nil
        shared.trackedTargetOffsetFor = nil
        shared.isTracking = false
    end

    local function getBlip(a1) -- Line: 218; upvalues: u81 (val), u80 (ref), u57 (ref), u85 (ref)
        local v1 = u81[a1]

        if not v1 and u80 and u57 then
            local v2 = u80:Clone()
            v2.Visible = true
            v2.Parent = u57
            v1 = {lastSeen = 0, gui = v2}
            u81[a1] = v1

            if v2:IsA("GuiButton") then
                v2.Active = true
                v2.AutoButtonColor = false

                v2.Activated:Connect(function() -- Line: 230; upvalues: u85 (upval), a1 (val)
                    if u85 ~= a1 then
                        u85 = a1
                        return
                    end

                    u85 = nil
                    shared.trackedTarget = nil
                    shared.trackedTargetOffset = nil
                    shared.trackedTargetOffsetFor = nil
                    shared.isTracking = false
                end)
            end

            return v1
        end

        return v1
    end

    local function destroyBlip(a1) -- Line: 241; upvalues: u81 (val), u85 (ref)
        local v1 = u81[a1]

        if not v1 then
            return
        end

        if v1.gui then
            v1.gui:Destroy()
        end

        u81[a1] = nil

        if u85 == a1 then
            u85 = nil
            shared.trackedTarget = nil
            shared.trackedTargetOffset = nil
            shared.trackedTargetOffsetFor = nil
            shared.isTracking = false
        end
    end

    local function hideAll() -- Line: 249; upvalues: u81 (val)
        for i, j in u81 do
            if j.gui then
                j.gui.Visible = false
            end
        end
    end

    local function silence() -- Line: 255; upvalues: u81 (val), u85 (ref), u33 (ref)
        for i, j in u81 do
            if j.gui then
                j.gui.Visible = false
            end
        end

        if u85 then
            u85 = nil
            shared.trackedTarget = nil
            shared.trackedTargetOffset = nil
            shared.trackedTargetOffsetFor = nil
            shared.isTracking = false
        end

        if u33 then
            u33.Enabled = false
        end
    end

    local function buildEmitterList() -- Line: 261; upvalues: u175 (upval), a1 (val), u176 (upval)
        local v1 = {}
        local v2 = nil
        local v3 = nil

        for i, j in u175, v2, v3 do
            if i.Parent
                and j.vehicle.Parent
                and j.vehicle ~= a1
                and not j.vehicle:GetAttribute("Dead")
                and 0 < (i:GetAttribute("Health") or 0) then
                if j.isAPS or i:GetAttribute("Active") == true then
                    v1[#v1 + 1] = j
                end
            end
        end

        for k, n in u176 do
            if k.Parent and k:GetAttribute("SeekerType") == "ARH" then
                v1[#v1 + 1] = n
            end
        end

        return v1
    end

    local u117 = RunService.Heartbeat:Connect(function()
        -- Line: 282
        -- upvalues: a1 (val), u81 (val), u85 (ref), u33 (ref), a2 (val), u83 (ref), u84 (ref), u82 (ref)
        -- upvalues: buildEmitterList (val), inPyramidSector (upval), hasLineOfSight (upval), getBlip (val)
        -- upvalues: atan2 (upval), deg (upval), u6 (val), clamp (upval), log10 (upval), u11 (val), u16 (val)
        -- upvalues: max (upval), u21 (val), abbreviate (upval), u174 (upval), u173 (upval), u167 (upval)
        if a1 and not a1:GetAttribute("Dead") then
            if a1:GetAttribute("BatteryOut") == true then
                for i7, i8 in u81 do
                    if i8.gui then
                        i8.gui.Visible = false
                    end
                end

                if u85 then
                    u85 = nil
                    shared.trackedTarget = nil
                    shared.trackedTargetOffset = nil
                    shared.trackedTargetOffsetFor = nil
                    shared.isTracking = false
                end

                if u33 then
                    u33.Enabled = false
                end

                return
            end

            if a2 and a2.Parent then
                local v1 = a2:GetAttribute("Health") or 0

                if not (v1 <= 0) then
                    local Attribute, Ident, Magnitude, Position_2, X, part, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11,
                        v12, v13, v14, vehicle
                    v1 = tick()

                    if v1 - u83 < 0.1 then
                        return
                    end

                    u83 = v1

                    if u33 then
                        u33.Enabled = true
                    end

                    local v15 = v1 - u84

                    if v15 >= 0.5 then
                        local v16
                        u84 = v1
                        u82 = buildEmitterList()
                        v15 = {}

                        for i, j in u82 do
                            v15[j.part] = true
                        end

                        v12 = nil
                        v13 = nil

                        for k in u81, v12, v13 do
                            if not v15[k] then
                                v16 = u81[k]

                                if v16 then
                                    if v16.gui then
                                        v16.gui:Destroy()
                                    end

                                    u81[k] = nil

                                    if u85 == k then
                                        u85 = nil
                                        shared.trackedTarget = nil
                                        shared.trackedTargetOffset = nil
                                        shared.trackedTargetOffsetFor = nil
                                        shared.isTracking = false
                                    end
                                end
                            end
                        end
                    end

                    local Position = a2.Position
                    v12 = nil
                    v13 = nil

                    for n, m in u82, v12, v13 do
                        part = m.part

                        if part.Parent then
                            Position_2 = part.Position
                            vehicle = m.isMissile and part or m.vehicle
                            v2 = inPyramidSector(a2, Position_2)
                                and hasLineOfSight(Position, Position_2, a1, vehicle)
                            v14 = u81[part]

                            if v2 then
                                v3 = v14 or getBlip(part)
                                v14 = v3

                                if v14 then
                                    v14.lastSeen = v1
                                    v5 = a2.CFrame:VectorToObjectSpace(Position_2 - a2.Position)
                                    X = v5.X
                                    v9 = -v5.Z
                                    v7 = atan2(X, v9)
                                    v3 = deg(v7)

                                    if not (u6 >= 180) then
                                        v6 = 0.5 + v3 / (2 * u6)
                                        v4 = clamp(v6, 0, 1)
                                    else
                                        v4 = (v3 + 180) / 360
                                    end

                                    Magnitude = (Position_2 - Position).Magnitude
                                    v7 = (part:GetAttribute("Range") or 1) * 3570

                                    if v7 <= 0 then
                                        v5 = 0
                                    elseif not (Magnitude <= 0) then
                                        v6 = v7 / Magnitude
                                        v5 = v6 * v6
                                    else
                                        v5 = 0
                                    end

                                    v6 = v5 > 0 and log10(v5) * 10 or u11

                                    if not (v6 < u11) then
                                        v10 = v6 - u11
                                        v11 = u16 - u11
                                        v9 = v10 / max(v11, 0.001)
                                        v7 = 1 - clamp(v9, 0, 1)
                                        v6 = math.floor(v4 * 32 + 0.5) / 32
                                        v4 = math.floor(v7 * 32 + 0.5) / 32
                                        v14.gui.Position = UDim2.fromScale(v6, v4)
                                        v14.gui.Visible = true

                                        if not (Magnitude / 3570 <= u21) then
                                            Attribute = part:GetAttribute("Range")
                                            v8 = (if Attribute then
                                                if not (Attribute >= 500) then
                                                    if not (Attribute >= 250) then
                                                        if not (Attribute >= 150) then
                                                            if not (Attribute >= 80) then
                                                                if not (Attribute >= 40) then
                                                                    if not (Attribute >= 25) then
                                                                        if not (Attribute >= 15) then
                                                                            if not (Attribute >= 8) then
                                                                                if not (Attribute >= 4) then
                                                                                    if not (Attribute >= 1) then
                                                                                        if not (Attribute
                                                                                            >= 0.3) then
                                                                                            if not (Attribute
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
                                        elseif not m.isMissile then
                                            v6 = part:GetAttribute("Type")

                                            if not v6 and m.vehicle then
                                                v4 = m.vehicle:FindFirstChild("Turret")
                                                v3 = v4 and v4:FindFirstChildWhichIsA("Model")
                                                v6 = v3 and v3.Name
                                            end

                                            v6 = v6 or m.vehicle and m.vehicle.Name or "?"
                                            v8 = abbreviate(v6)
                                        else
                                            v8 = "M"
                                        end

                                        v9 = if not m.isMissile then
                                            if not m.isAPS then u167 else u173
                                        else
                                            u174
                                        v10 = u85 == part and Color3.new(1, 1, 1) or v9
                                        v9 = v7 and "[" .. v8 .. "]" or v8
                                        v8 = v14.gui:FindFirstChild("Ident", true)

                                        if not v8 then
                                            if v14.gui:IsA("TextLabel") or v14.gui:IsA("TextButton") then
                                                v14.gui.Text = v9
                                                v14.gui.TextColor3 = v10
                                                v14.gui.TextTransparency = 0
                                            end
                                        elseif v8:IsA("TextLabel") or v8:IsA("TextButton") then
                                            v8.Text = v9
                                            v8.TextColor3 = v10
                                            v8.TextTransparency = 0
                                        elseif v14.gui:IsA("TextLabel") or v14.gui:IsA("TextButton") then
                                            v14.gui.Text = v9
                                            v14.gui.TextColor3 = v10
                                            v14.gui.TextTransparency = 0
                                        end
                                    elseif v14 then
                                        v5 = u81[part]

                                        if v5 then
                                            if v5.gui then
                                                v5.gui:Destroy()
                                            end

                                            u81[part] = nil

                                            if u85 == part then
                                                u85 = nil
                                                shared.trackedTarget = nil
                                                shared.trackedTargetOffset = nil
                                                shared.trackedTargetOffsetFor = nil
                                                shared.isTracking = false
                                            end
                                        end
                                    end
                                end
                            elseif v14 then
                                v3 = v1 - v14.lastSeen

                                if not (v3 >= 2) then
                                    v5 = v3 / 1
                                    v4 = clamp(v5, 0, 1)
                                    Ident = v14.gui:FindFirstChild("Ident", true)

                                    if not Ident then
                                        if v14.gui:IsA("TextLabel") or v14.gui:IsA("TextButton") then
                                            v14.gui.TextTransparency = v4
                                        elseif v14.gui:IsA("Frame") then
                                            v14.gui.BackgroundTransparency = v4
                                        end
                                    elseif Ident:IsA("TextLabel") or Ident:IsA("TextButton") then
                                        Ident.TextTransparency = v4
                                    elseif v14.gui:IsA("TextLabel") or v14.gui:IsA("TextButton") then
                                        v14.gui.TextTransparency = v4
                                    elseif v14.gui:IsA("Frame") then
                                        v14.gui.BackgroundTransparency = v4
                                    end
                                else
                                    v4 = u81[part]

                                    if v4 then
                                        if v4.gui then
                                            v4.gui:Destroy()
                                        end

                                        u81[part] = nil

                                        if u85 == part then
                                            u85 = nil
                                            shared.trackedTarget = nil
                                            shared.trackedTargetOffset = nil
                                            shared.trackedTargetOffsetFor = nil
                                            shared.isTracking = false
                                        end
                                    end
                                end
                            end
                        end
                    end

                    if u85 and not u85.Parent then
                        u85 = nil
                        shared.trackedTarget = nil
                        shared.trackedTargetOffset = nil
                        shared.trackedTargetOffsetFor = nil
                        shared.isTracking = false
                    end

                    if u85 then
                        shared.trackedTarget = u85
                        shared.trackedTargetOffset = u85.Position
                        shared.trackedTargetOffsetFor = u85
                        shared.isTracking = true
                    end

                    return
                end
            end

            for i5, i6 in u81 do
                if i6.gui then
                    i6.gui.Visible = false
                end
            end

            if u85 then
                u85 = nil
                shared.trackedTarget = nil
                shared.trackedTargetOffset = nil
                shared.trackedTargetOffsetFor = nil
                shared.isTracking = false
            end

            if u33 then
                u33.Enabled = false
            end

            return
        end

        for i9, i10 in u81 do
            if i10.gui then
                i10.gui.Visible = false
            end
        end

        if u85 then
            u85 = nil
            shared.trackedTarget = nil
            shared.trackedTargetOffset = nil
            shared.trackedTargetOffsetFor = nil
            shared.isTracking = false
        end

        if u33 then
            u33.Enabled = false
        end
    end)
    local u118 = nil
    u118 = (a2.AncestryChanged:Connect(function(a1, a2) -- Line: 413; upvalues: u117 (ref), u118 (ref), u33 (ref)
        if a2 then
            return
        end

        if u117 then
            u117:Disconnect()

            u117 = nil
        end

        if u118 then
            u118:Disconnect()

            u118 = nil
        end

        if u33 then
            u33:Destroy()
        end
    end))
end

return v1