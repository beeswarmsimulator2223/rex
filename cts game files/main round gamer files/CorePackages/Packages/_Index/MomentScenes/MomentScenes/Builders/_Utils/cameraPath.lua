-- Script path: game:GetService("CorePackages").Packages._Index.MomentScenes.MomentScenes.Builders._Utils.cameraPath
-- Decompile time: 6.52 ms

local function wrap01(a1) -- Line: 21; types: a1: number
    if a1 < 0 then
        return 0
    end

    if a1 > 1 then
        return a1 - math.floor(a1)
    end

    return a1
end

local function catmull(a1, a2, a3, a4, a5)
    -- Line: 31
    -- types: a1: number, a2: number, a3: number, a4: number, a5: number
    local v1 = a5 * a5
    local v2 = v1 * a5

    return (a2 * 2 + (-a1 + a3) * a5 + (a1 * 2 - a2 * 5 + a3 * 4 - a4) * v1
        + (-a1 + a2 * 3 - a3 * 3 + a4) * v2)
        * 0.5
end

local function wrappedKey(a1, a2) -- Line: 37; types: a1: table, a2: number
    local v1 = #a1
    return a1[(a2 - 1) % v1 + 1]
end

local function sampleSegment(a1, a2, a3, a4) -- Line: 42; types: a1: table, a2: number, a3: number, a4: number
    local v1, v2, v3, v4, v5
    local v6 = #a1

    if not (v6 >= 3) then
        v1 = a1[a2]
    else
        v2 = a2 - 1
        v3 = #a1
        v1 = a1[(v2 - 1) % v3 + 1]
    end

    v2 = a1[a2]
    v3 = a1[a3]

    if not (v6 >= 3) then
        v4 = a1[a3]
    else
        v5 = a3 + 1
        local v7 = #a1
        v4 = a1[(v5 - 1) % v7 + 1]
    end

    local yawDegrees = v1.yawDegrees
    local yawDegrees_2 = v2.yawDegrees
    local yawDegrees_3 = v3.yawDegrees
    local yawDegrees_4 = v4.yawDegrees
    local v8 = a4 * a4
    local v9 = v8 * a4
    v5 = (yawDegrees_2 * 2 + (-yawDegrees + yawDegrees_3) * a4
        + (yawDegrees * 2 - yawDegrees_2 * 5 + yawDegrees_3 * 4 - yawDegrees_4) * v8
        + (-yawDegrees + yawDegrees_2 * 3 - yawDegrees_3 * 3 + yawDegrees_4) * v9)
        * 0.5
    local pitchDegrees = v1.pitchDegrees
    local pitchDegrees_2 = v2.pitchDegrees
    local pitchDegrees_3 = v3.pitchDegrees
    local pitchDegrees_4 = v4.pitchDegrees
    v9 = a4 * a4
    local v10 = v9 * a4

    return v5,
        (pitchDegrees_2 * 2 + (-pitchDegrees + pitchDegrees_3) * a4
            + (pitchDegrees * 2 - pitchDegrees_2 * 5 + pitchDegrees_3 * 4 - pitchDegrees_4) * v9
            + (-pitchDegrees + pitchDegrees_2 * 3 - pitchDegrees_3 * 3 + pitchDegrees_4) * v10)
            * 0.5
end

local function sampleKeys(a1, a2) -- Line: 52; upvalues: sampleSegment (val); types: a1: table, a2: number
    local v1, v2, v3, v4

    if #a1 == 0 then
        return 0, 0
    end

    if #a1 == 1 then
        return a1[1].yawDegrees, a1[1].pitchDegrees
    end

    local v5 = if not (a2 < 0) then if not (a2 > 1) then a2 else a2 - math.floor(a2) else 0
    local v6 = a1[1]
    local v7 = a1[#a1]

    if v5 <= v6.alpha then
        return v6.yawDegrees, v6.pitchDegrees
    end

    if v7.alpha <= v5 then
        v2 = 1 - v7.alpha

        if v2 <= 0 then
            return v7.yawDegrees, v7.pitchDegrees
        end

        return sampleSegment(a1, #a1, 1, (v5 - v7.alpha) / v2)
    end

    v2 = #a1 - 1

    for i = 1, v2 do
        v3 = a1[i]
        v4 = a1[i + 1]

        if v5 <= v4.alpha then
            v1 = v4.alpha - v3.alpha
            return sampleSegment(a1, i, i + 1, if not (v1 > 0) then 0 else (v5 - v3.alpha) / v1)
        end
    end

    return v7.yawDegrees, v7.pitchDegrees
end

local function cframeAroundLookAt(a1, a2, a3, a4) -- Line: 84; types: a1: vector, a2: number, a3: number, a4: number
    return CFrame.lookAt(a1 + (((CFrame.Angles(0, math.rad(a3), 0)) * CFrame.Angles(-math.rad(a4), 0, 0)):VectorToWorldSpace((Vector3.new(0, 0, a2)))), a1)
end

local function cframeAroundCamera(a1, a2, a3, a4)
    -- Line: 108
    -- types: a1: userdata, a2: number, a3: number, a4: number
    local v1 = a1.Position + a1.LookVector * a2
    local v2 = CFrame.fromAxisAngle(Vector3.new(0, 1, 0), (math.rad(a3)))
    local v3 = (CFrame.fromAxisAngle(v2:VectorToWorldSpace(a1.RightVector), -(math.rad(a4))))
        * v2

    return CFrame.new(v1) * v3 * CFrame.new(-v1) * a1
end

local u9 = {
    {alpha = 0, yawDegrees = 0, pitchDegrees = 0},
    {alpha = 0.35, yawDegrees = 8, pitchDegrees = 4},
    {alpha = 0.7, yawDegrees = -6, pitchDegrees = 2},
    {alpha = 1, yawDegrees = 0, pitchDegrees = 0},
}
local v1 = {{alpha = 0, yawDegrees = 0, pitchDegrees = 12}, {alpha = 1, yawDegrees = 360, pitchDegrees = 12}}
local v2 = {{alpha = 0, yawDegrees = 0, pitchDegrees = 0}}
local u19 = {static = v2, subtle = u9, closeup = u9, fullOrbit = v1}

return {
    eval = function(a1, a2, a3, a4)
        -- Line: 95
        -- upvalues: sampleKeys (val), cframeAroundLookAt (val)
        -- types: a1: vector, a2: number, a3: table, a4: number
        local v1, v2 = sampleKeys(a3, a4)
        return cframeAroundLookAt(a1, a2, v1, v2)
    end,
    evalAroundCamera = function(a1, a2, a3, a4)
        -- Line: 123
        -- upvalues: sampleKeys (val), cframeAroundCamera (val)
        -- types: a1: userdata, a2: number, a3: table, a4: number
        local v1, v2 = sampleKeys(a3, a4)
        return (cframeAroundCamera(a1, a2, v1, v2))
    end,
    cframeAroundLookAt = cframeAroundLookAt,
    cframeAroundCamera = cframeAroundCamera,
    sampleKeys = sampleKeys,
    resolve = function(a1) -- Line: 151; upvalues: u19 (val), u9 (val); types: a1: string?
        if a1 ~= "static" and a1 ~= "subtle" and a1 ~= "closeup" and a1 ~= "fullOrbit" then
            return u9
        end

        return u19[a1]
    end,
    framingFor = function(a1) -- Line: 161; types: a1: string?
        if a1 == "closeup" then
            return "face"
        end

        return "standing"
    end,
    EMOTE_ORBIT = u9,
    FULL_ORBIT = v1,
    STATIC = v2,
}