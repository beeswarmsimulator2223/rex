-- Script path: game:GetService("ReplicatedStorage").CharacterIK.Rig
-- Decompile time: 11.71 ms

local u0 = {}
local Auto = require(script.Parent.Auto)
local new = Vector3.new
local u7 = {
    Root = "Torso_Control",
    ArmDown = 68,
    AnkleHeight = 0.274,
    HeadLever = 2.3,
    HeadTop = 0.95,
    Shoulder = Vector3.new(0.5, 1.2999999523162842, 0),
    KneeOut = 0,
    ArmTwist = 30,
    MoveShoulders = false,
}
u7.LegLength = Auto.REF_LEG
u7.Foot = {heel = 0.275, toe = 0.507, width = 0.498}
u7.SoleNormal = {L = Vector3.new(0, 1, 0), R = Vector3.new(0, 1, 0)}
u7.GuardPoints = {
    {"chest", (Vector3.new(0, 0.25, -0.41999998688697815))},
    {"chest", (Vector3.new(-0.5, 0.3499999940395355, -0.10000000149011612))},
    {"chest", (Vector3.new(0.5, 0.3499999940395355, -0.10000000149011612))},
    {"head", (Vector3.new(0, 0.3499999940395355, -0.3799999952316284))},
}
u7.Limits = {
    pelvis = 40,
    spine1 = 30,
    spine2 = 30,
    chest = 30,
    upperChest = 25,
    neck = 40,
    head = 45,
    shoulder = 25,
    hand = 75,
    foot = 75,
    toe = 70,
}
u7.Follow = {
    spine1 = 24,
    spine2 = 22,
    chest = 20,
    upperChest = 20,
    neck = 17,
    head = 15,
    shoulder = 16,
    upper = 13,
    fore = 11,
    hand = 10,
}
u7.FaceKeys = {Blink = {"LeftBlink", "RightBlink"}, Stare = {}, Anger = {}, Fear = {}}
u0.DEFAULTS = u7
local u33 = {}

local function merge(a1) -- Line: 74; upvalues: u7 (val)
    local v1
    local v2 = table.clone(a1)
    local v3 = nil
    local v4 = nil

    for i, j in u7, v3, v4 do
        if v2[i] == nil then
            v2[i] = j
        elseif type(j) == "table"
            and type(v2[i]) == "table"
            and i ~= "GuardPoints"
            and i ~= "Eyes" then
            v1 = table.clone(j)

            for k, n in v2[i] do
                v1[k] = n
            end

            v2[i] = v1
        end
    end

    return v2
end

local function derive(a1) -- Line: 91; upvalues: new (val)
    local foot, foot_2, fore, fore_2, hand, hand_2, hand_3, hand_4, shoulder, shoulder_2, shoulder_3, shoulder_4,
        toe_2, toe_3, upper, upper_2, v1, v2
    local Body = a1.Body
    local Arms = a1.Arms
    local Legs = a1.Legs
    local v3 = false

    if type(Body) == "table" then
        v3 = false

        if type(Arms) == "table" then
            v3 = type(Legs) == "table"
        end
    end

    assert(v3, "rig profile: Body, Arms and Legs are needed")

    if not a1.MoveShoulders then
        v2 = {}

        for i, j in Arms do
            v2[i] = (table.clone(j))
            v2[i].shoulder = nil
        end

        Arms = v2
        a1.Arms = v2
    end

    v2 = {}
    v3 = {}

    local function set(a1, a2, a3) -- Line: 106
        if a2 then
            a1[a2] = a3
        end
    end

    local v4 = nil
    local v5 = nil
    local v6 = a1

    for k, n in Body, v4, v5 do
        v1 = v6.Limits[k]

        if n then
            v2[n] = v1
        end

        v1 = v6.Follow[k]

        if n then
            v3[n] = v1
        end
    end

    v4 = nil
    v5 = nil

    for m, i5 in Arms, v4, v5 do
        shoulder = i5.shoulder
        shoulder_2 = v6.Limits.shoulder

        if shoulder then
            v2[shoulder] = shoulder_2
        end

        hand = i5.hand
        hand_2 = v6.Limits.hand

        if hand then
            v2[hand] = hand_2
        end

        shoulder_3 = i5.shoulder
        shoulder_4 = v6.Follow.shoulder

        if shoulder_3 then
            v3[shoulder_3] = shoulder_4
        end

        upper = i5.upper
        upper_2 = v6.Follow.upper

        if upper then
            v3[upper] = upper_2
        end

        fore = i5.fore
        fore_2 = v6.Follow.fore

        if fore then
            v3[fore] = fore_2
        end

        hand_3 = i5.hand
        hand_4 = v6.Follow.hand

        if hand_3 then
            v3[hand_3] = hand_4
        end
    end

    v4 = nil
    v5 = nil

    for i6, i7 in Legs, v4, v5 do
        foot = i7.foot
        foot_2 = v6.Limits.foot

        if foot then
            v2[foot] = foot_2
        end

        toe_2 = i7.toe
        toe_3 = v6.Limits.toe

        if toe_2 then
            v2[toe_2] = toe_3
        end
    end

    v6.limitsByName = v2
    v6.followByName = v3
    v6.heel = new(0, -v6.AnkleHeight, v6.Foot.heel * 0.9)
    v6.ball = new(0, -v6.AnkleHeight, -v6.Foot.toe * 0.7)
    v6.toeRest = v6.Foot.toe * 0.7
    local v7 = -v6.Foot.heel * 0.85
    v4 = v6.Foot.toe * 0.8
    v6.heelProbe = v7
    v6.toeProbe = v4

    return v6
