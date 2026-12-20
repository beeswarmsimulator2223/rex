-- Script path: game:GetService("CorePackages").Packages._Index.MomentScenes.MomentScenes.Builders._Utils.frameCamera
-- Decompile time: 6.60 ms

local avatarFloorPosition = require(script.Parent.avatarFloorPosition)
local Parent = (script:FindFirstAncestor("MomentScenes")).Parent
local u17 = require(Parent.SafeFlags).createGetFString("MomentScenesFrameCameraPadding", "2")

local function cameraPadding() -- Line: 27; upvalues: u17 (val)
    local v1 = tonumber((u17()))

    if v1 ~= nil and not (v1 <= 0) then
        return v1
    end

    return 2
end

local function headTopAboveRoot(a1, a2) -- Line: 71; types: a1: userdata, a2: userdata
    return a2.Position.Y - a1.Position.Y + 0.5 * a2.Size.Y
end

local function emptyFit() -- Line: 75
    return (CFrame.lookAt(Vector3.new(0, 2.5, 8), (Vector3.new(0, 2, 0)))), Vector3.new(0, 2, 0), 8
end

local function distanceToFit(a1, a2) -- Line: 81; upvalues: u17 (val); types: a1: vector, a2: number
    local v1 = math.rad(a2) / 2
    local v2 = math.atan((math.tan(v1)) * 0.5625)
    local v3 = math.max(if not (0 < (math.tan(v1))) then 8 else a1.Y / 2 / math.tan(v1), if not (0 < (math.tan(v2))) then 8 else a1.X / 2 / math.tan(v2), 1)
    local v4 = tonumber((u17()))

    return v3 * (if v4 == nil then 2 else if not (v4 <= 0) then v4 else 2)
end

local function fitBox(a1, a2, a3)
    -- Line: 89
    -- upvalues: distanceToFit (val)
    -- types: a1: vector, a2: vector, a3: number
    local v1 = a2 - a1
    local v2 = (a1 + a2) / 2
    local v3 = distanceToFit(v1, a3)

    return (CFrame.lookAt(v2 + Vector3.new(0, 0, v3), v2)), v2, v3
end

return {
    fitStandingCharacters = function(a1, a2)
        -- Line: 96
        -- upvalues: avatarFloorPosition (val), emptyFit (val), fitBox (val)
        -- types: a1: table, a2: number
        local Head, HumanoidRootPart, Position, v1, v2, v3
        local v4 = Vector3.new((1 / 0), (1 / 0), (1 / 0))
        local v5 = Vector3.new((-1 / 0), (-1 / 0), (-1 / 0))
        local v6 = false

        for i, j in a1 do
            HumanoidRootPart = j:FindFirstChild("HumanoidRootPart")
            Head = j:FindFirstChild("Head")
            v1 = avatarFloorPosition.heightForCharacter(j)

            if HumanoidRootPart ~= nil
                and HumanoidRootPart:IsA("BasePart")
                and Head ~= nil
                and Head:IsA("BasePart")
                and v1 ~= nil then
                v6 = true
                v2 = v1
                    + (Head.Position.Y - HumanoidRootPart.Position.Y
                        + 0.5 * Head.Size.Y)
                v3 = v2 * 0.24
                Position = HumanoidRootPart.Position
                v4 = Vector3.new(math.min(v4.X, Position.X - v3), math.min(v4.Y, 0), (math.min(v4.Z, Position.Z - 0.75)))
                v5 = Vector3.new(math.max(v5.X, Position.X + v3), math.max(v5.Y, v2), (math.max(v5.Z, Position.Z + 0.75)))
            end
        end

        if not v6 then
            return emptyFit()
        end

        return fitBox(v4, v5, a2)
    end,
    fitStandingFace = function(a1, a2)
        -- Line: 133
        -- upvalues: avatarFloorPosition (val), emptyFit (val), fitBox (val)
        -- types: a1: table, a2: number
        local Head, HumanoidRootPart, Position, v1, v2
        local v3 = Vector3.new((1 / 0), (1 / 0), (1 / 0))
        local v4 = Vector3.new((-1 / 0), (-1 / 0), (-1 / 0))
        local v5 = false

        for i, j in a1 do
            HumanoidRootPart = j:FindFirstChild("HumanoidRootPart")
            Head = j:FindFirstChild("Head")
            v1 = avatarFloorPosition.heightForCharacter(j)

            if HumanoidRootPart ~= nil
                and HumanoidRootPart:IsA("BasePart")
                and Head ~= nil
                and Head:IsA("BasePart")
                and v1 ~= nil then
                v5 = true
                v2 = v1
                    + (Head.Position.Y - HumanoidRootPart.Position.Y
                        + 0.5 * Head.Size.Y)
                Position = HumanoidRootPart.Position
                v3 = Vector3.new(math.min(v3.X, Position.X - 0.7), math.min(v3.Y, v2 - 2), (math.min(v3.Z, Position.Z - 0.5)))
                v4 = Vector3.new(math.max(v4.X, Position.X + 0.7), math.max(v4.Y, v2), (math.max(v4.Z, Position.Z + 0.5)))
            end
        end

        if not v5 then
            return emptyFit()
        end

        return fitBox(v3, v4, a2)
    end,
}