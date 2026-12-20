-- Script path: game:GetService("ReplicatedStorage").atmos
-- Decompile time: 17.16 ms

local v1, v2, v3
local u0 = {RHO0 = 1.225, P0 = 101325}
local u3 = {
    {0, -0.0065},
    {11000, 0},
    {20000, 0.001},
    {32000, 0.0028},
    {47000, 0},
    {51000, -0.0028},
    {71000, -0.002},
}
local u25 = {288.15}
local v4 = #u3

for i = 2, v4 do
    v1 = u3[i - 1][1]
    v2 = u3[i - 1][2]
    v3 = u25[i - 1]
    u25[i] = v3 + v2 * (u3[i][1] - v1)
end

local u52 = nil
local u53 = {}

local function pressures(a1) -- Line: 34; upvalues: u52 (ref), u53 (val), u3 (val), u25 (val)
    local v1, v2, v3, v4, v5, v6

    if a1 == u52 then
        return u53
    end

    u52 = a1
    u53[1] = 101325
    local v7 = #u3

    for i = 2, v7 do
        v3 = u3[i - 1][1]
        v4 = u3[i - 1][2]
        v5 = u25[i - 1] + a1
        v6 = u3[i][1] - v3

        if v4 ~= 0 then
            v1 = u53[i - 1]
            v2 = (v5 + v4 * v6) / v5
            u53[i] = v1 * v2 ^ (-9.80665 / (287.053 * v4))
        else
            v1 = u53[i - 1]
            v2 = -9.80665 * v6 / (287.053 * v5)
            u53[i] = v1 * math.exp(v2)
        end
    end

    return u53
end

local function num(a1) -- Line: 51
    local v1 = false

    if type(a1) == "number" then
        v1 = false

        if a1 == a1 then
            v1 = a1
        end
    end

    return v1
end

function u0.surfaceC(a1) -- Line: 53
    local Attribute = workspace:GetAttribute("ambient_temp_c")
    local v1 = false

    if type(Attribute) == "number" then
        v1 = false

        if Attribute == Attribute then
            v1 = Attribute
        end
    end

    if v1 then
        return v1
    end

    local AmbientTemp = workspace:FindFirstChild("AmbientTemp")

    if AmbientTemp and AmbientTemp:IsA("NumberValue") then
        return AmbientTemp.Value
    end

    return a1 or 15
end

function u0.humidity() -- Line: 61
    local Attribute = workspace:GetAttribute("humidity_pct")
    local v1 = false

    if type(Attribute) == "number" then
        v1 = false

        if Attribute == Attribute then
            v1 = Attribute
        end
    end

    return math.clamp(v1 or 70, 1, 100) / 100
end

function u0.esat(a1) -- Line: 66
    local v1 = a1 - 273.15
    return math.exp(17.62 * v1 / (243.12 + v1)) * 611.2
end

function u0.tp(a1, a2) -- Line: 72; upvalues: pressures (val), u3 (val), u25 (val)
    local v1 = a1 or 0
    local v2 = math.min(v1, 84852)
    local v3 = (a2 or 15) + 273.15 - 288.15
    local v4 = pressures(v3)
    local v5 = 1

    while v5 < #u3 do
        if not (u3[v5 + 1][1] <= v2) then
            break
        end

        v5 = v5 + 1
    end

    local v6 = u3[v5][1]
    local v7 = u3[v5][2]
    local v8 = u25[v5] + v3
    v3 = math.max(v8 + v7 * (v2 - v6), 1)
    local v9 = if v7 ~= 0 then
        v4[v5] * (v3 / v8) ^ (-9.80665 / (287.053 * v7))
    else
        v4[v5] * math.exp(-9.80665 * (v2 - v6) / (287.053 * v8))

    if v1 > 84852 then
        v9 = math.max(v9 * math.exp(-9.80665 * (v1 - 84852) / (v3 * 287.053)), 1e-09)
    end

    return v3, v9
end

