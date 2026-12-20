-- Script path: game:GetService("ReplicatedStorage").units
-- Decompile time: 16.19 ms

local ReplicatedStorage = game:GetService("ReplicatedStorage")
local u5 = {}

local function number(a1, a2) -- Line: 31
    if a1 ~= a1 then
        return "--"
    end

    if a1 ~= (1 / 0) and a1 ~= (-1 / 0) then
        local v1 = a1 < 0
        local v2, v3 = string.format(("%%.%*f"):format(a2 or 0), (math.abs(a1))):match("^(%d+)(.*)$")
        local v4 = ""

        while #v2 > 3 do
            v4 = "," .. (v2:sub(-3)) .. v4
            v2 = v2:sub(1, -4)
        end

        return (if not v1 then "" else "-") .. v2 .. v4 .. (v3 or "")
    end

    if a1 < 0 then
        return "-inf"
    end

    return "inf"
end

u5.number = number

local function scaled(a1, a2, a3) -- Line: 55
    return {sym = a2, k = a1, dp = a3 or 0}
end

local function stepped(a1, a2, a3, a4, a5, a6) -- Line: 60
    return {
        sym = a2,
        k = a1,
        dp = a3,
        under = a4,
        shortk = a5,
        shortsym = a6,
    }
end

u5.QUANTITIES = {
    {
        key = "alt",
        name = "Altitude",
        options = {{sym = "m", k = 1, dp = 0}, {sym = "ft", k = 3.28084, dp = 0}},
    },
    {
        key = "speed",
        name = "Airspeed",
        options = {
            {sym = "km/h", k = 3.6, dp = 0},
            {sym = "mph", k = 2.23694, dp = 0},
            {sym = "kt", k = 1.94384, dp = 0},
        },
    },
    {
        key = "vspeed",
        name = "Vertical speed",
        options = {{sym = "m/s", k = 1, dp = 1}, {sym = "ft/min", k = 196.8504, dp = 0}},
    },
    {
        key = "dist",
        name = "Distance",
        options = {
            {
                sym = "km",
                k = 0.001,
                dp = 1,
                under = 1000,
                shortk = 1,
                shortsym = "m",
            },
            {
                sym = "mi",
                k = 0.0006213711922373339,
                dp = 1,
                under = 160.9344,
                shortk = 3.28084,
                shortsym = "ft",
            },
            {
                sym = "nm",
                k = 0.0005399568034557236,
                dp = 1,
                under = 185.20000000000002,
                shortk = 3.28084,
                shortsym = "ft",
            },
        },
    },
    {
        key = "length",
        name = "Runway length",
        options = {{sym = "m", k = 1, dp = 0}, {sym = "ft", k = 3.28084, dp = 0}},
    },
    {
        key = "wind",
        name = "Wind",
        options = {
            {sym = "km/h", k = 3.6, dp = 0},
            {sym = "mph", k = 2.23694, dp = 0},
            {sym = "kt", k = 1.94384, dp = 0},
        },
    },
    {
        key = "vis",
        name = "Visibility",
        options = {
            {
                sym = "km",
                k = 0.001,
                dp = 1,
                under = 5000,
                shortk = 1,
                shortsym = "m",
            },
            {
                sym = "mi",
                k = 0.0006213711922373339,
                dp = 1,
                under = 804.672,
                shortk = 3.28084,
                shortsym = "ft",
            },
        },
    },
    {
        key = "fuel",
        name = "Fuel",
        options = {
            {sym = "L", k = 1, dp = 0},
            {sym = "gal", k = 0.26417217685798894, dp = 0},
            {sym = "lb", k = 1.763696, dp = 0},
        },
    },
    {
        key = "flow",
        name = "Fuel flow",
        options = {
            {sym = "L/h", k = 1, dp = 0},
            {sym = "gal/h", k = 0.26417217685798894, dp = 0},
            {sym = "lb/h", k = 1.763696, dp = 0},
        },
    },
    {
        key = "mass",
        name = "Weight",
        options = {{sym = "kg", k = 1, dp = 0}, {sym = "lb", k = 2.20462, dp = 0}},
    },
    {
        key = "temp",
        name = "Temperature",
        options = {{sym = "°C", k = 1, dp = 0}, {sym = "°F", k = 1.8, add = 32, dp = 0}},
    },
    {
        key = "press",
        name = "Pressure",
        options = {{sym = "hPa", k = 1, dp = 0}, {sym = "inHg", k = 0.029529971444517612, dp = 2}},
    },
}
u5.PRESETS = {
    {
        key = "metric",
        name = "METRIC",
        pick = {
            alt = 0,
            speed = 0,
            vspeed = 0,
            dist = 0,
            length = 0,
            wind = 0,
            vis = 0,
            fuel = 0,
            flow = 0,
            mass = 0,
            temp = 0,
            press = 0,
        },
    },
    {
        key = "imperial",
        name = "IMPERIAL",
        pick = {
            alt = 1,
            speed = 1,
            vspeed = 1,
            dist = 1,
            length = 1,
            wind = 1,
            vis = 1,
            fuel = 1,
            flow = 1,
            mass = 1,
            temp = 1,
            press = 1,
        },
    },
    {
        key = "aviation",
        name = "AVIATION",
        pick = {
            alt = 1,
            speed = 2,
            vspeed = 1,
            dist = 2,
            length = 1,
            wind = 2,
            vis = 1,
            fuel = 2,
            flow = 2,
            mass = 1,
            temp = 0,
            press = 1,
        },
    },
}
local u70 = {}

