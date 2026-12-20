-- Script path: game:GetService("ReplicatedStorage").VehicleModuleScripts.MiscMounts
-- Decompile time: 272.66 ms

local v1
local RunService = game:GetService("RunService")
local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local u15 = {
    RATE_SMALL = {cal = 7.62, hz = 270, vt = 180},
    RATE_HMG = {cal = 12.7, hz = 180, vt = 120},
    RATE_HEAVY = {cal = 152, hz = 5, vt = 2},
    RATE_SIGHT = {hz = 270, vt = 180},
    ACCEL_TIME = 0.15,
}

local function handCannon(a1) -- Line: 22
    return {hz = 8, vt = 4, cal = a1}
end

local function handMG(a1) -- Line: 25
    return {hz = 15, vt = 30, cal = a1}
end

u15.PROFILES = {
    ["Cabin M"] = {{cal = 152, hz = 5, vt = 2}},
    ["M3 Lee"] = {{cal = 75, hz = 2.2, vt = 2.3}},
    ["T-35"] = {{cal = 45, hz = 8, vt = 4}, {cal = 7.62, hz = 15, vt = 30}},
    ["O-I"] = {{cal = 47, hz = 8, vt = 4}, {cal = 7.62, hz = 15, vt = 30}},
    ["T-100"] = {{cal = 45, hz = 8, vt = 4}, {cal = 7.62, hz = 15, vt = 30}},
    ["FCM F1"] = {{cal = 47, hz = 8, vt = 4}, {cal = 7.62, hz = 15, vt = 30}},
    ["KV-4 (Moskvin)"] = {{cal = 45, hz = 8, vt = 4}},
    ["KV-220"] = {{cal = 7.62, hz = 15, vt = 30}},
    ["KV-225"] = {{cal = 7.62, hz = 15, vt = 30}},
    ["Object Lisoped"] = {{cal = 75, hz = 8, vt = 4}},
    ["AFG MK 1"] = {{cal = 100, hz = 8, vt = 4}, {cal = 75, hz = 8, vt = 4}},
    ["AFG MK 1 Early"] = {{cal = 100, hz = 8, vt = 4}, {cal = 75, hz = 8, vt = 4}},
    ["AFG MK 2"] = {{cal = 75, hz = 8, vt = 4}, {cal = 20, hz = 15, vt = 30}},
    ["Battlepacks 100"] = {{cal = 20, hz = 15, vt = 30}},
    ["M1A2 SEPV3"] = {{cal = 12.7, hz = 90, vt = 70, stab = true}, {cal = 7.62, stab = false}},
    ["M1A2 SEPV3 TUSK II"] = {{cal = 12.7, hz = 90, vt = 70, stab = true}, {cal = 7.62, stab = false}},
    ["Leopard 2A7+"] = {{cal = 12.7, hz = 60, vt = 30, stab = true}},
}

local function caliberRates(a1) -- Line: 86; upvalues: u15 (val)
    local RATE_SMALL = u15.RATE_SMALL
    local RATE_HMG = u15.RATE_HMG
    local RATE_HEAVY = u15.RATE_HEAVY

    if a1 <= RATE_SMALL.cal then
        return RATE_SMALL.hz, RATE_SMALL.vt
    end

    if a1 <= RATE_HMG.cal then
        local v1 = (math.log(a1 / RATE_SMALL.cal))
            / math.log(RATE_HMG.cal / RATE_SMALL.cal)
        return RATE_SMALL.hz * (RATE_HMG.hz / RATE_SMALL.hz) ^ v1,
            RATE_SMALL.vt * (RATE_HMG.vt / RATE_SMALL.vt) ^ v1
    end

    local v2 = math.clamp((math.log(a1 / RATE_HMG.cal)) / math.log(RATE_HEAVY.cal / RATE_HMG.cal), 0, 1)

    return RATE_HMG.hz * (RATE_HEAVY.hz / RATE_HMG.hz) ^ v2,
        RATE_HMG.vt * (RATE_HEAVY.vt / RATE_HMG.vt) ^ v2
end

u15.caliberRates = caliberRates

local function wrap(a1) -- Line: 99
    return (a1 + 3.141592653589793) % 6.283185307179586 - 3.141592653589793
end

local function alignAbout(a1, a2, a3) -- Line: 105
    local XVector = a2.XVector
    local YVector = a2.YVector
    local ZVector = a2.ZVector
    local XVector_2 = a3.XVector
    local YVector_2 = a3.YVector
    local ZVector_2 = a3.ZVector
    local v1 = a1:Dot((XVector:Cross(XVector_2)) + YVector:Cross(YVector_2) + (ZVector:Cross(ZVector_2)))
    local v2 = (XVector:Dot(XVector_2)) + YVector:Dot(YVector_2) + ZVector:Dot(ZVector_2)
        - ((a1:Dot(XVector)) * a1:Dot(XVector_2) + (a1:Dot(YVector)) * a1:Dot(YVector_2)
            + (a1:Dot(ZVector)) * a1:Dot(ZVector_2))

    if (math.abs(v1)) < 1e-09 and (math.abs(v2)) < 1e-09 then
        return 0
    end

    return (math.atan2(v1, v2))
end

local function rotAbout(a1, a2, a3) -- Line: 117
    return (CFrame.new(a2)) * CFrame.fromAxisAngle(a1, a3) * CFrame.new(-a2)
end

local function aimDelta(a1, a2, a3, a4) -- Line: 122; upvalues: alignAbout (val)
    local Magnitude, v1, v2
    local v3 = 0
    local v4 = a3

    for i = 1, 2 do
        v2 = a4 - v4.Position
        Magnitude = v2.Magnitude

        if Magnitude < 0.001 or 0.999 < (math.abs(v2.Y / Magnitude)) then
            break
        end

        v1 = alignAbout(a1, v4, CFrame.lookAt(v4.Position, a4))
        v3 = v3 + v1

        if (math.abs(v1)) < 0.005 then
            break
        end

        v4 = (CFrame.new(a2)) * CFrame.fromAxisAngle(a1, v3) * CFrame.new(-a2)
            * a3
    end

    return v3
end

local function pickLimited(a1, a2, a3, a4) -- Line: 142
    local v1 = a1 + a2

    if a3 <= v1 and v1 <= a4 then
        return v1
    end

    local v2 = v1 - 6.283185307179586 * math.sign(a2)

    if a3 <= v2 and v2 <= a4 then
        return v2
    end

    if (math.abs((v1 - a3 + 3.141592653589793) % 6.283185307179586 - 3.141592653589793))
        < math.abs((v1 - a4 + 3.141592653589793) % 6.283185307179586 - 3.141592653589793) then
        return a3
    end

    return a4
end

local function follow(a1, a2, a3, a4, a5) -- Line: 157
    local v1, v2, v3, v4, v5
    local v6 = a5
    local v7, v8, v9 = a1, a2, a4

    while v6 > 1e-06 do
        v2 = math.min(v6, 0.008333333333333333)
        v6 = v6 - v2
        v3 = v8 - v7.theta

        if (math.abs(v3)) < 1e-06 and (math.abs(v7.omega)) <= v9 * v2 then
            v7.theta = v8
            v7.omega = 0

            return
        end

        v5 = math.sign(v3)
        v1 = math.sqrt(2 * v9 * (math.abs(v3)))
        v7.omega = v7.omega
            + math.clamp(v5 * math.min(v10, v1) - v7.omega, -v9 * v2, v9 * v2)
        v4 = v7.omega * v2

        if v3 > 0 and v3 <= v4 then
            v7.theta = v8
            v7.omega = 0

            return
        end

        if v3 < 0 and v4 <= v3 then
            v7.theta = v8
            v7.omega = 0

            return
        end

        v7.theta = v7.theta + v4
    end
end

local function qpwSkips(a1, a2) -- Line: 185
    local v1
    local Parent = a1.Parent

    if not string.find(a1.Name, "Sight") and not a1:GetAttribute("Health") then
        if a1.Name == "GunBrick" and Parent and Parent:GetAttribute("Health") then
            return true
        end

        if not string.find(a1.Name, "Tire")
            and not string.find(a1.Name, "Rim")
            and not a1:GetAttribute("Spin") then
            v1 = false

            if string.find(a1.Name, "Wheel") ~= nil then
                v1 = a2:GetAttribute("Wheeled") == true
            end

            return v1
        end

        return true
    end

    if Parent and Parent.Name == "Sight" then
        return true
    end

    if a1.Name == "GunBrick" and Parent and Parent:GetAttribute("Health") then
        return true
    end

    if not string.find(a1.Name, "Tire")
        and not string.find(a1.Name, "Rim")
        and not a1:GetAttribute("Spin") then
        v1 = false

        if string.find(a1.Name, "Wheel") ~= nil then
            v1 = a2:GetAttribute("Wheeled") == true
        end

        return v1
    end

    return true
end

local function attrFrom(a1, a2) -- Line: 199
    local Attribute

    for i, v in ipairs(a1) do
        Attribute = v:GetAttribute(a2)

        if Attribute ~= nil then
            return Attribute
        end
    end

    return nil
end

local function caliberOf(a1) -- Line: 209
    local Config = a1:FindFirstChild("Config")
    local GunCaliber = Config and Config:FindFirstChild("GunCaliber")

    return GunCaliber and tonumber(GunCaliber.Value) or nil
end