function u0.at(a1, a2) -- Line: 95; upvalues: u0 (val)
    local v1 = u0.surfaceC(a2)
    local v2, v3 = u0.tp(a1, v1)
    local v4 = u0.humidity()
    local v5 = v1 + 273.15 - 273.15
    v1 = math.log(v4 * ((math.exp(17.62 * v5 / (243.12 + v5))) * 611.2) / 611.2)
    v5 = math.min(v1 * 243.12 / (17.62 - v1) + 273.15 - math.max(a1 or 0, 0) * 0.0018, v2)
        - 273.15
    v1 = math.min((math.exp(17.62 * v5 / (243.12 + v5))) * 611.2, v3 * 0.5)
    local v6 = (v3 - v1) / (287.053 * v2) + v1 / (461.5 * v2)

    return v2, v3, v6, v6 / 1.225
end

function u0.tempK(a1, a2) -- Line: 107; upvalues: u0 (val)
    return (u0.tp(a1, u0.surfaceC(a2)))
end

function u0.tempC(a1, a2) -- Line: 111; upvalues: u0 (val)
    return u0.tempK(a1, a2) - 273.15
end

function u0.sigma(a1, a2) -- Line: 115; upvalues: u0 (val)
    local v1
    _, _, _, v1 = u0.at(a1, a2)

    return v1
end

function u0.sound(a1, a2) -- Line: 120; upvalues: u0 (val)
    return (math.sqrt(401.8742 * (u0.tempK(a1, a2))))
end

function u0.esatice(a1) -- Line: 124
    local v1 = a1 - 273.15
    return math.exp(22.452 * v1 / (272.55 + v1)) * 611.15
end

local u70 = {[7] = true, [8] = true}

function u0.rh(a1, a2) -- Line: 135; upvalues: u0 (val)
    local v1 = math.max(a1 or 0, 0)
    local v2 = u0.surfaceC(a2)
    local v3 = v2 + 273.15
    local v4 = u0.tp(v1, v2)
    local v5 = u0.humidity()
    local v6 = v3 - 273.15
    v5 = math.log(v5 * ((math.exp(17.62 * v6 / (243.12 + v6))) * 611.2) / 611.2)
    v2 = v5 * 243.12 / (17.62 - v5) + 273.15
    local v7 = math.min(v2 - v1 * 0.0018, v4) - 273.15
    local v8 = math.exp(17.62 * v7 / (243.12 + v7)) * 611.2
    local v9 = v4 - 273.15
    local v10 = math.clamp(v8 / (math.exp(17.62 * v9 / (243.12 + v9)) * 611.2), 0, 1)

    if v1 > 100 then
        v5 = math.max((v3 - v2) / 0.004699999999999999, 0)
        v10 = math.min(v10, 0.97)

        if v5 < v1 then
            v10 = math.min(v10, (math.max(0.97 - (v1 - v5) * 0.1 / 1000, 0.35)))
        end
    end

    return v10, v4
end

function u0.rhice(a1, a2) -- Line: 155; upvalues: u0 (val), u70 (val)
    local v1, v2 = u0.rh(a1, a2)
    local v3 = v2 - 273.15
    local v4 = v1 * (math.exp(17.62 * v3 / (243.12 + v3)) * 611.2)
    v3 = v2 - 273.15
    local v5 = v4 / (math.exp(22.452 * v3 / (272.55 + v3)) * 611.15)
    local Attribute = workspace:GetAttribute("cloud_type")
    v4 = false

    if type(Attribute) == "number" then
        v4 = false

        if Attribute == Attribute then
            v4 = Attribute
        end
    end

    if v4 and u70[math.floor(v4 + 0.5)] and 6500 < (a1 or 0) and v2 < 243.14999999999998 then
        v5 = math.max(v5, 1.1)
    end

    return v5, v1, v2
end

function u0.isa(a1) -- Line: 165; upvalues: u0 (val)
    local v1, v2 = u0.tp(math.max(a1 or 0, 0), 15)
    return v2 / (287.053 * v1) / 1.225, v1
end

function u0.ceilingfade(a1, a2, a3) -- Line: 170; upvalues: u0 (val)
    if a2 and a2 > 0 then
        local v1 = math.max(a1 or 0, 0)
        local v2 = u0.surfaceC(a3) + 273.15

        return (math.clamp((math.max(v2 - 0.24644617535664348 * v2 / a2 * v1, 1) / v2) ^ 4.255 * (288.15 / v2) / math.max(u0.sigma(v1, a3), 1e-06), 0, 1))
    end

    return 1
end

return u0