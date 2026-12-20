-- Script path: game:GetService("ReplicatedStorage").SpawnOrbit
-- Decompile time: 18.34 ms

local Lighting = game:GetService("Lighting")
local u5 = {}
local u6 = {
    yaw = 0,
    last = 0,
    jump = false,
    grounded = false,
    groundAt = 0,
}
local u8 = RaycastParams.new()
u8.FilterType = Enum.RaycastFilterType.Include

local function mapFolder() -- Line: 50
    local Map = workspace:FindFirstChild("Map")

    if not Map then
        return nil
    end

    local v1 = nil

    for i, j in Map:GetChildren() do
        if not j:IsA("Folder") and not j:IsA("Model") then
            continue
        end

        if j:GetAttribute("MapCentre") then
            return j
        end

        v1 = v1 or j
    end

    return v1
end

local function filter(a1) -- Line: 67; upvalues: u8 (val)
    local v1 = {workspace.Terrain}

    if a1 then
        table.insert(v1, a1)
    end

    u8.FilterDescendantsInstances = v1
end

local function groundAt(a1, a2) -- Line: 75; upvalues: u8 (val)
    local v1 = {workspace.Terrain}

    if a2 then
        table.insert(v1, a2)
    end

    u8.FilterDescendantsInstances = v1
    v1 = workspace:Raycast(Vector3.new(a1.X, a1.Y + 3000, a1.Z), Vector3.new(0, -6000, 0), u8)
    local Y = v1 and v1.Position.Y or a1.Y

    return Y, v1 ~= nil
end

local function blocked(a1, a2) -- Line: 81; upvalues: u8 (val)
    local v1 = a2 - a1
    local v2 = workspace:Raycast(a1, v1, u8)
    local v3 = false

    if v2 ~= nil then
        v3 = (v2.Position - a1).Magnitude < v1.Magnitude - 1
    end

    return v3
end

local function haze() -- Line: 87; upvalues: Lighting (val)
    if shared.spawnroomlight then
        return 1
    end

    local Atmosphere = Lighting:FindFirstChildOfClass("Atmosphere")

    if not Atmosphere then
        return 1
    end

    return (math.clamp(1 - (Atmosphere.Density - 0.2) * 1.6, 0.7, 1))
end

local function objective() -- Line: 98
    local CapPoints = workspace:FindFirstChild("CapPoints")
    local CapA = CapPoints and CapPoints:FindFirstChild("CapA")

    if not CapA then
        return nil
    end

    local v1 = CapA:FindFirstChild("CapCircle")

    if not v1 or not v1:IsA("BasePart") then
        v1 = CapA:IsA("BasePart") and CapA or CapA:FindFirstChildWhichIsA("BasePart", true)
    end

    if not v1 then
        return nil
    end

    local Size = v1.Size
    local v2 = math.max(Size.X, Size.Y, Size.Z)

    if v1:IsA("Part") and v1.Shape == Enum.PartType.Cylinder then
        v2 = math.max(Size.Y, Size.Z)
    end

    return v1.Position, (math.clamp(v2 * 2.6, 220, 420)), "point"
end

local function centre() -- Line: 119; upvalues: mapFolder (val), u6 (val), u8 (val), Lighting (val)
    local v1
    local v2 = mapFolder()
    local Attribute = v2 and v2:GetAttribute("MapCentre")

    if typeof(Attribute) ~= "Vector3" then
        Attribute = shared.mapCentre
    end

    if typeof(Attribute) ~= "Vector3" then
        return nil
    end

    local Attribute_2 = v2 and v2:GetAttribute("MapScale")

    if type(Attribute_2) ~= "number" or Attribute_2 <= 0 then
        Attribute_2 = shared.mapScale
    end

    if type(Attribute_2) ~= "number" or Attribute_2 <= 0 then
        Attribute_2 = 1000
    end

    local v3 = (v2 and v2.Name or "") .. "|" .. tostring(Attribute)

    if u6.key ~= v3 then
        u6.key = v3
        u6.jump = true
        u6.ground = nil
        u6.grounded = false
        u6.groundAt = 0
    end

    v3 = os.clock()

    if not u6.grounded and 1 <= v3 - u6.groundAt then
        u6.groundAt = v3
        local v4 = {workspace.Terrain}

        if v2 then
            table.insert(v4, v2)
        end

        u8.FilterDescendantsInstances = v4
        v4 = workspace:Raycast(Vector3.new(Attribute.X, Attribute.Y + 3000, Attribute.Z), Vector3.new(0, -6000, 0), u8)
        local Y = v4 and v4.Position.Y or Attribute.Y
        v1 = v4 ~= nil
        u6.ground = Y
        u6.grounded = v1
    end

    local v5 = Vector3.new(Attribute.X, u6.ground or Attribute.Y, Attribute.Z)
    local v6 = math.clamp(Attribute_2 * 0.16, 400, 700)

    if not shared.spawnroomlight then
        v3 = Lighting:FindFirstChildOfClass("Atmosphere")
        v1 = if v3 then math.clamp(1 - (v3.Density - 0.2) * 1.6, 0.7, 1) else 1
    else
        v1 = 1
    end

    return v5, v6 * v1, "map"
