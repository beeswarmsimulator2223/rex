-- Script path: game:GetService("CorePackages").Packages._Index.Thumbnailing.Thumbnailing.CharacterUtility
-- Decompile time: 7.40 ms

local recursiveCalculateExtents
local v1 = {}

local function getHeadAttachments(a1) -- Line: 11; types: a1: userdata
    local v1 = {}
    local Head = a1:FindFirstChild("Head")

    if Head then
        for k, v in pairs(Head:GetChildren()) do
            if v:IsA("Attachment") then
                v1[v.Name] = true
            end
        end
    end

    return v1
end

local function makeRotatedCorner(a1, a2, a3, a4, a5)
    -- Line: 32
    -- types: a1: number, a2: number, a3: number, a4: vector, a5: userdata
    return a5 * Vector3.new(a1 * a4.X, a2 * a4.Y, a3 * a4.Z)
end

local function growExtentsToIncludePoint(a1, a2, a3) -- Line: 41; types: a1: vector, a2: vector, a3: vector
    return (Vector3.new(math.min(a3.X, a1.X), math.min(a3.Y, a1.Y), (math.min(a3.Z, a1.Z)))),
        (Vector3.new(math.max(a3.X, a2.X), math.max(a3.Y, a2.Y), (math.max(a3.Z, a2.Z))))
end

local function growExtentsToInclude(a1, a2, a3, a4, a5, a6)
    -- Line: 68
    -- upvalues: growExtentsToIncludePoint (val)
    -- types: a1: vector, a2: vector, a3: userdata, a4: userdata, a5: userdata?, a6: number?
    local CFrame, Z, v1, v2, v3, v4, v5
    local v6 = a3.Size / 2
    local v7, v8, v9, v10 = a3, a4, a5, a6

    for i = -1, 1, 2 do
        for j = -1, 1, 2 do
            for k = -1, 1, 2 do
                CFrame = v7.CFrame
                v3 = i * v6.X
                v4 = j * v6.Y
                Z = v6.Z
                v5 = CFrame * Vector3.new(v3, v4, k * Z)

                if v9 and v10 then
                    v1 = v9:Inverse() * v5
                    v5 = v9 * Vector3.new(v1.X, math.max(v10, v1.Y), v1.Z)
                end

                v1, v2 = growExtentsToIncludePoint(a1, a2, v8 * v5)
                a1 = v1
                a2 = v2
            end
        end
    end

    return a1, a2
end

local function initExtents() -- Line: 103
    return Vector3.new((1 / 0), (1 / 0), (1 / 0)), (Vector3.new((-1 / 0), (-1 / 0), (-1 / 0)))
end

function recursiveCalculateExtents(a1, a2, a3, a4, a5)
    -- Line: 118
    -- upvalues: growExtentsToInclude (val), recursiveCalculateExtents (val)
    -- types: a1: vector, a2: vector, a3: userdata, a4: userdata, a5: string?
    local v1, v2

    if not a5 then
        a5 = ""
    end

    assert(a5, "indent is non-nil. Silence type checker.")

    local v3 = a5 .. "  "
    local v4, v5, v6 = a1, a2, a4

    for k, v in pairs(a3:GetChildren()) do
        if v:IsA("BasePart") then
            v1, v2 = growExtentsToInclude(v4, v5, v, v6)
            v4 = v1
            v5 = v2
        end

        v1, v2 = recursiveCalculateExtents(v4, v5, v, v6, v3)
        v4 = v1
        v5 = v2
    end

    return v4, v5
end

function v1.CalculateModelExtents(a1, a2)
    -- Line: 145
    -- upvalues: recursiveCalculateExtents (val)
    -- types: a1: userdata, a2: userdata
    local v1 = a2:Inverse()
    local v2, v3 = recursiveCalculateExtents(Vector3.new((1 / 0), (1 / 0), (1 / 0)), Vector3.new((-1 / 0), (-1 / 0), (-1 / 0)), a1, v1, "  ")

    return v2, v3
end

function v1.CalculateHeadExtents(a1, a2)
    -- Line: 160
    -- upvalues: growExtentsToInclude (val), getHeadAttachments (val)
    -- types: a1: userdata, a2: userdata
    local Attachment, Handle, v1, v2
    local v3 = Vector3.new((1 / 0), (1 / 0), (1 / 0))
    local v4 = Vector3.new((-1 / 0), (-1 / 0), (-1 / 0))
    local Head = a1:FindFirstChild("Head")

    if not Head then
        return v3, v4
    end

    local v5 = a2:Inverse()
    local v6 = -Head.Size.Y / 2
    local v7, v8 = growExtentsToInclude(v3, v4, Head, v5)
    v3 = v7
    v4 = v8
    v7 = getHeadAttachments(a1)

    for k, v in pairs(a1:GetChildren()) do
        if v:IsA("Accoutrement") then
            Handle = v:FindFirstChild("Handle")

            if Handle then
                Attachment = Handle:FindFirstChildWhichIsA("Attachment")

                if not Attachment or v7[Attachment.Name] then
                    v1, v2 = growExtentsToInclude(v3, v4, Handle, v5, Head.CFrame, v6)
                    v3 = v1
                    v4 = v2
                end
            end
        end
    end

    return v3, v4
end

function v1.CalculateBodyPartsExtents(a1, a2)
    -- Line: 201
    -- upvalues: growExtentsToInclude (val)
    -- types: a1: userdata, a2: table
    local v1, v2
    local v3 = Vector3.new((1 / 0), (1 / 0), (1 / 0))
    local v4 = Vector3.new((-1 / 0), (-1 / 0), (-1 / 0))
    local v5 = a1:Inverse()

    for k, v in pairs(a2) do
        v1, v2 = growExtentsToInclude(v3, v4, v, v5, a1)
        v3 = v1
        v4 = v2
    end

    return v3, v4
end

function v1.AllocateDebugExtentParts() -- Line: 217
    local Part
    local v1 = {}

    for i = 1, 8 do
        Part = Instance.new("Part")
        Part.Parent = workspace
        Part.Name = "DebugExtentPart" .. tostring(i)
        Part.Shape = Enum.PartType.Ball
        Part.Size = Vector3.new(0.25, 0.25, 0.25)
        Part.Anchored = true
        Part.CanCollide = false
        v1[#v1 + 1] = Part
    end

    return v1
end

function v1.PositionDebugExtentParts(a1, a2, a3, a4)
    -- Line: 237
    -- types: a1: table, a2: vector, a3: vector, a4: userdata
    local v1, v2
    local v3, v4, v5, v6 = a1, a2, a3, a4

    for i = 0, 1 do
        for j = 0, 1 do
            for k = 0, 1 do
                v1 = i + j * 2 + k * 4 + 1
                v2 = Vector3.new(not (i ~= 0) and v4.X or v5.X, not (j ~= 0) and v4.Y or v5.Y, not (k ~= 0) and v4.Z or v5.Z)
                v3[v1].Position = v6 * v2
            end
        end
    end
end

return v1