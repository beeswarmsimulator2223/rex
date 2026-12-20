-- Script path: game:GetService("CorePackages").Packages._Index.Thumbnailing.Thumbnailing.VectorUtility
-- Decompile time: 0.67 ms

local u0 = {}

function u0.Vector3FromXYRotPlusDistance(a1, a2, a3) -- Line: 5; types: a1: number, a2: number, a3: number
    return CFrame.fromEulerAnglesXYZ(math.rad(a1), math.rad(a2), 0).LookVector
        * a3
end

function u0.Vector3FromJson(a1) -- Line: 11; upvalues: u0 (val); types: a1: string
    local v1, v2
    local v3 = a1:split("/")
    v1, v3, v2 = unpack(v3)
    local v4 = tonumber(v1)
    local v5 = tonumber(v3)
    local v6 = tonumber(v2)

    if v4 and v5 and v6 then
        return u0.Vector3FromXYRotPlusDistance(v4, v5, v6)
    end

    return (Vector3.new(0, 0, 0))
end

return u0