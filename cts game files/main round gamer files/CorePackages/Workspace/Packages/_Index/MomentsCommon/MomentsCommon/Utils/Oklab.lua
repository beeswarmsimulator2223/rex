-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.MomentsCommon.MomentsCommon.Utils.Oklab
-- Decompile time: 6.07 ms

local v1 = {}

local function fromSrgb(a1) -- Line: 7; types: a1: vector
    local v1 = vector.dot(a1, (Vector3.new(0.4122214615345001, 0.5363325476646423, 0.05144599452614784)))
        ^ 0.3333333333333333
    local v2 = vector.dot(a1, (Vector3.new(0.21190349757671356, 0.6806995272636414, 0.10739696025848389)))
        ^ 0.3333333333333333
    local v3 = vector.dot(a1, (Vector3.new(0.08830246329307556, 0.2817188501358032, 0.6299787163734436)))
        ^ 0.3333333333333333

    return (vector.create(v1 * 0.2104542553 + v2 * 0.793617785 - v3 * 0.0040720468, v1 * 1.9779984951 - v2 * 2.428592205 + v3 * 0.4505937099, v1 * 0.0259040371 + v2 * 0.7827717662 - v3 * 0.808675766))
end

local function toSrgb(a1) -- Line: 19; types: a1: vector
    local v1 = a1.x + a1.y * 0.3963377774 + a1.z * 0.2158037573
    local v2 = a1.x - a1.y * 0.1055613458 - a1.z * 0.0638541728
    local v3 = a1.x - a1.y * 0.0894841775 - a1.z * 1.291485548
    local v4 = vector.create(v1, v2, v3)
    v4 = v4 * v4 * v4
    local x = v4.x
    local y = v4.y
    local z_2 = v4.z

    return (vector.create(x * 4.0767416621 - y * 3.3077115913 + z_2 * 0.2309699292, x * -1.2684380046 + y * 2.6097574011 - z_2 * 0.3413193965, x * -0.0041960863 - y * 0.7034186147 + z_2 * 1.707614701))
end

function v1.fromColor3(a1) -- Line: 38; types: a1: userdata
    local R = a1.R
    local G = a1.G
    local B = a1.B
    local v1 = vector.create(R, G, B)
    local v2 = vector.dot(v1, (Vector3.new(0.4122214615345001, 0.5363325476646423, 0.05144599452614784)))
        ^ 0.3333333333333333
    local v3 = vector.dot(v1, (Vector3.new(0.21190349757671356, 0.6806995272636414, 0.10739696025848389)))
        ^ 0.3333333333333333
    local v4 = vector.dot(v1, (Vector3.new(0.08830246329307556, 0.2817188501358032, 0.6299787163734436)))
        ^ 0.3333333333333333

    return (vector.create(v2 * 0.2104542553 + v3 * 0.793617785 - v4 * 0.0040720468, v2 * 1.9779984951 - v3 * 2.428592205 + v4 * 0.4505937099, v2 * 0.0259040371 + v3 * 0.7827717662 - v4 * 0.808675766))
end

function v1.toColor3(a1) -- Line: 42; upvalues: toSrgb (val); types: a1: vector
    local v1 = toSrgb(a1)
    return Color3.new(v1.x, v1.y, v1.z)
end

function v1.lerp(a1, a2, a3) -- Line: 47; upvalues: toSrgb (val); types: a1: userdata, a2: userdata, a3: number
    local R = a1.R
    local G = a1.G
    local B = a1.B
    local v1 = vector.create(R, G, B)
    local v2 = vector.dot(v1, (Vector3.new(0.4122214615345001, 0.5363325476646423, 0.05144599452614784)))
        ^ 0.3333333333333333
    local v3 = vector.dot(v1, (Vector3.new(0.21190349757671356, 0.6806995272636414, 0.10739696025848389)))
        ^ 0.3333333333333333
    local v4 = vector.dot(v1, (Vector3.new(0.08830246329307556, 0.2817188501358032, 0.6299787163734436)))
        ^ 0.3333333333333333
    local v5 = v2 * 0.2104542553 + v3 * 0.793617785 - v4 * 0.0040720468
    local v6 = v2 * 1.9779984951 - v3 * 2.428592205 + v4 * 0.4505937099
    local v7 = v2 * 0.0259040371 + v3 * 0.7827717662 - v4 * 0.808675766
    local v8 = vector.create(v5, v6, v7)
    local R_2 = a2.R
    local G_2 = a2.G
    local B_2 = a2.B
    v2 = vector.create(R_2, G_2, B_2)
    v3 = vector.dot(v2, (Vector3.new(0.4122214615345001, 0.5363325476646423, 0.05144599452614784)))
        ^ 0.3333333333333333
    v4 = vector.dot(v2, (Vector3.new(0.21190349757671356, 0.6806995272636414, 0.10739696025848389)))
        ^ 0.3333333333333333
    local v9 = vector.dot(v2, (Vector3.new(0.08830246329307556, 0.2817188501358032, 0.6299787163734436)))
        ^ 0.3333333333333333
    v6 = v3 * 0.2104542553 + v4 * 0.793617785 - v9 * 0.0040720468
    v7 = v3 * 1.9779984951 - v4 * 2.428592205 + v9 * 0.4505937099
    local v10 = v3 * 0.0259040371 + v4 * 0.7827717662 - v9 * 0.808675766
    v5 = vector.create(v6, v7, v10)
    v4 = toSrgb((vector.lerp(v8, v5, a3)))
    v3 = vector.clamp(v4, Vector3.new(0, 0, 0), (Vector3.new(1, 1, 1)))

    return Color3.new(v3.x, v3.y, v3.z)
end

return v1