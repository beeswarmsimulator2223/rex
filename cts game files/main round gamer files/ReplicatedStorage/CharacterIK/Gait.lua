-- Script path: game:GetService("ReplicatedStorage").CharacterIK.Gait
-- Decompile time: 61.63 ms

local u0 = {
    FIELDS = {
        Cadence = 1,
        RunCadence = 1,
        Width = 1,
        StandWidth = 1,
        StepHeight = 1,
        HipSway = 1,
        HipRoll = 1,
        HipTwist = 1,
        ShoulderTwist = 1,
        ArmSwing = 1,
        ArmsOut = 0,
        ElbowBend = 1,
        Bounce = 1,
        Lean = 1,
        Nod = 1,
        ToeOut = 1,
        KneeOut = 0,
        HeelStrike = 1,
        HipPop = 1,
        RestingKnee = 1,
        HeadTilt = 1,
        CrossAnkles = 1,
    },
    IDLES = {
        shift = 1,
        stretch = 1,
        shoulders = 1,
        neck = 1,
        look = 1,
        hips = 1,
        behind = 1,
        tap = 1,
        rock = 1,
        hand = 1,
        sleepy = 1,
        fold = 0,
    },
    STYLES = {
        Feminine = {},
        Masculine = {
            Cadence = 0.88,
            RunCadence = 0.95,
            Width = 1.6,
            StandWidth = 3,
            StepHeight = 0.9,
            HipSway = 0.35,
            HipRoll = 0.35,
            HipTwist = 0.55,
            ShoulderTwist = 1.7,
            ArmSwing = 1.15,
            ArmsOut = 7,
            ElbowBend = 0.75,
            Bounce = 1.25,
            Lean = 1.1,
            Nod = 0.6,
            ToeOut = 1.5,
            HeelStrike = 1.15,
            HipPop = 0.35,
            RestingKnee = 0.2,
            HeadTilt = 0.35,
            CrossAnkles = 0,
            Idle = {
                shift = 0.8,
                hips = 0.6,
                hand = 0.3,
                tap = 0.6,
                behind = 1.4,
                stretch = 1.3,
                shoulders = 1.4,
                neck = 1.2,
                fold = 1.5,
            },
        },
    },
}

local function lay(a1, a2) -- Line: 75; upvalues: u0 (val)
    if type(a2) ~= "table" then
        return
    end

    for i, j in a2 do
        if u0.FIELDS[i] ~= nil and type(j) == "number" and j == j then
            a1[i] = j
        end
    end
end

function u0.read(a1, a2) -- Line: 87; upvalues: u0 (val), lay (val); types: a1: userdata
    local v1
    local v2 = table.clone(u0.FIELDS)
    local Attribute = a1:GetAttribute("GaitStyle")

    if typeof(Attribute) ~= "string" then
        Attribute = a2 and a2.GaitStyle
    end

    if Attribute ~= nil and u0.STYLES[Attribute] == nil then
        warn("[CharacterIK] " .. a1.Name .. ": no walk style named " .. (tostring(Attribute)) .. " (Gait.STYLES)")
    end

    local v3 = Attribute and u0.STYLES[Attribute]
    local u42 = table.clone(u0.IDLES)

    lay(v2, v3)
    lay(v2, a2 and a2.Gait)

    local function layIdle(a1) -- Line: 100; upvalues: u42 (val)
        if type(a1) == "table" then
            for i, j in a1 do
                if u42[i] ~= nil and type(j) == "number" and j == j then
                    u42[i] = (math.max(j, 0))
                end
            end
        end
    end

    layIdle(v3 and v3.Idle)

    local Idle_2 = a2

    if Idle_2 then
        Idle_2 = false

        if type(a2.Gait) == "table" then
            Idle_2 = a2.Gait.Idle
        end
    end

    layIdle(Idle_2)

    for i in u0.FIELDS do
        v1 = a1:GetAttribute("Gait" .. i)

        if type(v1) == "number" and v1 == v1 then
            v2[i] = v1
        end
    end

    for j in u0.IDLES do
        v3 = a1:GetAttribute("GaitIdle" .. (string.upper((string.sub(j, 1, 1)))) .. (string.sub(j, 2)))

        if type(v3) == "number" and v3 == v3 then
            u42[j] = (math.max(v3, 0))
        end
    end

    v2.Idle = u42

    return v2
end

function u0.watch(a1, a2, a3) -- Line: 128; upvalues: u0 (val); types: a1: userdata, a3: function
    return a1.AttributeChanged:Connect(function(a1_2) -- Line: 129; upvalues: a3 (val), u0 (upval), a1 (val), a2 (val)
        if string.sub(a1_2, 1, 4) == "Gait" then
            a3(u0.read(a1, a2))
        end
    end)
end

return u0