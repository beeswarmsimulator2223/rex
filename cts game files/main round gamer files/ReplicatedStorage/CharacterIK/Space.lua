-- Script path: game:GetService("ReplicatedStorage").CharacterIK.Space
-- Decompile time: 6.48 ms

local u0 = {}
u0.__index = u0
local Workspace = game:GetService("Workspace")

function u0.new(a1) -- Line: 19; upvalues: u0 (val); types: a1: number
    local v1 = not (type(a1) ~= "number") and a1 > 0.01 and a1 or 1
    return (setmetatable(
        {k = v1, inv = 1 / v1, one = (math.abs(v1 - 1)) < 0.0001},
        u0
    ))
end

u0.ONE = u0.new(1)

function u0.p(a1, a2) -- Line: 27; types: a1: table, a2: vector
    if a1.one then
        return a2
    end

    return a2 * a1.inv
end

u0.v = u0.p

function u0.n(a1, a2) -- Line: 36; types: a1: table, a2: number
    if a1.one then
        return a2
    end

    return a2 * a1.inv
end

function u0.cf(a1, a2) -- Line: 44; types: a1: table, a2: userdata
    if a1.one then
        return a2
    end

    return a2.Rotation + a2.Position * a1.inv
end

function u0.out(a1, a2) -- Line: 52; types: a1: table, a2: vector
    if a1.one then
        return a2
    end

    return a2 * a1.k
end

function u0.outN(a1, a2) -- Line: 59; types: a1: table, a2: number
    if a1.one then
        return a2
    end

    return a2 * a1.k
end

function u0.outCF(a1, a2) -- Line: 66; types: a1: table, a2: userdata
    if a1.one then
        return a2
    end

    return a2.Rotation + a2.Position * a1.k
end

local u17 = {}
local u18 = false

local function readIgnored() -- Line: 77; upvalues: u17 (val), u18 (ref)
    table.clear(u17)

    local Attribute = script.Parent:GetAttribute("IgnoreGroups")

    if type(Attribute) == "string" then
        local v1

        for i in Attribute:gmatch("[^,]+") do
            v1 = i:match("^%s*(.-)%s*$")

            if v1 ~= "" then
                u17[v1] = true
            end
        end
    end

    u18 = next(u17) ~= nil
end

readIgnored()
;(script.Parent:GetAttributeChangedSignal("IgnoreGroups")):Connect(readIgnored)

function u0.ignores(a1) -- Line: 94; upvalues: u18 (ref), u17 (val); types: a1: userdata
    return u18 and u17[a1.CollisionGroup] == true
end

function u0.cast(a1, a2, a3)
    -- Line: 100
    -- upvalues: Workspace (val), u18 (ref), u17 (val)
    -- types: a1: vector, a2: vector, a3: userdata?
    local v1 = Workspace:Raycast(a1, a2, a3)

    if u18 and a3 and a3.FilterType == Enum.RaycastFilterType.Exclude then
        local v2 = 0

        while v1 do
            if not u17[v1.Instance.CollisionGroup] or not (v2 < 8) then
                break
            end

            a3:AddToFilter(v1.Instance)

            v1 = Workspace:Raycast(a1, a2, a3)
            v2 = v2 + 1
        end

        return v1
    end

    return v1
end

function u0.sphere(a1, a2, a3, a4)
    -- Line: 115
    -- upvalues: Workspace (val), u18 (ref), u17 (val)
    -- types: a1: vector, a2: number, a3: vector, a4: userdata?
    local v1 = Workspace:Spherecast(a1, a2, a3, a4)

    if u18 and a4 and a4.FilterType == Enum.RaycastFilterType.Exclude then
        local v2 = 0

        while v1 do
            if not u17[v1.Instance.CollisionGroup] or not (v2 < 8) then
                break
            end

            a4:AddToFilter(v1.Instance)

            v1 = Workspace:Spherecast(a1, a2, a3, a4)
            v2 = v2 + 1
        end

        return v1
    end

    return v1
end

function u0.raycast(a1, a2, a3, a4)
    -- Line: 130
    -- upvalues: u0 (val)
    -- types: a1: table, a2: vector, a3: vector, a4: userdata?
    if a1.one then
        return u0.cast(a2, a3, a4)
    end

    local k = a1.k
    local v1 = u0.cast(a2 * k, a3 * k, a4)

    if not v1 then
        return nil
    end

    local inv = a1.inv

    return {
        Position = v1.Position * inv,
        Normal = v1.Normal,
        Instance = v1.Instance,
        Material = v1.Material,
        Distance = v1.Distance * inv,
    }
end

return u0