end

local function folder() -- Line: 136
    return script.Parent:FindFirstChild("Rigs")
end

function u0.named(a1) -- Line: 141; upvalues: u33 (val), derive (val), merge (val); types: a1: string
    local v1 = "name:" .. a1

    if u33[v1] then
        return u33[v1]
    end

    local Rigs = script.Parent:FindFirstChild("Rigs")
    local v2 = Rigs and Rigs:FindFirstChild(a1)

    if v2 and v2:IsA("ModuleScript") then
        local v3 = derive((merge((require(v2)))))
        v3.Name = v3.Name or a1
        u33[v1] = v3

        return v3
    end

    return nil
end

function u0.get(a1) -- Line: 158; upvalues: u33 (val), derive (val), merge (val), u0 (val); types: a1: userdata
    local v1
    local CharacterRig = a1:FindFirstChild("CharacterRig")

    if CharacterRig and CharacterRig:IsA("ModuleScript") then
        v1 = u33[CharacterRig]

        if not v1 then
            v1 = derive((merge((require(CharacterRig)))))
            local Name = v1.Name or a1.Name
            v1.Name = Name
            u33[CharacterRig] = v1
        end

        return v1
    end

    local Attribute = a1:GetAttribute("CharacterRig")
    v1 = not (typeof(Attribute) ~= "string") and u0.named(Attribute) or nil

    if v1 then
        return v1
    end

    if typeof(Attribute) == "string" then
        warn("[CharacterIK] no rig profile named " .. Attribute .. " in Rigs - working one out from its bones")
    end

    return u0.match(a1) or u0.auto(a1)
end

function u0.match(a1) -- Line: 182; upvalues: u0 (val), Auto (val); types: a1: userdata
    local err, success
    local Rigs = script.Parent:FindFirstChild("Rigs")

    if not Rigs then
        return nil
    end

    local v1 = {}

    for i, j in Rigs:GetChildren() do
        if j:IsA("ModuleScript") then
            table.insert(v1, j.Name)
        end
    end

    table.sort(v1)

    local Attribute = Rigs:GetAttribute("Default")

    if typeof(Attribute) == "string" then
        table.insert(v1, 1, Attribute)
    end

    for k, n in v1 do
        success, err = pcall(u0.named, n)

        if success and err and err.Body and Auto.fits(a1, err) then
            return err
        end
    end

    return nil
end

local u43 = setmetatable(
    {},
    {__mode = "k"}
)

function u0.auto(a1) -- Line: 209; upvalues: u43 (val), Auto (val), derive (val), merge (val); types: a1: userdata
    local v1 = u43[a1]

    if v1 then
        return v1
    end

    local v2, v3 = Auto.draft(a1, a1.Name)

    if #v3 > 0 then
        warn("[CharacterIK] " .. (a1:GetFullName()) .. ": " .. table.concat(v3, "; "))
    end

    v1 = derive((merge(v2)))
    local Name = v1.Name or a1.Name
    v1.Name = Name
    u43[a1] = v1

    return v1
end

function u0.default() -- Line: 226
    local err, success
    local Rigs = script.Parent:FindFirstChild("Rigs")

    if not Rigs then
        return nil
    end

    local Attribute = Rigs:GetAttribute("Default")

    if typeof(Attribute) == "string" and Rigs:FindFirstChild(Attribute) then
        return Attribute
    end

    local v1 = {}

    for i, j in Rigs:GetChildren() do
        if j:IsA("ModuleScript") then
            table.insert(v1, j.Name)
        end
    end

    table.sort(v1)

    for k, n in v1 do
        success, err = pcall(require, Rigs[n])

        if success and type(err) == "table" and err.Body then
            return n
        end
    end

    return nil
end

function u0.scale(a1, a2) -- Line: 253; upvalues: u0 (val), Auto (val); types: a1: userdata
    local v1 = a2 or u0.get(a1)
    local v2 = Auto.legLength(a1, v1.Legs)

    if v2 and v1.LegLength and not (v1.LegLength <= 0) then
        local v3 = v2 / v1.LegLength

        if (math.abs(v3 - 1)) < 0.01 then
            return 1
        end

        return v3
    end

    return 1
end

function u0.facePoses(a1, a2) -- Line: 268; types: a1: userdata
    local FacePoses = a1:FindFirstChild("FacePoses")
    local v1 = FacePoses and FacePoses:IsA("ModuleScript") and FacePoses or nil

    if not v1 and a2.Face then
        local v2 = script.Parent:FindFirstChild("Rigs")
        v1 = v2 and v2:FindFirstChild(a2.Face)
    end

    if v1 and v1:IsA("ModuleScript") then
        local success, err = pcall(require, v1)
        return success and not (type(err) ~= "table") and err or nil
    end

    return nil
end

return u0