for i, v in ipairs(u5.QUANTITIES) do
    u70[v.key] = v
    v.setting = "u_" .. v.key
end

u5.byKey = u70
u5.FIXED = {
    alt = 0,
    speed = 2,
    vspeed = 0,
    dist = 0,
    length = 0,
    wind = 2,
    vis = 0,
    fuel = 0,
    flow = 0,
    mass = 0,
    temp = 0,
    press = 0,
}

function u5.index(a1) -- Line: 141; upvalues: u70 (val), u5 (val)
    local v1 = u70[a1]

    if not v1 then
        return 0
    end

    return (math.clamp(u5.FIXED[a1] or 0, 0, #v1.options - 1))
end

function u5.option(a1) -- Line: 149; upvalues: u70 (val), u5 (val)
    local v1 = u70[a1]
    return v1 and v1.options[u5.index(a1) + 1]
end

function u5.set(a1, a2) -- Line: 155; upvalues: u70 (val), u5 (val)
    if u70[a1] then
        u5.FIXED[a1] = a2
    end
end

function u5.preset(a1) -- Line: 163; upvalues: u5 (val)
    for i, v in ipairs(u5.PRESETS) do
        if v.key == a1 then
            for k, i2 in pairs(v.pick) do
                u5.set(k, i2)
            end
        end
    end
end

function u5.current() -- Line: 174; upvalues: u5 (val)
    local v1

    for i, v in ipairs(u5.PRESETS) do
        v1 = true

        for k, i2 in pairs(v.pick) do
            if u5.index(k) ~= i2 then
                v1 = false
            end
        end

        if v1 then
            return v.key
        end
    end

    return nil
end

function u5.keys() -- Line: 192; upvalues: u5 (val)
    local v1 = {}

    for i, v in ipairs(u5.QUANTITIES) do
        table.insert(v1, v.setting)
    end

    return v1
end

function u5.convert(a1, a2) -- Line: 203; upvalues: u5 (val)
    local v1 = u5.option(a1)

    if v1 and typeof(a2) == "number" then
        if v1.under and (math.abs(a2)) < v1.under then
            return a2 * v1.shortk, v1.shortsym, 0, true
        end

        return a2 * v1.k + (v1.add or 0), v1.sym, v1.dp
    end

    return a2, ""
end

function u5.sym(a1) -- Line: 218; upvalues: u5 (val)
    local v1 = u5.option(a1)
    return v1 and v1.sym or ""
end

function u5.fmt(a1, a2, a3) -- Line: 226; upvalues: u5 (val), number (val)
    local v1 = a3 or {}
    local v2, v3, v4, v5 = u5.convert(a1, a2)

    if typeof(v2) ~= "number" then
        return (tostring(a2))
    end

    if v1.round and 0 < v1.round then
        v2 = (math.floor(v2 / v1.round + 0.5)) * v1.round
    end

    local v6 = number(v2, if not v5 then v1.dp or v4 or 0 else 0)

    if v1.trim and v6:find(".", 1, true) then
        v6 = (v6:gsub("0+$", "")):gsub("%.$", "")
    end

    if v1.nosym then
        return v6
    end

    if v3:sub(1, 1) == "°" then
        return v6 .. v3
    end

    return v6 .. " " .. v3
end

local u96 = nil

function u5.spm() -- Line: 259; upvalues: u96 (ref), ReplicatedStorage (val)
    if not u96 then
        local success, err = pcall(require, (ReplicatedStorage:WaitForChild("RigConversion")))
        u96 = success and err and err.WorldStudsPerMeter and err.WorldStudsPerMeter() or 1
    end

    return u96
end

function u5.studs(a1, a2) -- Line: 270; upvalues: u5 (val)
    return u5.fmt("dist", a1 / u5.spm(), a2)
end

function u5.priceval(a1) -- Line: 275; upvalues: u5 (val)
    local fuel = u5.option("fuel")
    return a1 / (fuel and fuel.k or 1)
end

function u5.price(a1) -- Line: 282; upvalues: u5 (val)
    local fuel = u5.option("fuel")
    local v1 = string.format("%.2f", a1 / (fuel and fuel.k or 1))

    return "$" .. v1 .. "/" .. (fuel and fuel.sym or "L")
end

u5.changed = Instance.new("BindableEvent").Event

return u5