function u15.convert(a1, a2) -- Line: 215; upvalues: qpwSkips (val), u15 (val), caliberRates (val), attrFrom (val)
    local Attachment0, Attachment0_2, Attachment1, Attachment1_2, CFrame_2, Descendants, Magnitude, MaxTorque,
        ObjectValue, ObjectValue_2, ObjectValue_3, Parent, Parent_2, Parent_3, UpVector, WorldAxis, WorldAxis_2,
        WorldCFrame, WorldSecondaryAxis, _ipairs, _ipairs_2, drivable, edge, find, hinge, motor, subtreeGuns, u1908,
        u2342, u62, union, v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19, v20,
        v21, v22, v23, v24, v25, v26, v27, v28, v29, v30, v31, v32, v33, v34, v35, v36, v37, v38, v39
    local dispatch = 0

    while true do
        if dispatch < 103 then
            if dispatch < 67 then
                if dispatch < 52 then
                    if dispatch < 25 then
                        if dispatch < 24 then
                            u2342 = {}

                            function find(a1) -- Line: 217; upvalues: u2342 (val)
                                local v1, v2
                                local v3 = a1

                                while u2342[v3] do
                                    if u2342[v3] == v3 then
                                        v1 = a1
                                        break
                                    end

                                    v3 = u2342[v3]
                                end

                                while u2342[v1] do
                                    if u2342[v1] == v3 then
                                        break
                                    end

                                    v2 = u2342[v1]
                                    u2342[v1] = v3
                                    v1 = v2
                                end

                                return v3
                            end

                            function union(a1, a2) -- Line: 229; upvalues: find (val), u2342 (val)
                                if a1 and a2 and a1:IsA("BasePart") and a2:IsA("BasePart") then
                                    local v1 = find(a1)
                                    local v2 = find(a2)

                                    if v1 ~= v2 then
                                        u2342[v1] = v2
                                    end
                                end
                            end

                            Descendants = a1:GetDescendants()
                            v36 = {}
                            v37 = {}
                            v38 = {}
                            local dispatchExit = nil
                            v1, v2 = a1, a2

                            for i2, i3 in ipairs(Descendants) do
                                local dispatch2 = 1

                                while true do
                                    if dispatch2 < 12 then
                                        if dispatch2 < 6 then
                                            if dispatch2 < 3 then
                                                dispatch2 = if dispatch2 < 2 then
                                                    if not i3:IsA("WeldConstraint") then 3 else 2
                                                else
                                                    if i3.Enabled then 4 else 3
                                            elseif dispatch2 < 4 then
                                                dispatch2 = if not i3:IsA("JointInstance") then 11 else 4
                                            elseif dispatch2 < 5 then
                                                v7 = i3.Part0
                                                v8 = i3.Part1

                                                if not v7 then
                                                    break
                                                else
                                                    dispatch2 = 5
                                                end
                                            elseif not v8 then
                                                break
                                            else
                                                dispatch2 = 6
                                            end
                                        elseif dispatch2 < 9 then
                                            if not (dispatch2 < 7) then
                                                if not (dispatch2 < 8) then
                                                    break
                                                end

                                                dispatch2 = if v8:IsA("BasePart") then 9 else 8
                                            elseif not v7:IsA("BasePart") then
                                                break
                                            else
                                                dispatch2 = 7
                                            end
                                        elseif dispatch2 < 10 then
                                            v9 = find(v7)
                                            v10 = find(v8)

                                            if v9 == v10 then
                                                break
                                            else
                                                dispatch2 = 10
                                            end
                                        elseif dispatch2 < 11 then
                                            u2342[v9] = v10
                                            break
                                        else
                                            dispatch2 = if not i3:IsA("BodyGyro") then 16 else 12
                                        end
                                    elseif dispatch2 < 17 then
                                        if dispatch2 < 14 then
                                            dispatch2 = if dispatch2 < 13 then
                                                if i3.Name ~= "MiscAll" then 16 else 13
                                            else
                                                if not i3.Parent then 16 else 14
                                        elseif dispatch2 < 15 then
                                            dispatch2 = if not i3.Parent:IsA("BasePart") then 16 else 15
                                        elseif dispatch2 < 16 then
                                            table.insert(v36, i3)
                                            break
                                        else
                                            dispatch2 = if not i3:IsA("HingeConstraint") then 18 else 17
                                        end
                                    elseif dispatch2 < 20 then
                                        if dispatch2 < 18 then
                                            table.insert(v37, i3)
                                            break
                                        elseif dispatch2 < 19 then
                                            if not i3:IsA("Script") then
                                                break
                                            else
                                                dispatch2 = 19
                                            end
                                        elseif i3.Name ~= "qPerfectionWeld" then
                                            break
                                        else
                                            dispatch2 = 20
                                        end
                                    elseif not (dispatch2 < 21) then
                                        if not (dispatch2 < 22) then
                                            table.insert(v38, i3.Parent)
                                            break
                                        end

                                        if not i3.Parent:IsA("Model") then
                                            break
                                        else
                                            dispatch2 = 22
                                        end
                                    elseif not i3.Parent then
                                        break
                                    else
                                        dispatch2 = 21
                                    end
                                end

                                if dispatchExit then
                                    break
                                end
                            end

                            dispatch = 24
                        else
                            dispatch = if #v36 ~= 0 then 26 else 25
                        end
                    elseif dispatch < 26 then
                        return 0
                    elseif dispatch < 51 then
                        v39 = {}
                        local dispatchExit2 = nil

                        for i4, j in ipairs(v38) do
                            local dispatch3 = 27

                            while true do
                                if dispatch3 < 29 then
                                    if dispatch3 < 28 then
                                        v8 = j.PrimaryPart
                                        dispatch3 = if v8 then 29 else 28
                                    else
                                        v8 = j:FindFirstChildWhichIsA("BasePart", true)
                                        dispatch3 = 29
                                    end
                                elseif not (dispatch3 < 30) then
                                    if not (dispatch3 < 41) then
                                        local dispatchExit4 = nil

                                        for k2, n in pairs(v9) do
                                            local dispatch5 = 42

                                            while true do
                                                if dispatch5 < 45 then
                                                    if dispatch5 < 43 then
                                                        if not k2 then
                                                            break
                                                        else
                                                            dispatch5 = 43
                                                        end
                                                    elseif dispatch5 < 44 then
                                                        if not n then
                                                            break
                                                        else
                                                            dispatch5 = 44
                                                        end
                                                    elseif not k2:IsA("BasePart") then
                                                        break
                                                    else
                                                        dispatch5 = 45
                                                    end
                                                elseif dispatch5 < 47 then
                                                    if not (dispatch5 < 46) then
                                                        break
                                                    end

                                                    dispatch5 = if n:IsA("BasePart") then 47 else 46
                                                else
                                                    if not (dispatch5 < 48) then
                                                        u2342[v15] = v16
                                                        break
                                                    end

                                                    v15 = find(k2)
                                                    v16 = find(n)

                                                    if v15 == v16 then
                                                        break
                                                    else
                                                        dispatch5 = 48
                                                    end
                                                end
                                            end

                                            if dispatchExit4 then
                                                break
                                            end
                                        end

                                        if not dispatchExit4 then end

                                        break
                                    end

                                    table.insert(v39, v8)

                                    v9 = {}
                                    local dispatchExit3 = nil

                                    for i5, k in ipairs(j:GetDescendants()) do
                                        local dispatch4 = 31

                                        while true do
                                            if dispatch4 < 35 then
                                                if dispatch4 < 33 then
                                                    if dispatch4 < 32 then
                                                        if not k:IsA("BasePart") then
                                                            break
                                                        else
                                                            dispatch4 = 32
                                                        end
                                                    elseif k == v8 then
                                                        break
                                                    else
                                                        dispatch4 = 33
                                                    end
                                                elseif dispatch4 < 34 then
                                                    dispatch4 = if qpwSkips(k, j) then 35 else 34
                                                else
                                                    v9[k] = v8
                                                    dispatch4 = 35
                                                end
                                            elseif dispatch4 < 37 then
                                                if dispatch4 < 36 then
                                                    v15 = k.Parent

                                                    if k.Name ~= "GunBrick" then
                                                        break
                                                    else
                                                        dispatch4 = 36
                                                    end
                                                elseif not v15 then
                                                    break
                                                else
                                                    dispatch4 = 37
                                                end
                                            elseif not (dispatch4 < 38) then
                                                if not (dispatch4 < 39) then
                                                    v9[v15] = k
                                                    break
                                                end

                                                if not v15:GetAttribute("Health") then
                                                    break
                                                else
                                                    dispatch4 = 39
                                                end
                                            elseif not v15:IsA("BasePart") then
                                                break
                                            else
                                                dispatch4 = 38
                                            end
                                        end

                                        if dispatchExit3 then
                                            break
                                        end
                                    end

                                    dispatch3 = 41
                                elseif not v8 then
                                    break
                                else
                                    dispatch3 = 30
                                end
                            end

                            if dispatchExit2 then
                                break
                            end
                        end

                        dispatch = 51
                    else
                        dispatch = if not v1.PrimaryPart then 53 else 52
                    end
                elseif dispatch < 58 then
                    if dispatch < 53 then
                        table.insert(v39, v1.PrimaryPart)

                        dispatch = 53
                    else
                        local dispatchExit5 = nil

                        for i6, m in ipairs(v1:GetChildren()) do
                            local dispatch6 = 54

                            while true do
                                if not (dispatch6 < 55) then
                                    if not (dispatch6 < 56) then
                                        table.insert(v39, m.PrimaryPart)
                                        break
                                    end

                                    if not m.PrimaryPart then
                                        break
                                    else
                                        dispatch6 = 56
                                    end
                                elseif not m:IsA("Model") then
                                    break
                                else
                                    dispatch6 = 55
                                end
                            end

                            if dispatchExit5 then
                                break
                            end
                        end

                        dispatch = 58
                    end
                elseif dispatch < 62 then
                    u62 = {}
                    local dispatchExit6 = nil

                    for i7, i52 in ipairs(Descendants) do
                        local dispatch7 = 59

                        while true do
                            if not (dispatch7 < 60) then
                                v29 = find(i52)
                                u62[v29] = (u62[v29] or 0) + 1
                                break
                            end

                            if not i52:IsA("BasePart") then
                                break
                            else
                                dispatch7 = 60
                            end
                        end

                        if dispatchExit6 then
                            break
                        end
                    end

                    dispatch = 62
                elseif dispatch < 66 then
                    v3 = {}
                    v4 = {}
                    local dispatchExit7 = nil

                    for i8, i62 in ipairs(v39) do
                        local dispatch8 = 63

                        while true do
                            if not (dispatch8 < 64) then
                                v4[v10] = true
                                table.insert(v3, v10)
                                break
                            end

                            v10 = find(i62)

                            if v4[v10] then
                                break
                            else
                                dispatch8 = 64
                            end
                        end

                        if dispatchExit7 then
                            break
                        end
                    end

                    dispatch = 66
                else
                    table.sort(
                        v3,
                        function(a1, a2) -- Line: 305; upvalues: u62 (val)
                            local v1 = u62[a1] or 0
                            return (u62[a2] or 0) < v1
                        end
                    )

                    dispatch = if #v3 ~= 0 then 68 else 67
                end
            elseif dispatch < 95 then
                if dispatch < 90 then
                    if dispatch < 68 then
                        return 0
                    else
                        v39 = {}
                        local dispatchExit8 = nil

                        for i9, i72 in ipairs(v37) do
                            local dispatch9 = 69

                            while true do
                                if dispatch9 < 79 then
                                    if dispatch9 < 74 then
                                        if dispatch9 < 71 then
                                            if dispatch9 < 70 then
                                                v10 = i72.Attachment0
                                                v11 = i72.Attachment1
                                                v12 = v10
                                                dispatch9 = if not v12 then 71 else 70
                                            else
                                                v12 = v10.Parent
                                                dispatch9 = 71
                                            end
                                        elseif dispatch9 < 72 then
                                            v13 = v11
                                            dispatch9 = if not v13 then 73 else 72
                                        elseif dispatch9 < 73 then
                                            v13 = v11.Parent
                                            dispatch9 = 73
                                        elseif not i72.Enabled then
                                            break
                                        else
                                            dispatch9 = 74
                                        end
                                    elseif dispatch9 < 76 then
                                        if dispatch9 < 75 then
                                            if i72.ActuatorType ~= Enum.ActuatorType.None then
                                                break
                                            else
                                                dispatch9 = 75
                                            end
                                        elseif i72.Name == "HzSight" then
                                            break
                                        else
                                            dispatch9 = 76
                                        end
                                    elseif dispatch9 < 77 then
                                        if i72.Name == "VtSight" then
                                            break
                                        else
                                            dispatch9 = 77
                                        end
                                    elseif dispatch9 < 78 then
                                        if not v12 then
                                            break
                                        else
                                            dispatch9 = 78
                                        end
                                    elseif not v13 then
                                        break
                                    else
                                        dispatch9 = 79
                                    end
                                elseif dispatch9 < 84 then
                                    if dispatch9 < 81 then
                                        if dispatch9 < 80 then
                                            if not v12:IsA("BasePart") then
                                                break
                                            else
                                                dispatch9 = 80
                                            end
                                        elseif not v13:IsA("BasePart") then
                                            break
                                        else
                                            dispatch9 = 81
                                        end
                                    elseif dispatch9 < 82 then
                                        if not v12:IsDescendantOf(v1) then
                                            break
                                        else
                                            dispatch9 = 82
                                        end
                                    elseif not (dispatch9 < 83) then
                                        v14 = find(v12)
                                        v15 = find(v13)

                                        if v14 == v15 then
                                            break
                                        else
                                            dispatch9 = 84
                                        end
                                    elseif not v13:IsDescendantOf(v1) then
                                        break
                                    else
                                        dispatch9 = 83
                                    end
                                elseif dispatch9 < 86 then
                                    if dispatch9 < 85 then
                                        v16 = v39[v14]
                                        dispatch9 = if v16 then 86 else 85
                                    else
                                        v16 = {}
                                        dispatch9 = 86
                                    end
                                elseif dispatch9 < 87 then
                                    v39[v14] = v16
                                    v16 = v39[v15]
                                    dispatch9 = if v16 then 88 else 87
                                else
                                    if not (dispatch9 < 88) then
                                        v39[v15] = v16
                                        table.insert(
                                            v39[v14],
                                            {hinge = i72, other = v15}
                                        )

                                        table.insert(
                                            v39[v15],
                                            {hinge = i72, other = v14}
                                        )
                                        break
                                    end

                                    v16 = {}
                                    dispatch9 = 88
                                end
                            end

                            if dispatchExit8 then
                                break
                            end
                        end

                        dispatch = 90
                    end
                elseif dispatch < 93 then
                    v5 = {}
                    v6 = {}
                    v7 = {}
                    v8 = {}
                    local dispatchExit9 = nil

                    for i10, i82 in ipairs(v3) do
                        local dispatch10 = 91

                        while true do
                            v7[i82] = true
                            table.insert(v8, i82)
                            break
                        end

                        if dispatchExit9 then
                            break
                        end
                    end

                    dispatch = 93
                elseif dispatch < 94 then
                    v3 = 1
                    dispatch = 94
                else
                    dispatch = if not (v3 <= #v8) then 102 else 95
                end
            elseif dispatch < 97 then
                if dispatch < 96 then
                    v9 = v8[v3]
                    v3 = v3 + 1
                    _ipairs = ipairs
                    v11 = v39[v9]
                    dispatch = if v11 then 97 else 96
                else
                    v11 = {}
                    dispatch = 97
                end
            elseif dispatch < 101 then
                local dispatchExit10 = nil

                for i11, i92 in _ipairs(v11) do
                    local dispatch11 = 98

                    while true do
                        if not (dispatch11 < 99) then
                            v7[i92.other] = true
                            v5[i92.other] = {hinge = i92.hinge, base = v9, child = i92.other, kids = {}}

                            table.insert(v6, i92.other)
                            table.insert(v8, i92.other)
                            break
                        end

                        if v7[i92.other] then
                            break
                        else
                            dispatch11 = 99
                        end
                    end

                    if dispatchExit10 then
                        break
                    end
                end

                dispatch = 101
            else
                dispatch = if dispatch < 102 then 94 else if #v6 ~= 0 then 104 else 103
            end
        elseif dispatch < 159 then
            if dispatch < 122 then
                if dispatch < 108 then
                    if dispatch < 104 then
                        return 0
                    else
                        local dispatchExit11 = nil

                        for i12, i102 in ipairs(v6) do
                            local dispatch12 = 105

                            while true do
                                if not (dispatch12 < 106) then
                                    table.insert(v8.kids, v5[i102])
                                    break
                                end

                                v8 = v5[v5[i102].base]

                                if not v8 then
                                    break
                                else
                                    dispatch12 = 106
                                end
                            end

                            if dispatchExit11 then
                                break
                            end
                        end

                        dispatch = 108
                    end
                elseif dispatch < 113 then
                    v9 = {}
                    u1908 = {}
                    local dispatchExit12 = nil

                    for i13, i112 in ipairs(v36) do
                        local dispatch13 = 109

                        while true do
                            if dispatch13 < 110 then
                                v7 = find(i112.Parent)
                                v16 = v9[v7]
                                dispatch13 = if v16 then 111 else 110
                            else
                                if not (dispatch13 < 111) then
                                    v9[v7] = v16
                                    table.insert(v9[v7], i112)
                                    break
                                end

                                v16 = {}
                                dispatch13 = 111
                            end
                        end

                        if dispatchExit12 then
                            break
                        end
                    end

                    dispatch = 113
                elseif dispatch < 121 then
                    local dispatchExit13 = nil

                    for i14, i122 in ipairs(Descendants) do
                        local dispatch14 = 114

                        while true do
                            if dispatch14 < 117 then
                                if dispatch14 < 115 then
                                    if not i122:IsA("BasePart") then
                                        break
                                    else
                                        dispatch14 = 115
                                    end
                                elseif dispatch14 < 116 then
                                    dispatch14 = if i122.Name == "Secondary" then 117 else 116
                                elseif i122.Name ~= "Missile" then
                                    break
                                else
                                    dispatch14 = 117
                                end
                            elseif dispatch14 < 118 then
                                v3 = find(i122)
                                v16 = u1908[v3]
                                dispatch14 = if v16 then 119 else 118
                            else
                                if not (dispatch14 < 119) then
                                    u1908[v3] = v16
                                    table.insert(u1908[v3], i122)
                                    break
                                end

                                v16 = {}
                                dispatch14 = 119
                            end
                        end

                        if dispatchExit13 then
                            break
                        end
                    end

                    dispatch = 121
                else
                    dispatch = if not v1.PrimaryPart then 123 else 122
                end
            elseif dispatch < 124 then
                if dispatch < 123 then
                    CFrame_2 = v1.PrimaryPart.CFrame
                    dispatch = if CFrame_2 then 124 else 123
                else
                    CFrame_2 = v1:GetPivot()
                    dispatch = 124
                end
            elseif dispatch < 130 then
                UpVector = CFrame_2.UpVector
                local dispatchExit14 = nil

                for i15, i132 in ipairs(v1:GetChildren()) do
                    local dispatch15 = 125

                    while true do
                        if not (dispatch15 < 127) then
                            if not (dispatch15 < 128) then
                                UpVector = i132.PrimaryPart.CFrame.UpVector
                                break
                            end

                            if i132.Name ~= "Turret" then
                                break
                            else
                                dispatch15 = 128
                            end
                        elseif dispatch15 < 126 then
                            if not i132:IsA("Model") then
                                break
                            else
                                dispatch15 = 126
                            end
                        elseif not i132.PrimaryPart then
                            break
                        else
                            dispatch15 = 127
                        end
                    end

                    if dispatchExit14 then
                        break
                    end
                end

                dispatch = 130
            elseif dispatch < 152 then
                function drivable(a1, a2) -- Line: 381
                    local MaxTorque = a1.MaxTorque
                    local Magnitude = MaxTorque.Magnitude

                    if Magnitude <= 0 then
                        return false
                    end

                    local v1 = (math.abs(MaxTorque.X * a2.X))
                        + math.abs(MaxTorque.Y * a2.Y)
                        + math.abs(MaxTorque.Z * a2.Z)

                    return 0.001 * Magnitude < v1
                end

                v12 = {}
                local dispatchExit15 = nil

                for i142 = #v6, 1, -1 do
                    local dispatch16 = 131

                    while true do
                        if dispatch16 < 133 then
                            if dispatch16 < 132 then
                                v16 = v5[v6[i142]]
                                WorldAxis = v16.hinge.Attachment0.WorldAxis
                                v16.axis = WorldAxis
                                v17 = {}
                                _ipairs_2 = ipairs
                                v18 = v9[v16.child]
                                dispatch16 = if v18 then 133 else 132
                            else
                                v18 = {}
                                dispatch16 = 133
                            end
                        elseif dispatch16 < 136 then
                            local dispatchExit16 = nil

                            for i16, i152 in _ipairs_2(v18) do
                                local dispatch17 = 134

                                while true do
                                    table.insert(
                                        v17,
                                        {gyro = i152, edge = v16}
                                    )
                                    break
                                end

                                if dispatchExit16 then
                                    break
                                end
                            end

                            dispatch16 = 136
                        else
                            if not (dispatch16 < 142) then
                                v12[v16.child] = v17
                                local dispatchExit19 = nil

                                for i19, i182 in ipairs(v17) do
                                    local dispatch20 = 143

                                    while true do
                                        if dispatch20 < 146 then
                                            if dispatch20 < 144 then
                                                MaxTorque = i182.gyro.MaxTorque
                                                Magnitude = MaxTorque.Magnitude
                                                dispatch20 = if not (Magnitude <= 0) then 145 else 144
                                            elseif dispatch20 < 145 then
                                                v22 = false
                                                dispatch20 = 148
                                            else
                                                v24 = (math.abs(MaxTorque.X * WorldAxis.X))
                                                    + math.abs(MaxTorque.Y * WorldAxis.Y)
                                                    + math.abs(MaxTorque.Z * WorldAxis.Z)
                                                dispatch20 = if 0.001 * Magnitude < v24 then 147 else 146
                                            end
                                        elseif not (dispatch20 < 148) then
                                            if not (dispatch20 < 149) then
                                                v16.driver = i182
                                                v16.convertible = true
                                                dispatchExit19 = 151
                                                break
                                            end

                                            if not v22 then
                                                break
                                            else
                                                dispatch20 = 149
                                            end
                                        else
                                            v22 = not (dispatch20 < 147)
                                            dispatch20 = 148
                                        end
                                    end

                                    if dispatchExit19 then
                                        break
                                    end
                                end

                                if not dispatchExit19 then end

                                break
                            end

                            local dispatchExit17 = nil

                            for i17, i162 in ipairs(v16.kids) do
                                local dispatch18 = 137

                                while true do
                                    if not (dispatch18 < 138) then
                                        local dispatchExit18 = nil

                                        for i18, i172 in ipairs(v12[i162.child]) do
                                            local dispatch19 = 139

                                            while true do
                                                table.insert(v17, i172)
                                                break
                                            end

                                            if dispatchExit18 then
                                                break
                                            end
                                        end

                                        if not dispatchExit18 then end

                                        break
                                    end

                                    if not i162.convertible then
                                        break
                                    else
                                        dispatch18 = 138
                                    end
                                end

                                if dispatchExit17 then
                                    break
                                end
                            end

                            dispatch16 = 142
                        end
                    end

                    if dispatchExit15 then
                        break
                    end
                end

                if not dispatchExit15 then end

                dispatch = 152
            else
                v12 = {}
                local dispatchExit20 = nil

                for i20, i192 in ipairs(v6) do
                    local dispatch21 = 153

                    while true do
                        if dispatch21 < 155 then
                            if dispatch21 < 154 then
                                v11 = v5[i192]
                                v9 = v5[v11.base]

                                if not v11.convertible then
                                    break
                                else
                                    dispatch21 = 154
                                end
                            else
                                dispatch21 = if v4[v11.base] then 157 else 155
                            end
                        elseif not (dispatch21 < 156) then
                            if not (dispatch21 < 157) then
                                v11.motorPending = true
                                table.insert(v12, v11)
                                break
                            end

                            if not v9.motorPending then
                                break
                            else
                                dispatch21 = 157
                            end
                        elseif not v9 then
                            break
                        else
                            dispatch21 = 156
                        end
                    end

                    if dispatchExit20 then
                        break
                    end
                end

                dispatch = 159
            end
        elseif dispatch < 233 then
            if dispatch < 161 then
                if not (dispatch < 160) then
                    return 0
                end

                dispatch = if #v12 ~= 0 then 161 else 160
            elseif dispatch < 224 then
                function subtreeGuns(a1, a2) -- Line: 431; upvalues: u1908 (val), subtreeGuns (val)
                    local _ipairs = ipairs
                    local v1 = u1908[a1.child] or {}

                    for i, v in _ipairs(v1) do
                        table.insert(a2, v)
                    end

                    for i2, i3 in ipairs(a1.kids) do
                        subtreeGuns(i3, a2)
                    end

                    return a2
                end

                v14 = u15.PROFILES[v1.Name]
                local dispatchExit21 = nil

                for i21, i202 in ipairs(v12) do
                    local dispatch22 = 162

                    while true do
                        if dispatch22 < 200 then
                            if dispatch22 < 173 then
                                if dispatch22 < 167 then
                                    if dispatch22 < 164 then
                                        if dispatch22 < 163 then
                                            hinge = i202.hinge
                                            Attachment0_2 = hinge.Attachment0
                                            Attachment1_2 = hinge.Attachment1
                                            dispatch22 = if (find(Attachment0_2.Parent))
                                                ~= i202.base then
                                                164
                                            else
                                                163
                                        else
                                            v20 = Attachment0_2
                                            dispatch22 = if v20 then 165 else 164
                                        end
                                    elseif dispatch22 < 165 then
                                        v20 = Attachment1_2
                                        dispatch22 = 165
                                    elseif dispatch22 < 166 then
                                        dispatch22 = if v20 ~= Attachment0_2 then 167 else 166
                                    else
                                        v21 = Attachment1_2
                                        dispatch22 = if v21 then 168 else 167
                                    end
                                elseif dispatch22 < 170 then
                                    if dispatch22 < 168 then
                                        v21 = Attachment0_2
                                        dispatch22 = 168
                                    elseif dispatch22 < 169 then
                                        Parent_2 = v20.Parent
                                        Parent_3 = v21.Parent
                                        WorldCFrame = v20.WorldCFrame
                                        WorldAxis_2 = Attachment0_2.WorldAxis
                                        WorldSecondaryAxis = Attachment0_2.WorldSecondaryAxis
                                        v24 = Attachment1_2.WorldSecondaryAxis
                                        v18 = math.atan2((WorldSecondaryAxis:Cross(v24)):Dot(WorldAxis_2), (WorldSecondaryAxis:Dot(v24)))
                                        dispatch22 = if v21 ~= Attachment1_2 then 170 else 169
                                    else
                                        v25 = 1
                                        dispatch22 = 171
                                    end
                                elseif dispatch22 < 171 then
                                    v25 = -1
                                    dispatch22 = 171
                                elseif dispatch22 < 172 then
                                    dispatch22 = if not (0 <= (WorldCFrame.XVector:Dot(WorldAxis_2))) then
                                        173
                                    else
                                        172
                                else
                                    v26 = 1
                                    dispatch22 = 174
                                end
                            elseif dispatch22 < 189 then
                                if dispatch22 < 186 then
                                    if dispatch22 < 174 then
                                        v26 = -1
                                        dispatch22 = 174
                                    else
                                        v24 = v25 * v26
                                        v23 = subtreeGuns(
                                            i202,
                                            {}
                                        )
                                        v25 = 0
                                        v26 = false
                                        local dispatchExit22 = nil

                                        for i22, i212 in ipairs(v23) do
                                            local dispatch23 = 175

                                            while true do
                                                if dispatch23 < 180 then
                                                    if dispatch23 < 177 then
                                                        if dispatch23 < 176 then
                                                            v20 = i212:FindFirstChild("Config")
                                                            v19 = v20
                                                            dispatch23 = if not v19 then 177 else 176
                                                        else
                                                            v19 = v20:FindFirstChild("GunCaliber")
                                                            dispatch23 = 177
                                                        end
                                                    elseif dispatch23 < 178 then
                                                        dispatch23 = if not v19 then 179 else 178
                                                    elseif dispatch23 < 179 then
                                                        v21 = tonumber(v19.Value)
                                                        dispatch23 = if v21 then 180 else 179
                                                    else
                                                        v21 = nil
                                                        dispatch23 = 180
                                                    end
                                                elseif dispatch23 < 182 then
                                                    dispatch23 = if dispatch23 < 181 then
                                                        if not v21 then 183 else 181
                                                    else
                                                        if i212.Name ~= "Secondary" then 183 else 182
                                                elseif dispatch23 < 183 then
                                                    v25 = math.max(v25, v21)
                                                    break
                                                else
                                                    if not (dispatch23 < 184) then
                                                        v26 = true
                                                        break
                                                    end

                                                    if i212.Name ~= "Missile" then
                                                        break
                                                    else
                                                        dispatch23 = 184
                                                    end
                                                end
                                            end

                                            if dispatchExit22 then
                                                break
                                            end
                                        end

                                        dispatch22 = 186
                                    end
                                elseif dispatch22 < 187 then
                                    v27 = i202.driver.gyro.Parent
                                    v28 = v27.Parent
                                    v30 = {hinge, i202.driver.gyro, v27}
                                    dispatch22 = if not v28 then 189 else 187
                                elseif dispatch22 < 188 then
                                    dispatch22 = if not v28:IsA("Model") then 189 else 188
                                else
                                    table.insert(v30, v28)

                                    dispatch22 = 189
                                end
                            elseif dispatch22 < 194 then
                                if dispatch22 < 192 then
                                    local dispatchExit23 = nil

                                    for i23, i222 in ipairs(v23) do
                                        local dispatch24 = 190

                                        while true do
                                            table.insert(v30, i222)
                                            break
                                        end

                                        if dispatchExit23 then
                                            break
                                        end
                                    end

                                    dispatch22 = 192
                                elseif dispatch22 < 193 then
                                    v33 = nil
                                    dispatch22 = if not (v25 > 0) then 200 else 193
                                else
                                    v34, v35 = caliberRates(v25)
                                    v31 = v34
                                    v32 = v35
                                    v34 = ipairs
                                    v35 = v14
                                    dispatch22 = if v35 then 195 else 194
                                end
                            elseif dispatch22 < 195 then
                                v35 = {}
                                dispatch22 = 195
                            elseif dispatch22 < 199 then
                                local dispatchExit24 = nil

                                for i24, i232 in v34(v35) do
                                    local dispatch25 = 196

                                    while true do
                                        if not (dispatch25 < 197) then
                                            v31 = i232.hz or v31
                                            v32 = i232.vt or v32
                                            v33 = i232.stab
                                            dispatchExit24 = 203
                                            break
                                        end

                                        if not ((math.abs(i232.cal - v25)) < 0.6) then
                                            break
                                        else
                                            dispatch25 = 197
                                        end
                                    end

                                    if dispatchExit24 then
                                        break
                                    end
                                end

                                dispatch22 = if dispatchExit24 == 203 then 203 else 199
                            else
                                dispatch22 = 203
                            end
                        elseif dispatch22 < 211 then
                            if dispatch22 < 205 then
                                if dispatch22 < 202 then
                                    if dispatch22 < 201 then
                                        dispatch22 = if not v26 then 202 else 201
                                    else
                                        v31 = u15.RATE_HMG.hz
                                        v32 = u15.RATE_HMG.vt
                                        dispatch22 = 203
                                    end
                                elseif dispatch22 < 203 then
                                    v31 = u15.RATE_SIGHT.hz
                                    v32 = u15.RATE_SIGHT.vt
                                    dispatch22 = 203
                                elseif dispatch22 < 204 then
                                    v31 = tonumber((attrFrom(v30, "MiscHzSpeed"))) or v31
                                    v32 = tonumber((attrFrom(v30, "MiscVtSpeed"))) or v32
                                    dispatch22 = if 0.7 <= (math.abs((i202.axis:Dot(UpVector)))) then
                                        205
                                    else
                                        204
                                else
                                    v28 = false
                                    dispatch22 = 206
                                end
                            elseif dispatch22 < 208 then
                                if dispatch22 < 206 then
                                    v28 = true
                                    dispatch22 = 206
                                elseif dispatch22 < 207 then
                                    dispatch22 = if not v28 then 208 else 207
                                else
                                    v27 = v31
                                    dispatch22 = if v27 then 209 else 208
                                end
                            elseif dispatch22 < 209 then
                                v27 = v32
                                dispatch22 = 209
                            elseif dispatch22 < 210 then
                                v32 = tonumber((attrFrom(v30, "MiscAccel")))
                                dispatch22 = if v32 then 211 else 210
                            else
                                v32 = v27 / u15.ACCEL_TIME
                                dispatch22 = 211
                            end
                        elseif dispatch22 < 217 then
                            if dispatch22 < 214 then
                                if dispatch22 < 212 then
                                    v31 = attrFrom(v30, "MiscStabilised")
                                    dispatch22 = if type(v31) == "boolean" then 213 else 212
                                elseif dispatch22 < 213 then
                                    v31 = v33
                                    dispatch22 = 213
                                else
                                    dispatch22 = if type(v31) == "boolean" then 217 else 214
                                end
                            elseif dispatch22 < 215 then
                                dispatch22 = if v2 == true then 216 else 215
                            else
                                v31 = not (dispatch22 < 216)
                                dispatch22 = 217
                            end
                        elseif dispatch22 < 220 then
                            if dispatch22 < 218 then
                                v33 = Instance.new("Motor6D")
                                v33.Name = "MiscMount"
                                v33.Part0 = Parent_2
                                v33.Part1 = Parent_3
                                v33.C0 = Parent_2.CFrame:ToObjectSpace(WorldCFrame)
                                v33.C1 = Parent_3.CFrame:ToObjectSpace(WorldCFrame)

                                v33:SetAttribute("Order", i21)
                                v33:SetAttribute("Speed", v27)
                                v33:SetAttribute("Accel", v32)
                                v33:SetAttribute("Yaw", v28)
                                v33:SetAttribute("Stab", v31)
                                v33:SetAttribute("Cal", v25)

                                dispatch22 = if not hinge.LimitsEnabled then 222 else 218
                            elseif dispatch22 < 219 then
                                v32 = math.rad((math.min(hinge.LowerAngle, hinge.UpperAngle)))
                                v31 = math.rad((math.max(hinge.LowerAngle, hinge.UpperAngle)))
                                dispatch22 = if v24 ~= 1 then 220 else 219
                            else
                                v32 = v32 - v18
                                v31 = v31 - v18
                                dispatch22 = 221
                            end
                        elseif dispatch22 < 221 then
                            v34 = v18 - v31
                            v31 = v18 - v32
                            v32 = v34
                            dispatch22 = 221
                        else
                            if not (dispatch22 < 222) then
                                i202.motor = v33
                                i202.part1 = Parent_3
                                break
                            end

                            v33:SetAttribute("Lo", v32)
                            v33:SetAttribute("Hi", v31)

                            dispatch22 = 222
                        end
                    end

                    if dispatchExit21 then
                        break
                    end
                end

                dispatch = 224
            elseif dispatch < 230 then
                local dispatchExit25 = nil

                for i25, i242 in ipairs(v12) do
                    local dispatch26 = 225

                    while true do
                        if not (dispatch26 < 227) then
                            if not (dispatch26 < 228) then
                                edge = i242.driver.edge
                                Parent = i242.driver.gyro.Parent
                                ObjectValue_2 = Instance.new("ObjectValue")
                                ObjectValue_2.Name = "MiscLinkJoint"
                                ObjectValue_2.Value = edge.motor
                                ObjectValue_2.Parent = motor
                                ObjectValue_3 = Instance.new("ObjectValue")
                                ObjectValue_3.Name = "MiscLinkPart"
                                ObjectValue_3.Value = Parent
                                ObjectValue_3.Parent = motor

                                motor:SetAttribute("DriverRel", (edge.part1.CFrame:ToObjectSpace(Parent.CFrame)))
                                break
                            end

                            ObjectValue = Instance.new("ObjectValue")
                            ObjectValue.Name = "MiscLinkParent"
                            ObjectValue.Value = v39.motor
                            ObjectValue.Parent = motor

                            motor:SetAttribute("PartRel", (v39.part1.CFrame:ToObjectSpace(motor.Part0.CFrame)))

                            dispatch26 = 228
                        elseif dispatch26 < 226 then
                            motor = i242.motor
                            v39 = v5[i242.base]
                            dispatch26 = if not v39 then 228 else 226
                        else
                            dispatch26 = if not v39.motor then 228 else 227
                        end
                    end

                    if dispatchExit25 then
                        break
                    end
                end

                dispatch = 230
            else
                v5 = {}
                local dispatchExit26 = nil

                for i26, i252 in ipairs(v12) do
                    local dispatch27 = 231

                    while true do
                        v5[i252.child] = true
                        break
                    end

                    if dispatchExit26 then
                        break
                    end
                end

                dispatch = 233
            end
        elseif dispatch < 241 then
            if dispatch < 236 then
                local dispatchExit27 = nil

                for i27, i262 in ipairs(v12) do
                    local dispatch28 = 234

                    while true do
                        i262.motor.Parent = i262.part1
                        i262.hinge:Destroy()
                        break
                    end

                    if dispatchExit27 then
                        break
                    end
                end

                dispatch = 236
            else
                local dispatchExit28 = nil

                for i28, i272 in ipairs(Descendants) do
                    local dispatch29 = 237

                    while true do
                        if not (dispatch29 < 238) then
                            if not (dispatch29 < 239) then
                                i272.Massless = true
                                break
                            end

                            if not v5[find(i272)] then
                                break
                            else
                                dispatch29 = 239
                            end
                        elseif not i272:IsA("BasePart") then
                            break
                        else
                            dispatch29 = 238
                        end
                    end

                    if dispatchExit28 then
                        break
                    end
                end

                dispatch = 241
            end
        elseif dispatch < 245 then
            local dispatchExit29 = nil

            for i29, i282 in ipairs(v36) do
                local dispatch30 = 242

                while true do
                    if not (dispatch30 < 243) then
                        i282:Destroy()
                        break
                    end

                    if not v5[find(i282.Parent)] then
                        break
                    else
                        dispatch30 = 243
                    end
                end

                if dispatchExit29 then
                    break
                end
            end

            dispatch = 245
        else
            if not (dispatch < 265) then
                return #v12
            end

            local dispatchExit30 = nil

            for i30, i292 in ipairs(v37) do
                local dispatch31 = 246

                while true do
                    if dispatch31 < 255 then
                        if dispatch31 < 250 then
                            if dispatch31 < 248 then
                                if dispatch31 < 247 then
                                    if not i292.Parent then
                                        break
                                    else
                                        dispatch31 = 247
                                    end
                                elseif not i292.Enabled then
                                    break
                                else
                                    dispatch31 = 248
                                end
                            elseif not (dispatch31 < 249) then
                                Attachment0 = i292.Attachment0
                                dispatch31 = if not Attachment0 then 251 else 250
                            elseif i292.ActuatorType ~= Enum.ActuatorType.None then
                                break
                            else
                                dispatch31 = 249
                            end
                        elseif dispatch31 < 252 then
                            if dispatch31 < 251 then
                                Attachment0 = i292.Attachment0.Parent
                                dispatch31 = 251
                            else
                                Attachment1 = i292.Attachment1
                                dispatch31 = if not Attachment1 then 253 else 252
                            end
                        elseif dispatch31 < 253 then
                            Attachment1 = i292.Attachment1.Parent
                            dispatch31 = 253
                        elseif dispatch31 < 254 then
                            if not Attachment0 then
                                break
                            else
                                dispatch31 = 254
                            end
                        elseif not Attachment1 then
                            break
                        else
                            dispatch31 = 255
                        end
                    elseif dispatch31 < 259 then
                        if dispatch31 < 257 then
                            if dispatch31 < 256 then
                                if not Attachment0:IsA("BasePart") then
                                    break
                                else
                                    dispatch31 = 256
                                end
                            elseif not Attachment1:IsA("BasePart") then
                                break
                            else
                                dispatch31 = 257
                            end
                        elseif dispatch31 < 258 then
                            v18 = find(Attachment0)
                            v19 = find(Attachment1)
                            dispatch31 = if v5[v18] then 259 else 258
                        elseif not v4[v18] then
                            break
                        else
                            dispatch31 = 259
                        end
                    elseif dispatch31 < 261 then
                        if dispatch31 < 260 then
                            dispatch31 = if v5[v19] then 261 else 260
                        elseif not v4[v19] then
                            break
                        else
                            dispatch31 = 261
                        end
                    elseif dispatch31 < 262 then
                        dispatch31 = if v5[v18] then 263 else 262
                    else
                        if not (dispatch31 < 263) then
                            i292.Enabled = false
                            break
                        end

                        if not v5[v19] then
                            break
                        else
                            dispatch31 = 263
                        end
                    end
                end

                if dispatchExit30 then
                    break
                end
            end

            dispatch = 265
        end
    end
end

local u81 = setmetatable(
    {},
    {__mode = "k"}
)
local u82 = {}
local u83 = {}
local u87 = setmetatable(
    {},
    {__mode = "k"}
)
local u91 = setmetatable(
    {},
    {__mode = "k"}
)
local u92 = nil

local function buildRig(a1) -- Line: 600; upvalues: u81 (val), u15 (val)
    local Attribute_2, MiscLinkJoint, MiscLinkPart, Value, Value_2, v1, v2, v3
    local v4 = {}
    local v5 = false

    for i, v in ipairs(a1:GetDescendants()) do
        if v:IsA("Motor6D") and v.Name == "MiscMount" then
            if not v.Part0 or not v.Part1 then
                v5 = true
            else
                table.insert(v4, v)
            end
        end
    end

    if #v4 == 0 then
        return nil, v5
    end

    table.sort(
        v4,
        function(a1, a2) -- Line: 615
            return (a1:GetAttribute("Order") or 0) < (a2:GetAttribute("Order") or 0)
        end
    )

    local v6 = {}
    local v7 = {}

    for i2, i3 in ipairs(v4) do
        v1 = u81[i3]

        if not v1 then
            u81[i3] = {theta = 0, omega = 0}
        end

        v2 = {
            motor = i3,
            st = v1,
            c0 = i3.C0,
            c1inv = i3.C1:Inverse(),
            speed = math.rad(i3:GetAttribute("Speed") or u15.RATE_HMG.hz),
            lo = i3:GetAttribute("Lo"),
            hi = i3:GetAttribute("Hi"),
            stab = i3:GetAttribute("Stab") == true,
            partRel = i3:GetAttribute("PartRel"),
        }
        Attribute_2 = i3:GetAttribute("DriverRel") or CFrame.identity
        v2.driverRel = Attribute_2
        v2.accel = math.rad(i3:GetAttribute("Accel") or (math.deg(v2.speed)) / u15.ACCEL_TIME)
        v6[i3] = v2

        table.insert(v7, v2)
    end

    for i4, j in ipairs(v7) do
        v4 = j.motor:FindFirstChild("MiscLinkParent")
        v1 = v4 and v4.Value and v6[v4.Value] or nil
        j.parent = v1
    end

    local v8 = {}

    for i5, k in ipairs(v7) do
        MiscLinkJoint = k.motor:FindFirstChild("MiscLinkJoint")
        MiscLinkPart = k.motor:FindFirstChild("MiscLinkPart")
        Value = MiscLinkPart and MiscLinkPart.Value
        v3 = {}
        Value_2 = MiscLinkJoint and MiscLinkJoint.Value and v6[MiscLinkJoint.Value]

        while Value_2 do
            if Value_2 == k then
                break
            end

            table.insert(v3, 1, Value_2)

            Value_2 = Value_2.parent
        end

        if Value_2 ~= k or not Value or k.parent ~= nil ~= (k.partRel ~= nil) then
            v5 = true
        else
            k.path = v3
            k.crew = Value:FindFirstChild("AssignedTo")

            table.insert(v8, k)
        end
    end

    return {
        acc = 0,
        chassis = a1,
        joints = v8,
        p1w = {},
        based = {},
        restBases = {},
    }, v5
end

local function driverPose(a1, a2) -- Line: 667
    local v1 = a2 * CFrame.Angles(a1.st.theta, 0, 0) * a1.c1inv

    for i, v in ipairs(a1.path) do
        v1 = v1 * v.partRel * v.c0 * CFrame.Angles(v.st.theta, 0, 0)
            * v.c1inv
    end

    return v1 * a1.driverRel
end

local function crewAlive(a1) -- Line: 675
    local crew = a1.crew and a1.crew.Value
    local Attribute = crew and crew:GetAttribute("Health")

    return not (Attribute and Attribute <= 0)
end

local function predictedPose(a1, a2) -- Line: 683
    local CFrame_2 = a1.CFrame

    if not (a2 <= 0) and not a1.Anchored then
        local AssemblyAngularVelocity = a1.AssemblyAngularVelocity
        local Magnitude = AssemblyAngularVelocity.Magnitude
        local Rotation = CFrame_2.Rotation

        if Magnitude > 1e-05 then
            Rotation = CFrame.fromAxisAngle(AssemblyAngularVelocity / Magnitude, Magnitude * a2)
                * Rotation
        end

        return CFrame.new(CFrame_2.Position + a1:GetVelocityAtPosition(CFrame_2.Position) * a2)
            * Rotation
    end

    return CFrame_2
end

local function stepRig(a1, a2, a3, a4, a5)
    -- Line: 697
    -- upvalues: predictedPose (val), alignAbout (val), driverPose (val), aimDelta (val), follow (val)
    local Attribute_2, Part0, Position, XVector, crew_2, hi_2, lo_2, st, theta, theta_2, v1, v2, v3, v4, v5, v6, v7
    local restBases = a1.restBases

    if a1.rest then
        if a1.restTarget == a3 and a1.restHold == a4 then
            local CFrame_2
            local v8 = true

            for k, v in pairs(restBases) do
                CFrame_2 = k.CFrame

                if not (0.01 < (CFrame_2.Position - v.Position).Magnitude)
                    and not ((CFrame_2.LookVector:Dot(v.LookVector)) < 0.9999998)
                    and not ((CFrame_2.UpVector:Dot(v.UpVector)) < 0.9999998) then
                    continue
                end

                v8 = false
                break
            end

            if v8 then
                return
            end
        end

        a1.rest = false
    end

    local p1w = a1.p1w
    local based = a1.based

    table.clear(p1w)
    table.clear(based)

    local v9 = true

    for i, i2 in ipairs(a1.joints) do
        st = i2.st
        theta = st.theta
        i2.jw = nil

        if not i2.parent then
            Part0 = i2.motor.Part0

            if Part0 then
                v2 = based[Part0]

                if not v2 then
                    based[Part0] = (predictedPose(Part0, a5 or 0))
                end

                v3 = v2 * i2.c0

                if not a3 or a4 then
                    st.omega = 0
                    st.prevG = nil
                else
                    crew_2 = i2.crew and i2.crew.Value
                    Attribute_2 = crew_2 and crew_2:GetAttribute("Health")
                    v6 = Attribute_2 and Attribute_2 <= 0

                    if v6 then
                        st.omega = 0
                        st.prevG = nil
                    else
                        XVector = v3.XVector
                        Position = v3.Position

                        if i2.stab and st.prevG then
                            v7 = st.theta
                                + (alignAbout(XVector, driverPose(i2, v3), st.prevG))

                            if i2.lo then
                                v7 = math.clamp(v7, i2.lo, i2.hi)
                            end

                            st.theta = v7
                        end

                        v6 = aimDelta(XVector, Position, driverPose(i2, v3), a3)

                        if not i2.lo then
                            v7 = st.theta + v6
                        else
                            theta_2 = st.theta
                            lo_2 = i2.lo
                            hi_2 = i2.hi
                            v5 = theta_2 + v6

                            if not (lo_2 <= v5) or not (v5 <= hi_2) then
                                v4 = v5 - 6.283185307179586 * math.sign(v6)
                                v7 = if not (lo_2 <= v4) or not (v4 <= hi_2) then
                                    if not ((math.abs((v5 - lo_2 + 3.141592653589793) % 6.283185307179586 - 3.141592653589793))
                                        < math.abs((v5 - hi_2 + 3.141592653589793) % 6.283185307179586 - 3.141592653589793)) then
                                        hi_2
                                    else
                                        lo_2
                                else
                                    v4
                            else
                                v7 = v5
                            end
                        end

                        follow(st, v7, i2.speed, i2.accel, a2)

                        if not i2.lo and 3.141592653589793 < (math.abs(st.theta)) then
                            st.theta = (st.theta + 3.141592653589793) % 6.283185307179586 - 3.141592653589793
                        end
                    end
                end

                if st.omega ~= 0 or 1e-06 < (math.abs(st.theta - theta)) then
                    v9 = false
                end

                v1 = CFrame.Angles(st.theta, 0, 0)

                if not st.written or 0.0001 < (math.abs(st.written - st.theta)) then
                    st.written = st.theta
                    i2.motor.Transform = v1
                end

                p1w[i2] = v3 * v1 * i2.c1inv
                i2.jw = v3
            end
        else
            v2 = p1w[i2.parent]

            if v2 then
                v2 = v2 * i2.partRel
                v3 = v2 * i2.c0

                if not a3 or a4 then
                    st.omega = 0
                    st.prevG = nil
                else
                    crew_2 = i2.crew and i2.crew.Value
                    Attribute_2 = crew_2 and crew_2:GetAttribute("Health")
                    v6 = Attribute_2 and Attribute_2 <= 0

                    if v6 then
                        st.omega = 0
                        st.prevG = nil
                    else
                        XVector = v3.XVector
                        Position = v3.Position

                        if i2.stab and st.prevG then
                            v7 = st.theta
                                + (alignAbout(XVector, driverPose(i2, v3), st.prevG))

                            if i2.lo then
                                v7 = math.clamp(v7, i2.lo, i2.hi)
                            end

                            st.theta = v7
                        end

                        v6 = aimDelta(XVector, Position, driverPose(i2, v3), a3)

                        if not i2.lo then
                            v7 = st.theta + v6
                        else
                            theta_2 = st.theta
                            lo_2 = i2.lo
                            hi_2 = i2.hi
                            v5 = theta_2 + v6

                            if not (lo_2 <= v5) or not (v5 <= hi_2) then
                                v4 = v5 - 6.283185307179586 * math.sign(v6)
                                v7 = if not (lo_2 <= v4) or not (v4 <= hi_2) then
                                    if not ((math.abs((v5 - lo_2 + 3.141592653589793) % 6.283185307179586 - 3.141592653589793))
                                        < math.abs((v5 - hi_2 + 3.141592653589793) % 6.283185307179586 - 3.141592653589793)) then
                                        hi_2
                                    else
                                        lo_2
                                else
                                    v4
                            else
                                v7 = v5
                            end
                        end

                        follow(st, v7, i2.speed, i2.accel, a2)

                        if not i2.lo and 3.141592653589793 < (math.abs(st.theta)) then
                            st.theta = (st.theta + 3.141592653589793) % 6.283185307179586 - 3.141592653589793
                        end
                    end
                end

                if st.omega ~= 0 or 1e-06 < (math.abs(st.theta - theta)) then
                    v9 = false
                end

                v1 = CFrame.Angles(st.theta, 0, 0)

                if not st.written or 0.0001 < (math.abs(st.written - st.theta)) then
                    st.written = st.theta
                    i2.motor.Transform = v1
                end

                p1w[i2] = v3 * v1 * i2.c1inv
                i2.jw = v3
            end
        end
    end

    if a3 and not a4 then
        local Attribute, crew

        for i3, j in ipairs(a1.joints) do
            if j.stab and j.jw then
                crew = j.crew and j.crew.Value
                Attribute = crew and crew:GetAttribute("Health")

                if not Attribute or not (Attribute <= 0) then
                    j.st.prevG = driverPose(j, j.jw)
                end
            end
        end
    end

    if v9 then
        table.clear(restBases)

        for k2 in pairs(based) do
            restBases[k2] = k2.CFrame
        end

        a1.rest = true
        a1.restTarget = a3
        a1.restHold = a4
    end
end

u15.stepRig = stepRig

local function markDirty(a1) -- Line: 797; upvalues: u83 (val)
    u83[a1] = true
end

local u102 = setmetatable(
    {},
    {__mode = "k"}
)
local u106 = setmetatable(
    {},
    {__mode = "k"}
)
local u110 = setmetatable(
    {},
    {__mode = "k"}
)

local function track(a1) -- Line: 807; upvalues: u83 (val), u102 (val), u82 (val), u87 (val), u91 (val)
    u83[a1] = true

    if u102[a1] then
        return
    end

    u102[a1] = true
    a1.DescendantAdded:Connect(function(a1_2) -- Line: 813; upvalues: a1 (val), u83 (upval)
        if a1_2:IsA("Motor6D") and a1_2.Name == "MiscMount" then
            u83[a1] = true
        end
    end)

    a1.DescendantRemoving:Connect(function(a1_2) -- Line: 818; upvalues: a1 (val), u83 (upval)
        if a1_2:IsA("Motor6D") and a1_2.Name == "MiscMount" then
            u83[a1] = true
        end
    end)

    a1.Destroying:Once(function() -- Line: 823; upvalues: u82 (upval), a1 (val), u83 (upval), u87 (upval), u91 (upval)
        u82[a1] = nil
        u83[a1] = nil
        u87[a1] = nil
        u91[a1] = nil
    end)
end

local function forget(a1) -- Line: 831; upvalues: u82 (val), u83 (val), u87 (val), u91 (val)
    u82[a1] = nil
    u83[a1] = nil
    u87[a1] = nil
    u91[a1] = nil
end

local function refresh(a1, a2) -- Line: 838; upvalues: u106 (val), buildRig (val), u110 (val), u83 (val), u82 (val)
    if a2 < (u106[a1] or 0) then
        return
    end

    u106[a1] = a2 + 0.25
    local v1, v2 = buildRig(a1)
    local v3 = v2 and (u110[a1] or 0) + 1 or 0
    u110[a1] = v3

    if not v2 or v3 >= 40 then
        u83[a1] = nil
    end

    u82[a1] = v1 or false
end

local function finiteVec(a1) -- Line: 853
    local v1 = false

    if typeof(a1) == "Vector3" then
        v1 = false

        if a1.X == a1.X then
            v1 = false

            if a1.Y == a1.Y then
                v1 = false

                if a1.Z == a1.Z then
                    v1 = a1.Magnitude < 1000000
                end
            end
        end
    end

    return v1
end

local function attrAim(a1) -- Line: 857
    local Attribute = a1:GetAttribute("MiscAim")
    local v1 = false

    if typeof(Attribute) == "Vector3" then
        v1 = false

        if Attribute.X == Attribute.X then
            v1 = false

            if Attribute.Y == Attribute.Y then
                v1 = false

                if Attribute.Z == Attribute.Z then
                    v1 = Attribute.Magnitude < 1000000
                end
            end
        end
    end

    return v1 and Attribute or nil, a1:GetAttribute("MiscHold") == true
end

local function changedEnough(a1, a2, a3) -- Line: 862
    if not a3 then
        return true
    end

    local v1 = a2 - a1
    local v2 = a3 - a1
    local Magnitude = v1.Magnitude
    local Magnitude_2 = v2.Magnitude

    if not (Magnitude < 1) and not (Magnitude_2 < 1) then
        local v3 = true
        local v4 = (v1:Dot(v2)) / (Magnitude * Magnitude_2)

        if not (v4 < 0.9999965730559848) then
            v4 = math.abs(Magnitude - Magnitude_2)
            v3 = 0.02 * Magnitude < v4
        end

        return v3
    end

    return 0.2 < (a2 - a3).Magnitude
end

function u15.setLocalAim(a1, a2, a3) -- Line: 875; upvalues: u87 (val), u82 (val), u92 (ref), ReplicatedStorage (val)
    if not a1 then
        return
    end

    local v1 = u87[a1]

    if not v1 then
        u87[a1] = {}
        a1.Destroying:Once(function() -- Line: 883; upvalues: u87 (upval), a1 (val)
            u87[a1] = nil
        end)
    end

    local v2 = false

    if typeof(a2) == "Vector3" then
        v2 = false

        if a2.X == a2.X then
            v2 = false

            if a2.Y == a2.Y then
                v2 = false

                if a2.Z == a2.Z then
                    v2 = a2.Magnitude < 1000000
                end
            end
        end
    end

    if v2 then
        v1.target = a2
    end

    v1.hold = a3 == true
    v1.at = os.clock()

    if not v1.target or not u82[a1] then
        return
    end

    local at = v1.at

    if at - (v1.sentAt or 0) < 0.1 then
        return
    end

    local HullNode = a1:FindFirstChild("HullNode")
    local Position = HullNode and HullNode.Position or v1.target

    if v1.hold == v1.sentHold then
        local v3
        local target = v1.target
        local sentTarget = v1.sentTarget

        if sentTarget then
            local v4 = target - Position
            local v5 = sentTarget - Position
            local Magnitude = v4.Magnitude
            local Magnitude_2 = v5.Magnitude

            if Magnitude < 1 then
                v3 = 0.2 < (target - sentTarget).Magnitude
            elseif not (Magnitude_2 < 1) then
                v3 = true
                local v6 = (v4:Dot(v5)) / (Magnitude * Magnitude_2)

                if not (v6 < 0.9999965730559848) then
                    v6 = math.abs(Magnitude - Magnitude_2)
                    v3 = 0.02 * Magnitude < v6
                end
            else
                v3 = 0.2 < (target - sentTarget).Magnitude
            end
        else
            v3 = true
        end

        if not v3 and at - (v1.sentAt or 0) < 1 then
            return
        end
    end

    u92 = u92 or ReplicatedStorage:FindFirstChild("MiscAim")

    if u92 then
        local target_2 = v1.target
        local hold = v1.hold
        v1.sentAt = at
        v1.sentTarget = target_2
        v1.sentHold = hold

        u92:FireServer(a1, v1.target, v1.hold)
    end
end

function u15.setServerAim(a1, a2, a3) -- Line: 916; upvalues: u91 (val), u82 (val)
    if a1 then
        local v1 = false

        if typeof(a2) == "Vector3" then
            v1 = false

            if a2.X == a2.X then
                v1 = false

                if a2.Y == a2.Y then
                    v1 = false

                    if a2.Z == a2.Z then
                        v1 = a2.Magnitude < 1000000
                    end
                end
            end
        end

        if v1 then
            v1 = u91[a1]

            if not v1 then
                u91[a1] = {}
                a1.Destroying:Once(function() -- Line: 924; upvalues: u91 (upval), a1 (val)
                    u91[a1] = nil
                end)
            end

            local v2 = a3 == true
            v1.target = a2
            v1.hold = v2

            if not u82[a1] then
                return
            end

            v2 = os.clock()

            if v2 - (v1.sentAt or 0) < 0.1 then
                return
            end

            local HullNode = a1:FindFirstChild("HullNode")

            if v1.hold == v1.sentHold then
                local v3
                local Position = HullNode and HullNode.Position or a2
                local sentTarget = v1.sentTarget

                if sentTarget then
                    local v4 = a2 - Position
                    local v5 = sentTarget - Position
                    local Magnitude = v4.Magnitude
                    local Magnitude_2 = v5.Magnitude

                    if Magnitude < 1 then
                        v3 = 0.2 < (a2 - sentTarget).Magnitude
                    elseif not (Magnitude_2 < 1) then
                        v3 = true
                        local v6 = (v4:Dot(v5)) / (Magnitude * Magnitude_2)

                        if not (v6 < 0.9999965730559848) then
                            v6 = math.abs(Magnitude - Magnitude_2)
                            v3 = 0.02 * Magnitude < v6
                        end
                    else
                        v3 = 0.2 < (a2 - sentTarget).Magnitude
                    end
                else
                    v3 = true
                end

                if not v3 then
                    return
                end
            end

            if v1.hold ~= v1.sentHold then
                a1:SetAttribute("MiscHold", v1.hold)
            end

            local hold_2 = v1.hold
            v1.sentAt = v2
            v1.sentTarget = a2
            v1.sentHold = hold_2

            a1:SetAttribute("MiscAim", a2)
        end
    end
end

local function watchVehicles(a1)
    -- Line: 948
    -- upvalues: track (val), forget (val), RunService (val), u83 (val), u106 (val), buildRig (val), u110 (val)
    -- upvalues: u82 (val)
    local Vehicles = workspace:WaitForChild("Vehicles")

    for i, v in ipairs(Vehicles:GetChildren()) do
        track(v)
    end

    Vehicles.ChildAdded:Connect(track)
    Vehicles.ChildRemoved:Connect(forget)

    RunService.PreSimulation:Connect(function(a1_2)
        -- Line: 955
        -- upvalues: u83 (upval), u106 (upval), buildRig (upval), u110 (upval), u82 (upval), a1 (val)
        local v1, v2, v3
        local v4 = os.clock()

        for k in pairs(u83) do
            if not (v4 < (u106[k] or 0)) then
                u106[k] = v4 + 0.25
                v1, v2 = buildRig(k)
                v3 = v2 and (u110[k] or 0) + 1 or 0
                u110[k] = v3

                if not v2 or v3 >= 40 then
                    u83[k] = nil
                end

                u82[k] = v1 or false
            end
        end

        for k2, v in pairs(u82) do
            if v and k2.Parent then
                a1(k2, v, a1_2, v4)
            end
        end
    end)
end

local u120 = false

function u15.startClient() -- Line: 970; upvalues: u120 (ref), watchVehicles (val), u87 (val), stepRig (val)
    if u120 then
        return
    end

    u120 = true
    local CurrentCamera = workspace.CurrentCamera

    watchVehicles(function(a1, a2, a3, a4) -- Line: 976; upvalues: u87 (upval), CurrentCamera (ref), stepRig (upval)
        local hold, target_2
        a2.acc = a2.acc + a3
        local v1 = u87[a1]
        local target = v1 and v1.target and a4 - v1.at < 0.5

        if not target then
            local hull = a2.hull

            if not hull or hull.Parent ~= a1 then
                a2.hull = (a1:FindFirstChild("HullNode"))
            end

            CurrentCamera = workspace.CurrentCamera or CurrentCamera

            if hull and CurrentCamera then
                local v2 = (hull.Position - CurrentCamera.CFrame.Position).Magnitude
                    * CurrentCamera.FieldOfView
                    / 70
                local v3 = if not (v2 > 2000) then
                    if not (v2 > 700) then
                        if not (v2 > 150) then 0.016666666666666666 else 0.03333333333333333
                    else
                        0.06666666666666667
                else
                    0.2

                if a2.acc + 0.003 < v3 then
                    return
                end
            end
        end

        local v4 = math.min(a2.acc, 0.25)
        a2.acc = 0

        if not target then
            local Attribute = a1:GetAttribute("MiscAim")
            local v5 = false

            if typeof(Attribute) == "Vector3" then
                v5 = false

                if Attribute.X == Attribute.X then
                    v5 = false

                    if Attribute.Y == Attribute.Y then
                        v5 = false

                        if Attribute.Z == Attribute.Z then
                            v5 = Attribute.Magnitude < 1000000
                        end
                    end
                end
            end

            local v6 = a1:GetAttribute("MiscHold") == true
            target_2 = v5 and Attribute or nil
            hold = v6
        else
            target_2 = v1.target
            hold = v1.hold
        end

        stepRig(a2, v4, target_2, hold or a1:GetAttribute("Dead") == true, a3)
    end)
end

function u15.startServer()
    -- Line: 1008
    -- upvalues: u120 (ref), ReplicatedStorage (val), Players (val), watchVehicles (val), u91 (val), stepRig (val)
    if u120 then
        return
    end

    u120 = true
    local MiscAim = ReplicatedStorage:FindFirstChild("MiscAim")

    if not MiscAim then
        MiscAim = Instance.new("UnreliableRemoteEvent")
        MiscAim.Name = "MiscAim"
        MiscAim.Parent = ReplicatedStorage
    end

    local u13 = {}
    Players.PlayerRemoving:Connect(function(a1) -- Line: 1020; upvalues: u13 (val)
        u13[a1] = nil
    end)

    MiscAim.OnServerEvent:Connect(function(a1, a2, a3, a4) -- Line: 1023; upvalues: u13 (val)
        if typeof(a2) == "Instance" and a2.Parent == workspace:FindFirstChild("Vehicles") then
            if a2.Name == "Chassis" .. a1.Name then
                local v1 = false

                if typeof(a3) == "Vector3" then
                    v1 = false

                    if a3.X == a3.X then
                        v1 = false

                        if a3.Y == a3.Y then
                            v1 = false

                            if a3.Z == a3.Z then
                                v1 = a3.Magnitude < 1000000
                            end
                        end
                    end
                end

                if v1 then
                    v1 = os.clock()
                    local v2 = u13[a1]

                    if not v2 or 1 < v1 - v2.t then
                        u13[a1] = {n = 0, t = v1}
                    end

                    v2.n = v2.n + 1

                    if 20 < v2.n then
                        return
                    end

                    a2:SetAttribute("MiscAim", a3)
                    a2:SetAttribute("MiscHold", a4 == true)
                end
            end
        end
    end)

    watchVehicles(function(a1, a2, a3, a4) -- Line: 1043; upvalues: u91 (upval), stepRig (upval)
        local hold, target
        local v1 = u91[a1]
        a2.acc = a2.acc + a3

        if a2.acc < (if not v1 then 0.05 else 0.03333333333333333) then
            return
        end

        local v2 = math.min(a2.acc, 0.25)
        a2.acc = 0

        if not v1 then
            local Attribute = a1:GetAttribute("MiscAim")
            local v3 = false

            if typeof(Attribute) == "Vector3" then
                v3 = false

                if Attribute.X == Attribute.X then
                    v3 = false

                    if Attribute.Y == Attribute.Y then
                        v3 = false

                        if Attribute.Z == Attribute.Z then
                            v3 = Attribute.Magnitude < 1000000
                        end
                    end
                end
            end

            local v4 = a1:GetAttribute("MiscHold") == true
            target = v3 and Attribute or nil
            hold = v4
        else
            target = v1.target
            hold = v1.hold
        end

        stepRig(a2, v2, target, hold or a1:GetAttribute("Dead") == true, a3)
    end)
end

return u15