end

function u5.target(a1) -- Line: 151; upvalues: objective (val), centre (val)
    if a1 and a1.objective then
        local v1, v2, v3 = objective()

        if v1 then
            return v1, v2, v3
        end
    end

    return centre()
end

local function survey(a1, a2, a3) -- Line: 161; upvalues: mapFolder (val), u8 (val)
    local Y_2, v1, v2, v3, v4, v5, v6, v7, v8
    local v9 = mapFolder()
    local v10 = {workspace.Terrain}

    if v9 then
        table.insert(v10, v9)
    end

    u8.FilterDescendantsInstances = v10
    v10 = a2 * 0.848048096156426
    local v11 = a1.Y + a2 * 0.8660254037844386
    local v12 = math.max(40, a2 * 0.12)
    local v13 = a1.Y + a2 * 0.5299192642332049
    local v14 = false
    local v15 = {}
    local v16 = a1

    for i = 1, 24 do
        v4 = i / 24 * 3.141592653589793 * 2
        v5 = Vector3.new(v16.X + math.sin(v4) * v10, v16.Y, v16.Z + (math.cos(v4)) * v10)
        v4 = {workspace.Terrain}

        if v9 then
            table.insert(v4, v9)
        end

        u8.FilterDescendantsInstances = v4
        v7 = workspace:Raycast(Vector3.new(v5.X, v5.Y + 3000, v5.Z), Vector3.new(0, -6000, 0), u8)
        Y_2 = v7 and v7.Position.Y or v5.Y

        if not (v7 ~= nil) then
            v14 = true
        else
            v13 = math.max(v13, Y_2 + v12)
        end

        v15[i] = v5
    end

    v12 = v16 + Vector3.new(0, 2, 0)

    while v13 < v11 do
        v10 = 0
        v2 = nil
        v3 = nil

        for j, k in v15, v2, v3 do
            v9 = Vector3.new(k.X, v13, k.Z) - v12
            v7 = workspace:Raycast(v12, v9, u8)
            v6 = false

            if v7 ~= nil then
                v6 = (v7.Position - v12).Magnitude < v9.Magnitude - 1
            end

            if v6 then
                v10 = v10 + 1

                if v10 > 3 then
                    break
                end
            end
        end

        if v10 <= 3 then
            break
        end

        v13 = v13 + v1 * 0.04
    end

    return {
        focus = v16,
        reach = v1,
        alt = math.min(v13, v11),
        missed = v14,
        at = os.clock(),
        tries = v8,
    }
end

local function ease(a1, a2) -- Line: 201
    return 1 - math.exp(-a1 * a2)
end

function u5.reset() -- Line: 205; upvalues: u6 (val)
    u6.last = 0
end

function u5.step(a1, a2) -- Line: 209; upvalues: u5 (val), u6 (val), survey (val)
    local v1, v2 = u5.target(a2)
    local v3 = os.clock()
    local v4 = true

    if not (0.5 < v3 - u6.last) then
        v4 = true

        if u6.focus ~= nil then
            v4 = u6.jump == true
        end
    end

    u6.jump = false
    u6.last = v3

    if not v1 then
        return nil
    end

    local survey_2 = u6.survey
    local v5 = not survey_2

    if not v5 then
        v5 = v4

        if not v5 then
            v5 = true

            if not (10 < (survey_2.focus - v1).Magnitude) then
                v5 = 10 < (math.abs(survey_2.reach - v2))
            end
        end
    end

    if v5 or survey_2.missed and survey_2.tries < 10 and 2 < v3 - survey_2.at then
        u6.survey = (survey(v1, v2, if not v5 then survey_2.tries + 1 else 1))
    end

    if not v4 then
        u6.focus = u6.focus:Lerp(v1, 1 - (math.exp(-0.8 * a1)))
        u6.reach = u6.reach + (v2 - u6.reach) * (1 - math.exp(-0.5 * a1))
        u6.alt = u6.alt + (survey_2.alt - u6.alt) * (1 - math.exp(-0.25 * a1))
    else
        u6.focus = v1
        u6.reach = v2
        u6.alt = survey_2.alt

        if u6.yaw == 0 then
            u6.yaw = os.time() % 360 * 3.141592653589793 / 180
        end
    end

    u6.yaw = (u6.yaw + 0.05235987755982989 * a1) % 6.283185307179586
    v5 = u6.reach * 0.848048096156426
    local v6 = Vector3.new(u6.focus.X + math.sin(u6.yaw) * v5, u6.alt, u6.focus.Z + (math.cos(u6.yaw)) * v5)

    return (CFrame.lookAt(v6, u6.focus)), 55, (u6.focus - v6).Magnitude
end

return u5