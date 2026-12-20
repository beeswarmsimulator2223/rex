-- Script path: game:GetService("ReplicatedStorage").LightMode
-- Decompile time: 1126.44 ms

local addSemantic, same
local CollectionService = game:GetService("CollectionService")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local RunService = game:GetService("RunService")
local Images = require(script:WaitForChild("Images"))
local u22 = {}
local u28 = Color3.fromRGB(189, 203, 255)
local u29 = {"material_colors", "modifier_colors", "rarity_colors"}
local u33 = {}
local u34 = {}
local u35 = {}
local u36 = {}
local u37 = {}
local u38 = {keep = 0.2, names = {}, skips = {}}

function u38.solid(a1) -- Line: 62; upvalues: u38 (val)
    if not a1:IsA("GuiObject") then
        return false
    end

    for i in u38.names do
        if not a1:HasTag(i) and a1:GetAttribute(i) ~= true then
            continue
        end

        return true
    end

    return false
end

function u38.skipped(a1) -- Line: 74; upvalues: u38 (val)
    for i in u38.skips do
        if a1:HasTag(i) then
            return true
        end
    end

    return false
end

local u43 = {
    surface = true,
    edge = true,
    text = true,
    stroke = true,
    rich = true,
    image = true,
    scroll = true,
    uistroke = true,
    gradient = true,
    shadow = true,
    shade = true,
    silhouette = true,
    veil = true,
    veilfade = true,
    solid = true,
}
local u44 = {
    surface = true,
    edge = true,
    text = true,
    stroke = true,
    rich = true,
    image = true,
    scroll = true,
    uistroke = true,
    gradient = true,
    silhouette = true,
    path = true,
    glow = true,
}
local BindableEvent = Instance.new("BindableEvent")
u22.changed = BindableEvent.Event
local u49 = {light = false, tint = false, started = false}
local u50 = {ready = false, version = 0, tag = "t0", glowTag = "g0"}
local u51 = {}
local u52 = {}
local u53 = 1
local u54 = nil
local u55 = (-1 / 0)
local u56 = false
local u57 = (-1 / 0)
local u58 = {}
local u59 = {}
local u63 = setmetatable(
    {},
    {__mode = "k"}
)
local u64 = {}
local u65 = {}
local u69 = setmetatable(
    {},
    {__mode = "k"}
)
local u73 = setmetatable(
    {},
    {__mode = "k"}
)
local u77 = setmetatable(
    {},
    {__mode = "k"}
)
local u78 = {}
local u79 = {}
local u80 = 0
local u81 = {}
local u82 = 0
local u83 = {}
local u84 = 0
local u88 = setmetatable(
    {},
    {__mode = "k"}
)
local u92 = setmetatable(
    {},
    {__mode = "k"}
)
local u93 = (-1 / 0)
local u94 = {intensity = 1, lo = 0.07, hi = 0.985, fg = 0.2}
local u95 = nil
local u96 = (-1 / 0)
local u97 = {
    boost = 1,
    rate = 0.016666666666666666,
    fast = 0.017241379310344827,
    top = 3,
    rise = 0.25,
    ease = 0.2,
    later = {},
}
u97.trees = setmetatable(
    {},
    {__mode = "k"}
)
u97.vivid = {}
u97.tintOnly = {}

local function chroma(a1) -- Line: 151
    return (math.max(a1.R, a1.G, a1.B))
        - math.min(a1.R, a1.G, a1.B)
end

local function neutral(a1) -- Line: 155
    return (math.max(a1.R, a1.G, a1.B))
        - math.min(a1.R, a1.G, a1.B)
        < 0.12
end

local function toHsl(a1) -- Line: 159
    local v1
    local R = a1.R
    local G = a1.G
    local B = a1.B
    local v2 = math.max(R, G, B)
    local v3 = math.min(R, G, B)
    local v4 = (v2 + v3) / 2

    if v2 == v3 then
        return 0, 0, v4
    end

    local v5 = v2 - v3
    local v6 = v4 > 0.5 and v5 / (2 - v2 - v3) or v5 / (v2 + v3)

    if v2 ~= R then
        v1 = if v2 ~= G then (R - G) / v5 + 4 else (B - R) / v5 + 2
    else
        local v7 = (G - B) / v5
        v1 = v7 + (if not (G < B) then 0 else 6)
    end

    return v1 / 6, v6, v4
end

local function channel(a1, a2, a3) -- Line: 179
    if a3 < 0 then
        a3 = a3 + 1
    elseif a3 > 1 then
        a3 = a3 - 1
    end

    if a3 < 0.16666666666666666 then
        return a1 + (a2 - a1) * 6 * a3
    end

    if a3 < 0.5 then
        return a2
    end

    if a3 < 0.6666666666666666 then
        return a1 + (a2 - a1) * (0.6666666666666666 - a3) * 6
    end

    return a1
end

local function fromHsl(a1, a2, a3) -- Line: 195
    if a2 <= 0 then
        return Color3.new(a3, a3, a3)
    end

    local v1 = a3 < 0.5 and a3 * (1 + a2) or a3 + a2 - a3 * a2
    local v2 = 2 * a3 - v1
    local new = Color3.new
    local v3 = a1 + 0.3333333333333333

    if v3 < 0 then
        v3 = v3 + 1
    elseif v3 > 1 then
        v3 = v3 - 1
    end

    local v4 = if not (v3 < 0.16666666666666666) then
        if not (v3 < 0.5) then
            if not (v3 < 0.6666666666666666) then
                v2
            else
                v2 + (v1 - v2) * (0.6666666666666666 - v3) * 6
        else
            v1
    else
        v2 + (v1 - v2) * 6 * v3
    local v5 = a1

    if v5 < 0 then
        v5 = v5 + 1
    elseif v5 > 1 then
        v5 = v5 - 1
    end

    v3 = if not (v5 < 0.16666666666666666) then
        if not (v5 < 0.5) then
            if not (v5 < 0.6666666666666666) then
                v2
            else
                v2 + (v1 - v2) * (0.6666666666666666 - v5) * 6
        else
            v1
    else
        v2 + (v1 - v2) * 6 * v5
    local v6 = a1 - 0.3333333333333333

    if v6 < 0 then
        v6 = v6 + 1
    elseif v6 > 1 then
        v6 = v6 - 1
    end

    return new(v4, v3, if not (v6 < 0.16666666666666666) then if not (v6 < 0.5) then if not (v6 < 0.6666666666666666) then v2 else v2 + (v1 - v2) * (0.6666666666666666 - v6) * 6 else v1 else v2 + (v1 - v2) * 6 * v6)
end

local function linear(a1) -- Line: 204
    return a1 <= 0.04045 and a1 / 12.92 or ((a1 + 0.055) / 1.055) ^ 2.4
end

local function luma(a1) -- Line: 208
    local R = a1.R
    local v1 = R <= 0.04045 and R / 12.92 or ((R + 0.055) / 1.055) ^ 2.4
    local v2 = 0.2126 * v1
    local G = a1.G
    local v3 = G <= 0.04045 and G / 12.92 or ((G + 0.055) / 1.055) ^ 2.4
    local v4 = v2 + 0.7152 * v3
    local B = a1.B
    v1 = B <= 0.04045 and B / 12.92 or ((B + 0.055) / 1.055) ^ 2.4

    return v4 + 0.0722 * v1
end

local function retune(a1) -- Line: 212; upvalues: u94 (val), u79 (val), u80 (ref)
    local v1 = math.clamp(a1, 0, 1)

    if (math.abs(v1 - u94.intensity)) < 0.0001 then
        return false
    end

    u94.intensity = v1
    u94.lo = 0.03 + 0.04000000000000001 * v1
    u94.hi = 0.68 + 0.30499999999999994 * v1
    local v2 = Color3.new(0.985, 0.985, 0.985)
    local R = v2.R
    local v3 = R <= 0.04045 and R / 12.92 or ((R + 0.055) / 1.055) ^ 2.4
    local v4 = 0.2126 * v3
    local G = v2.G
    local v5 = G <= 0.04045 and G / 12.92 or ((G + 0.055) / 1.055) ^ 2.4
    local v6 = v4 + 0.7152 * v5
    local B = v2.B
    v3 = B <= 0.04045 and B / 12.92 or ((B + 0.055) / 1.055) ^ 2.4
    local v7 = 0.25 / (v6 + 0.0722 * v3 + 0.05)
    v5 = Color3.new(u94.hi, u94.hi, u94.hi)
    local R_2 = v5.R
    local G_2 = v5.G
    local B_2 = v5.B
    u94.fg = math.max(0.05, (0.2126 * (R_2 <= 0.04045 and R_2 / 12.92 or ((R_2 + 0.055) / 1.055) ^ 2.4) + 0.7152 * (G_2 <= 0.04045 and G_2 / 12.92 or ((G_2 + 0.055) / 1.055) ^ 2.4) + 0.0722 * (B_2 <= 0.04045 and B_2 / 12.92 or ((B_2 + 0.055) / 1.055) ^ 2.4) + 0.05) * v7 - 0.05)

    table.clear(u79)

    u80 = 0

    return true
end

retune(0.8)

local function cached(a1, a2, a3) -- Line: 229; upvalues: u79 (val), u80 (ref)
    local v1 = string.format("%s%.4f,%.4f,%.4f", a1, a2.R, a2.G, a2.B)
    local v2 = u79[v1]

    if v2 then
        return v2
    end

    v2 = a3(a2)

    if u80 > 4000 then
        table.clear(u79)

        u80 = 0
    end

    u79[v1] = v2
    u80 = u80 + 1

    return v2
end

local function invert(a1) -- Line: 245; upvalues: toHsl (val), fromHsl (val), u94 (val), u79 (val), u80 (ref)
    local function v1(a1) -- Line: 246; upvalues: toHsl (upval), fromHsl (upval), u94 (upval)
        local v1, v2, v3 = toHsl(a1)
        return fromHsl(v1, v2, u94.lo + (u94.hi - u94.lo) * (1 - v3))
    end

    local v2 = string.format("%s%.4f,%.4f,%.4f", "i", a1.R, a1.G, a1.B)
    local v3 = u79[v2]

    if v3 then
        return v3
    end

    local v4, v5, v6 = toHsl(a1)
    v3 = fromHsl(v4, v5, u94.lo + (u94.hi - u94.lo) * (1 - v6))

    if u80 > 4000 then
        table.clear(u79)

        u80 = 0
    end

    u79[v2] = v3
    u80 = u80 + 1

    return v3
end

local function deepen(a1) -- Line: 252; upvalues: u94 (val), toHsl (val), fromHsl (val), u79 (val), u80 (ref)
    local function v1(a1) -- Line: 253; upvalues: u94 (upval), toHsl (upval), fromHsl (upval)
        local B_2, G_2, R_2, v1, v2, v3, v4, v5, v6
        local R = a1.R
        local v7 = R <= 0.04045 and R / 12.92 or ((R + 0.055) / 1.055) ^ 2.4
        local v8 = 0.2126 * v7
        local G = a1.G
        local v9 = G <= 0.04045 and G / 12.92 or ((G + 0.055) / 1.055) ^ 2.4
        local v10 = v8 + 0.7152 * v9
        local B = a1.B
        v7 = B <= 0.04045 and B / 12.92 or ((B + 0.055) / 1.055) ^ 2.4

        if v10 + 0.0722 * v7 <= u94.fg then
            return a1
        end

        v1, v10, v8 = toHsl(a1)
        v10 = math.min(v10, 0.7)
        local v11 = 0
        v7 = v8

        for i = 1, 14 do
            v8 = (v11 + v7) / 2
            v2 = fromHsl(v1, v10, v8)
            R_2 = v2.R
            v5 = R_2 <= 0.04045 and R_2 / 12.92 or ((R_2 + 0.055) / 1.055) ^ 2.4
            v4 = 0.2126 * v5
            G_2 = v2.G
            v6 = G_2 <= 0.04045 and G_2 / 12.92 or ((G_2 + 0.055) / 1.055) ^ 2.4
            v3 = v4 + 0.7152 * v6
            B_2 = v2.B
            v5 = B_2 <= 0.04045 and B_2 / 12.92 or ((B_2 + 0.055) / 1.055) ^ 2.4

            if not (v3 + 0.0722 * v5 <= u94.fg) then
                v7 = v8
            else
                v11 = v8
            end
        end

        return fromHsl(v1, v10, v11)
    end

    local v2 = string.format("%s%.4f,%.4f,%.4f", "d", a1.R, a1.G, a1.B)
    local v3 = u79[v2]

    if v3 then
        return v3
    end

    v3 = v1(a1)

    if u80 > 4000 then
        table.clear(u79)

        u80 = 0
    end

    u79[v2] = v3
    u80 = u80 + 1

    return v3
end

local function fg(a1) -- Line: 272; upvalues: toHsl (val), fromHsl (val), u94 (val), u79 (val), u80 (ref)
    local v1, v2
    local v3 = (math.max(a1.R, a1.G, a1.B))
        - math.min(a1.R, a1.G, a1.B)
        < 0.12

    if not v3 then
        function v1(a1) -- Line: 253; upvalues: u94 (upval), toHsl (upval), fromHsl (upval)
            local B_2, G_2, R_2, v1, v2, v3, v4, v5, v6
            local R = a1.R
            local v7 = R <= 0.04045 and R / 12.92 or ((R + 0.055) / 1.055) ^ 2.4
            local v8 = 0.2126 * v7
            local G = a1.G
            local v9 = G <= 0.04045 and G / 12.92 or ((G + 0.055) / 1.055) ^ 2.4
            local v10 = v8 + 0.7152 * v9
            local B = a1.B
            v7 = B <= 0.04045 and B / 12.92 or ((B + 0.055) / 1.055) ^ 2.4

            if v10 + 0.0722 * v7 <= u94.fg then
                return a1
            end

            v1, v10, v8 = toHsl(a1)
            v10 = math.min(v10, 0.7)
            local v11 = 0
            v7 = v8

            for i = 1, 14 do
                v8 = (v11 + v7) / 2
                v2 = fromHsl(v1, v10, v8)
                R_2 = v2.R
                v5 = R_2 <= 0.04045 and R_2 / 12.92 or ((R_2 + 0.055) / 1.055) ^ 2.4
                v4 = 0.2126 * v5
                G_2 = v2.G
                v6 = G_2 <= 0.04045 and G_2 / 12.92 or ((G_2 + 0.055) / 1.055) ^ 2.4
                v3 = v4 + 0.7152 * v6
                B_2 = v2.B
                v5 = B_2 <= 0.04045 and B_2 / 12.92 or ((B_2 + 0.055) / 1.055) ^ 2.4

                if not (v3 + 0.0722 * v5 <= u94.fg) then
                    v7 = v8
                else
                    v11 = v8
                end
            end

            return fromHsl(v1, v10, v11)
        end

        v2 = string.format("%s%.4f,%.4f,%.4f", "d", a1.R, a1.G, a1.B)
        v3 = u79[v2]

        if v3 then
            return v3
        end

        v3 = v1(a1)

        if u80 > 4000 then
            table.clear(u79)

            u80 = 0
        end

        u79[v2] = v3
        u80 = u80 + 1

        return v3
    end

    function v1(a1) -- Line: 246; upvalues: toHsl (upval), fromHsl (upval), u94 (upval)
        local v1, v2, v3 = toHsl(a1)
        return fromHsl(v1, v2, u94.lo + (u94.hi - u94.lo) * (1 - v3))
    end

    v2 = string.format("%s%.4f,%.4f,%.4f", "i", a1.R, a1.G, a1.B)
    v3 = u79[v2]

    if v3 then
        return v3
    end

    local v4, v5, v6 = toHsl(a1)
    v3 = fromHsl(v4, v5, u94.lo + (u94.hi - u94.lo) * (1 - v6))

    if u80 > 4000 then
        table.clear(u79)

        u80 = 0
    end

    u79[v2] = v3
    u80 = u80 + 1

    return v3
end

local function contrast(a1, a2) -- Line: 279
    local R = a1.R
    local v1 = R <= 0.04045 and R / 12.92 or ((R + 0.055) / 1.055) ^ 2.4
    local v2 = 0.2126 * v1
    local G = a1.G
    local v3 = G <= 0.04045 and G / 12.92 or ((G + 0.055) / 1.055) ^ 2.4
    local v4 = v2 + 0.7152 * v3
    local B = a1.B
    v1 = B <= 0.04045 and B / 12.92 or ((B + 0.055) / 1.055) ^ 2.4
    local v5 = v4 + 0.0722 * v1
    local R_2 = a2.R
    v1 = R_2 <= 0.04045 and R_2 / 12.92 or ((R_2 + 0.055) / 1.055) ^ 2.4
    v2 = 0.2126 * v1
    local G_2 = a2.G
    v3 = G_2 <= 0.04045 and G_2 / 12.92 or ((G_2 + 0.055) / 1.055) ^ 2.4
    v4 = v2 + 0.7152 * v3
    local B_2 = a2.B
    v1 = B_2 <= 0.04045 and B_2 / 12.92 or ((B_2 + 0.055) / 1.055) ^ 2.4
    local v6 = v4 + 0.0722 * v1

    if v5 < v6 then
        v4 = v6
        v6 = v5
        v5 = v4
    end

    return (v5 + 0.05) / (v6 + 0.05)
end

local function halfStep(a1) -- Line: 287
    return (math.clamp(math.floor(a1 * 255), 0, 254) + 0.5) / 255
end

local function stepKey(a1) -- Line: 291
    return string.format("%d,%d,%d", math.floor(a1.R * 255), math.floor(a1.G * 255), (math.floor(a1.B * 255)))
end

local function half(a1) -- Line: 295
    local v1 = a1 * 255
    return (math.abs(v1 - (math.floor(v1)) - 0.5)) < 0.02
end

local function marked(a1) -- Line: 300
    local v1 = a1.R * 255
    local v2 = (math.abs(v1 - (math.floor(v1)) - 0.5)) < 0.02

    if v2 then
        v1 = a1.G * 255
        v2 = (math.abs(v1 - (math.floor(v1)) - 0.5)) < 0.02

        if v2 then
            v1 = a1.B * 255
            v2 = (math.abs(v1 - (math.floor(v1)) - 0.5)) < 0.02
        end
    end

    return v2
end

local function stamp(a1, a2, a3) -- Line: 304; upvalues: u82 (ref), u81 (val)
    local v1 = Color3.new((math.clamp(math.floor(a2.R * 255), 0, 254) + 0.5) / 255, (math.clamp(math.floor(a2.G * 255), 0, 254) + 0.5) / 255, (math.clamp(math.floor(a2.B * 255), 0, 254) + 0.5) / 255)
    local v2 = string.format("%d,%d,%d", math.floor(v1.R * 255), math.floor(v1.G * 255), (math.floor(v1.B * 255)))

    if u82 > 16000 then
        table.clear(u81)

        u82 = 0
    end

    local v3 = (a3 or "") .. ":" .. v2

    if u81[v3] == nil then
        u82 = u82 + 1
    end

    u81[v3] = a1

    if u81[v2] == nil then
        u82 = u82 + 1
    end

    u81[v2] = a1

    return v1
end

local function unmark(a1, a2) -- Line: 323; upvalues: u81 (val)
    local v1 = a1.R * 255
    local v2 = (math.abs(v1 - (math.floor(v1)) - 0.5)) < 0.02

    if v2 then
        v1 = a1.G * 255
        v2 = (math.abs(v1 - (math.floor(v1)) - 0.5)) < 0.02

        if v2 then
            v1 = a1.B * 255
            v2 = (math.abs(v1 - (math.floor(v1)) - 0.5)) < 0.02
        end
    end

    if not v2 then
        return a1
    end

    v2 = string.format("%d,%d,%d", math.floor(a1.R * 255), math.floor(a1.G * 255), (math.floor(a1.B * 255)))

    return a2 and u81[a2 .. ":" .. v2] or u81[v2] or a1
end

local function source(a1, a2) -- Line: 331; upvalues: u83 (val), u81 (val)
    local Value, v1, v2, v3, v4, v5, v6, v7, v8
    local v9 = typeof(a1)

    if v9 == "string" then
        return u83[a1] or a1
    end

    if v9 == "Color3" then
        v8 = a1.R * 255
        v7 = (math.abs(v8 - (math.floor(v8)) - 0.5)) < 0.02

        if v7 then
            v8 = a1.G * 255
            v7 = (math.abs(v8 - (math.floor(v8)) - 0.5)) < 0.02

            if v7 then
                v8 = a1.B * 255
                v7 = (math.abs(v8 - (math.floor(v8)) - 0.5)) < 0.02
            end
        end

        if not v7 then
            return a1
        end

        v7 = string.format("%d,%d,%d", math.floor(a1.R * 255), math.floor(a1.G * 255), (math.floor(a1.B * 255)))

        if a2 then
            v6 = u81[a2 .. ":" .. v7]

            if v6 then
                return v6
            end
        end

        v6 = u81[v7]

        if not v6 then
            return a1
        end

        return v6
    end

    if v9 ~= "ColorSequence" then
        return a1
    end

    v6 = false
    v7 = {}
    v8 = nil
    local v10 = nil

    for i, j in a1.Keypoints, v8, v10 do
        Value = j.Value
        v5 = Value.R * 255
        v3 = (math.abs(v5 - (math.floor(v5)) - 0.5)) < 0.02

        if v3 then
            v5 = Value.G * 255
            v3 = (math.abs(v5 - (math.floor(v5)) - 0.5)) < 0.02

            if v3 then
                v5 = Value.B * 255
                v3 = (math.abs(v5 - (math.floor(v5)) - 0.5)) < 0.02
            end
        end

        if v3 then
            v6 = true
            v3 = Value
            v5 = v3.R * 255
            v4 = (math.abs(v5 - (math.floor(v5)) - 0.5)) < 0.02

            if v4 then
                v5 = v3.G * 255
                v4 = (math.abs(v5 - (math.floor(v5)) - 0.5)) < 0.02

                if v4 then
                    v5 = v3.B * 255
                    v4 = (math.abs(v5 - (math.floor(v5)) - 0.5)) < 0.02
                end
            end

            if not v4 then
                Value = v3
            else
                v4 = string.format("%d,%d,%d", math.floor(v3.R * 255), math.floor(v3.G * 255), (math.floor(v3.B * 255)))
                Value = v2 and u81[v2 .. ":" .. v4] or u81[v4] or v3
            end
        end

        v7[i] = (ColorSequenceKeypoint.new(j.Time, Value))
    end

    return v6 and ColorSequence.new(v7) or v1
end

local function flip(a1) -- Line: 353; upvalues: toHsl (val), fromHsl (val), u94 (val), u79 (val), u80 (ref)
    if not ((math.max(a1.R, a1.G, a1.B))
        - math.min(a1.R, a1.G, a1.B)
        < 0.12) then
        return a1
    end

    local function v1(a1) -- Line: 246; upvalues: toHsl (upval), fromHsl (upval), u94 (upval)
        local v1, v2, v3 = toHsl(a1)
        return fromHsl(v1, v2, u94.lo + (u94.hi - u94.lo) * (1 - v3))
    end

    local v2 = string.format("%s%.4f,%.4f,%.4f", "i", a1.R, a1.G, a1.B)
    local v3 = u79[v2]

    if v3 then
        return v3
    end

    local v4, v5, v6 = toHsl(a1)
    v3 = fromHsl(v4, v5, u94.lo + (u94.hi - u94.lo) * (1 - v6))

    if u80 > 4000 then
        table.clear(u79)

        u80 = 0
    end

    u79[v2] = v3
    u80 = u80 + 1

    return v3
end

local function soften(a1) -- Line: 360
    if (math.max(a1.R, a1.G, a1.B))
        - math.min(a1.R, a1.G, a1.B)
        < 0.12 then
        return a1:Lerp(Color3.new(1, 1, 1), 0.6)
    end

    return a1
end

local function hex(a1) -- Line: 367
    return string.format("#%02x%02x%02x", math.floor(a1.R * 255 + 0.5), math.floor(a1.G * 255 + 0.5), (math.floor(a1.B * 255 + 0.5)))
end

local function mapTags(a1, a2) -- Line: 371
    return ((a1:gsub(
        "(color%s*=%s*[\"'])#(%x%x%x%x%x%x)([\"'])",
        function(a1, a2_2, a3) -- Line: 372; upvalues: a2 (val)
            local v1 = Color3.fromHex(a2_2)
            local v2 = a2(v1)

            if v2 == v1 then
                return nil
            end

            return a1
                .. (string.format("#%02x%02x%02x", math.floor(v2.R * 255 + 0.5), math.floor(v2.G * 255 + 0.5), (math.floor(v2.B * 255 + 0.5))))
                    .. a3
        end
    )):gsub(
        "(color%s*=%s*[\"'])rgb%(%s*(%d+)%s*,%s*(%d+)%s*,%s*(%d+)%s*%)([\"'])",
        function(a1, a2_2, a3, a4, a5) -- Line: 380; upvalues: a2 (val)
            local v1 = Color3.fromRGB(tonumber(a2_2), tonumber(a3), (tonumber(a4)))
            local v2 = a2(v1)

            if v2 == v1 then
                return nil
            end

            return string.format("%srgb(%d,%d,%d)%s", a1, math.floor(v2.R * 255 + 0.5), math.floor(v2.G * 255 + 0.5), math.floor(v2.B * 255 + 0.5), a5)
        end
    ))
end

local function recolour(a1) -- Line: 391; upvalues: mapTags (val), fg (val)
    return (mapTags(a1, fg))
end

local function rgbKey(a1) -- Line: 395
    return string.format("%d,%d,%d", math.floor(a1.R * 255 + 0.5), math.floor(a1.G * 255 + 0.5), (math.floor(a1.B * 255 + 0.5)))
end

local function chromatic(a1) -- Line: 399
    return 0.05
        <= (math.max(a1.R, a1.G, a1.B))
            - math.min(a1.R, a1.G, a1.B)
end

local function sameTheme(a1, a2) -- Line: 403
    local v1 = false

    if (math.abs(a1.R - a2.R)) < 0.006 then
        v1 = false

        if (math.abs(a1.G - a2.G)) < 0.006 then
            v1 = (math.abs(a1.B - a2.B)) < 0.006
        end
    end

    return v1
end

function addSemantic(a1, a2) -- Line: 407; upvalues: u51 (val), addSemantic (val)
    local Value, format_2, v1, v2, v3
    local v4 = typeof(a1)

    if v4 == "Color3" then
        local format = string.format
        local v5 = math.floor(a1.R * 255 + 0.5)
        local v6 = math.floor(a1.G * 255 + 0.5)
        u51[(format("%d,%d,%d", v5, v6, (math.floor(a1.B * 255 + 0.5))))] = true

        return
    end

    if v4 ~= "ColorSequence" then
        if v4 == "table" and a2 < 4 then
            for i, j in a1 do
                addSemantic(j, a2 + 1)
            end
        end

        return
    end

    for k, n in a1.Keypoints do
        Value = n.Value
        format_2 = string.format
        v1 = math.floor(Value.R * 255 + 0.5)
        v2 = math.floor(Value.G * 255 + 0.5)
        v3 = Value.B * 255 + 0.5
        u51[format_2("%d,%d,%d", v1, v2, (math.floor(v3)))] = true
    end
end

local function baseTheme()
    -- Line: 422
    -- upvalues: u50 (val), ReplicatedStorage (val), u28 (val), u29 (val), addSemantic (val)
    local err, success, v1

    if u50.ready then
        return
    end

    u50.ready = true
    local THEME = ReplicatedStorage:WaitForChild("THEME", 10)
    local THEME_ALT = ReplicatedStorage:FindFirstChild("THEME_ALT")
    u50.value = THEME and THEME:IsA("Color3Value") and THEME or nil
    u50.altValue = THEME_ALT and THEME_ALT:IsA("Color3Value") and THEME_ALT or nil
    u50.base = u50.value and u50.value.Value or u28
    local Value_2 = u50.altValue and u50.altValue.Value or u50.base
    u50.alt = Value_2
    local v2, v3, v4 = u50.base:ToHSV()
    u50.h0 = v2
    u50.s0 = v3
    u50.v0 = v4

    for i, j in u29 do
        v1 = ReplicatedStorage:FindFirstChild(j)

        if v1 and v1:IsA("ModuleScript") then
            success, err = pcall(require, v1)

            if success then
                addSemantic(err, 0)
            end
        end
    end
end

local function mapSat(a1) -- Line: 445; upvalues: u50 (val)
    if not (a1 <= u50.s0) and not (1 <= u50.s0) then
        return u50.s1
            + (a1 - u50.s0) / (1 - u50.s0) * (1 - u50.s1)
                * math.min(1, u50.sr)
    end

    return a1 * u50.sr
end

local function shift(a1) -- Line: 452; upvalues: u50 (val)
    local v1, v2, v3 = a1:ToHSV()
    return Color3.fromHSV((v1 + u50.dh) % 1, math.clamp(if v2 <= u50.s0 then v2 * u50.sr else if not (1 <= u50.s0) then u50.s1 + (v2 - u50.s0) / (1 - u50.s0) * (1 - u50.s1) * math.min(1, u50.sr) else v2 * u50.sr, 0, 1), (math.clamp(v3 * u50.vr, 0, 1)))
end

local function family(a1, a2) -- Line: 457; upvalues: u50 (val)
    if not (0.05
        <= (math.max(a1.R, a1.G, a1.B))
            - math.min(a1.R, a1.G, a1.B)) then
        return false
    end

    local v1, v2 = a1:ToHSV()

    if not (v2 < 0.12) and not (a2 < v2) then
        v2 = v1 - u50.h0

        if v2 > 0.5 then
            v2 = v2 - 1
        elseif v2 < -0.5 then
            v2 = v2 + 1
        end

        local v3 = false

        if v2 >= -0.06111111111111111 then
            v3 = v2 <= 0.025
        end

        return v3
    end

    return false
end

local function teamColour(a1) -- Line: 474
    local v1
    local v2 = string.format("%d,%d,%d", math.floor(a1.R * 255 + 0.5), math.floor(a1.G * 255 + 0.5), (math.floor(a1.B * 255 + 0.5)))

    for i, j in {"allycolor", "enemycolor"} do
        v1 = _G[j]

        if typeof(v1) == "Color3"
            and string.format("%d,%d,%d", math.floor(v1.R * 255 + 0.5), math.floor(v1.G * 255 + 0.5), (math.floor(v1.B * 255 + 0.5)))
                == v2 then
            return true
        end
    end

    return false
end

local function themed(a1, a2)
    -- Line: 485
    -- upvalues: u49 (val), u50 (val), u51 (val), shift (val), u79 (val), u80 (ref), teamColour (val)
    if not u49.tint then
        return a1
    end

    local u5 = if not a2 then 0.45 else 0.65
    local glowTag = a2 and u50.glowTag or u50.tag

    local function v1(a1) -- Line: 490; upvalues: u5 (val), u50 (upval), u51 (upval), shift (upval)
        local v1
        local v2 = a1

        if (math.min(a1.R, a1.G, a1.B)) < 0
            or 1 < (math.max(a1.R, a1.G, a1.B)) then
            v2 = Color3.new(math.clamp(a1.R, 0, 1), math.clamp(a1.G, 0, 1), (math.clamp(a1.B, 0, 1)))
        end

        local v3 = 0.05
            <= (math.max(v2.R, v2.G, v2.B))
                - math.min(v2.R, v2.G, v2.B)

        if v3 then
            local v4
            v3, v4 = v2:ToHSV()

            if v4 < 0.12 then
                v1 = false
            elseif not (u5 < v4) then
                v4 = v3 - u50.h0

                if v4 > 0.5 then
                    v4 = v4 - 1
                elseif v4 < -0.5 then
                    v4 = v4 + 1
                end

                v1 = false

                if v4 >= -0.06111111111111111 then
                    v1 = v4 <= 0.025
                end
            else
                v1 = false
            end
        else
            v1 = false
        end

        if v1
            and not u51[string.format("%d,%d,%d", math.floor(v2.R * 255 + 0.5), math.floor(v2.G * 255 + 0.5), (math.floor(v2.B * 255 + 0.5)))] then
            return shift(v2)
        end

        return a1
    end

    local v2 = string.format("%s%.4f,%.4f,%.4f", glowTag, a1.R, a1.G, a1.B)
    local v3 = u79[v2]

    if not v3 then
        v3 = v1(a1)

        if u80 > 4000 then
            table.clear(u79)

            u80 = 0
        end

        u79[v2] = v3
        u80 = u80 + 1
    end

    if v3 ~= a1 and teamColour(a1) then
        return a1
    end

    return v3
end

local function canonColour(a1) -- Line: 506; upvalues: u50 (val)
    local v1

    if u50.canonT then
        local colour = u50.colour
        v1 = false

        if (math.abs(a1.R - colour.R)) < 0.006 then
            v1 = false

            if (math.abs(a1.G - colour.G)) < 0.006 then
                v1 = (math.abs(a1.B - colour.B)) < 0.006
            end
        end

        if v1 then
            return u50.base
        end
    end

    if u50.canonA then
        local altColour = u50.altColour
        v1 = false

        if (math.abs(a1.R - altColour.R)) < 0.006 then
            v1 = false

            if (math.abs(a1.G - altColour.G)) < 0.006 then
                v1 = (math.abs(a1.B - altColour.B)) < 0.006
            end
        end

        if v1 then
            return u50.alt
        end
    end

    return a1
end

local function canonical(a1) -- Line: 516; upvalues: u49 (val), u50 (val), mapTags (val), canonColour (val)
    local Value, altColour_2, base, colour_2, v1, v2

    if not u49.tint then
        return a1
    end

    local v3 = typeof(a1)

    if v3 == "Color3" then
        if u50.canonT then
            local colour = u50.colour
            v2 = false

            if (math.abs(a1.R - colour.R)) < 0.006 then
                v2 = false

                if (math.abs(a1.G - colour.G)) < 0.006 then
                    v2 = (math.abs(a1.B - colour.B)) < 0.006
                end
            end

            if v2 then
                return u50.base
            end
        end

        if u50.canonA then
            local altColour = u50.altColour
            v2 = false

            if (math.abs(a1.R - altColour.R)) < 0.006 then
                v2 = false

                if (math.abs(a1.G - altColour.G)) < 0.006 then
                    v2 = (math.abs(a1.B - altColour.B)) < 0.006
                end
            end

            if v2 then
                return u50.alt
            end
        end

        return a1
    end

    if v3 ~= "ColorSequence" then
        if v3 == "string" then
            if not a1:find("color", 1, true) then
                return a1
            end

            return (mapTags(a1, canonColour))
        end

        return a1
    end

    local v4 = false
    v2 = {}
    local v5 = nil
    local v6 = nil

    for i, j in a1.Keypoints, v5, v6 do
        Value = j.Value

        if u50.canonT then
            colour_2 = u50.colour
            v1 = false

            if (math.abs(Value.R - colour_2.R)) < 0.006 then
                v1 = false

                if (math.abs(Value.G - colour_2.G)) < 0.006 then
                    v1 = (math.abs(Value.B - colour_2.B)) < 0.006
                end
            end

            if v1 then
                base = u50.base
            elseif not u50.canonA then
                base = Value
            else
                altColour_2 = u50.altColour
                v1 = false

                if (math.abs(Value.R - altColour_2.R)) < 0.006 then
                    v1 = false

                    if (math.abs(Value.G - altColour_2.G)) < 0.006 then
                        v1 = (math.abs(Value.B - altColour_2.B)) < 0.006
                    end
                end

                base = if not v1 then Value else u50.alt
            end
        elseif not u50.canonA then
            base = Value
        else
            altColour_2 = u50.altColour
            v1 = false

            if (math.abs(Value.R - altColour_2.R)) < 0.006 then
                v1 = false

                if (math.abs(Value.G - altColour_2.G)) < 0.006 then
                    v1 = (math.abs(Value.B - altColour_2.B)) < 0.006
                end
            end

            base = if not v1 then Value else u50.alt
        end

        if base ~= j.Value then
            v4 = true
        end

        v2[i] = (ColorSequenceKeypoint.new(j.Time, base))
    end

    return v4 and ColorSequence.new(v2) or a1
end

local function tintValue(a1, a2)
    -- Line: 543
    -- upvalues: themed (val), u49 (val), u50 (val), u51 (val), shift (val), u79 (val), u80 (ref), teamColour (val)
    -- upvalues: mapTags (val)
    local Value, tag, v1, v2, v3, v4
    local v5 = typeof(a2)

    if v5 == "Color3" then
        return (themed(a2, a1 == "glow"))
    end

    if v5 ~= "ColorSequence" then
        if v5 == "string" then
            if a1 == "rich" and a2:find("color", 1, true) then
                return (mapTags(a2, themed))
            end

            return a2
        end

        return a2
    end

    local v6 = false
    local v7 = {}
    local v8 = nil
    local v9 = nil

    for i, j in a2.Keypoints, v8, v9 do
        Value = j.Value

        if u49.tint then
            tag = u50.tag
            local u40 = 0.45

            function v3(a1) -- Line: 490; upvalues: u40 (val), u50 (upval), u51 (upval), shift (upval)
                local v1
                local v2 = a1

                if (math.min(a1.R, a1.G, a1.B)) < 0
                    or 1 < (math.max(a1.R, a1.G, a1.B)) then
                    v2 = Color3.new(math.clamp(a1.R, 0, 1), math.clamp(a1.G, 0, 1), (math.clamp(a1.B, 0, 1)))
                end

                local v3 = 0.05
                    <= (math.max(v2.R, v2.G, v2.B))
                        - math.min(v2.R, v2.G, v2.B)

                if v3 then
                    local v4
                    v3, v4 = v2:ToHSV()

                    if v4 < 0.12 then
                        v1 = false
                    elseif not (u40 < v4) then
                        v4 = v3 - u50.h0

                        if v4 > 0.5 then
                            v4 = v4 - 1
                        elseif v4 < -0.5 then
                            v4 = v4 + 1
                        end

                        v1 = false

                        if v4 >= -0.06111111111111111 then
                            v1 = v4 <= 0.025
                        end
                    else
                        v1 = false
                    end
                else
                    v1 = false
                end

                if v1
                    and not u51[string.format("%d,%d,%d", math.floor(v2.R * 255 + 0.5), math.floor(v2.G * 255 + 0.5), (math.floor(v2.B * 255 + 0.5)))] then
                    return shift(v2)
                end

                return a1
            end

            v4 = string.format("%s%.4f,%.4f,%.4f", tag, Value.R, Value.G, Value.B)
            v2 = u79[v4]

            if not v2 then
                v2 = v3(Value)

                if u80 > 4000 then
                    table.clear(u79)

                    u80 = 0
                end

                u79[v4] = v2
                u80 = u80 + 1
            end

            v1 = if v2 == Value then v2 else if not teamColour(Value) then v2 else Value
        else
            v1 = Value
        end

        if v1 ~= j.Value then
            v6 = true
        end

        v7[i] = (ColorSequenceKeypoint.new(j.Time, v1))
    end

    return v6 and ColorSequence.new(v7) or a2
end

local function mapSequence(a1, a2) -- Line: 567
    local v1 = {}

    for i, j in a1.Keypoints do
        v1[i] = (ColorSequenceKeypoint.new(j.Time, a2(j.Value)))
    end

    return ColorSequence.new(v1)
end

local function isText(a1) -- Line: 575
    return a1:IsA("TextLabel") or a1:IsA("TextButton") or a1:IsA("TextBox")
end

local function isImage(a1) -- Line: 579
    return a1:IsA("ImageLabel") or a1:IsA("ImageButton")
end

local function toneOf(a1) -- Line: 583; upvalues: u36 (val)
    local Attribute = a1:GetAttribute("tone")

    if type(Attribute) == "string" then
        return Attribute
    end

    if u36[a1.Name] then
        return "keep"
    end

    return nil
end

local function imageId(a1) -- Line: 591
    return a1:match("^rbxassetid://(%d+)") or a1:match("[%?&]id=(%d+)") or a1:match("^(%d+)$")
end

local function glyph(a1) -- Line: 595; upvalues: Images (val)
    local Image = a1.Image
    local v1 = Image:match("^rbxassetid://(%d+)")
        or Image:match("[%?&]id=(%d+)") or Image:match("^(%d+)$")
    local v2 = false

    if v1 ~= nil then
        v2 = Images.light[v1] ~= nil
    end

    return v2
end

local function shape(a1) -- Line: 600; upvalues: Images (val)
    local Image = a1.Image
    local v1 = Image:match("^rbxassetid://(%d+)")
        or Image:match("[%?&]id=(%d+)") or Image:match("^(%d+)$")
    local v2 = v1 and Images.light[v1]
    local v3 = false

    if type(v2) == "number" then
        v3 = v2 >= 0.45
    end

    return v3
end

local function solid(a1) -- Line: 606; upvalues: Images (val)
    local Image = a1.Image
    local v1 = Image:match("^rbxassetid://(%d+)")
        or Image:match("[%?&]id=(%d+)") or Image:match("^(%d+)$")
    local v2 = false

    if v1 ~= nil then
        v2 = Images.solid[v1] == true
    end

    return v2
end

local u154 = {spectrum = true, value = true, preview = true, cursor = true}

local function picker(a1) -- Line: 613; upvalues: u154 (val)
    local Parent, v1
    local Parent_2 = a1

    for i = 1, 3 do
        if not Parent_2 then
            return false
        end

        if u154[Parent_2.Name] then
            Parent = Parent_2.Parent

            while Parent do
                if Parent.Name == "colour" then
                    break
                end

                if Parent:IsA("LayerCollector") then
                    return false
                end

                Parent = Parent.Parent
            end

            v1 = false

            if Parent ~= nil then
                v1 = false

                if Parent.Parent ~= nil then
                    v1 = Parent.Parent.Name == "change"
                end
            end

            return v1
        end

        Parent_2 = Parent_2.Parent
    end

    return false
end

local function teamTinted(a1) -- Line: 634; upvalues: CollectionService (val)
    return CollectionService:HasTag(a1, "allycolor") or CollectionService:HasTag(a1, "enemycolor")
end

local function colourRow(a1) -- Line: 638
    local Parent = a1.Parent
    local v1 = false

    if Parent ~= nil then
        v1 = false

        if Parent.Name == "colors" then
            v1 = false

            if Parent.Parent ~= nil then
                v1 = Parent.Parent.Name == "opened"
            end
        end
    end

    return v1
end

local function swatch(a1) -- Line: 643; upvalues: CollectionService (val), picker (val)
    if a1.Name ~= "SkinSwatch" then
        local v1 = CollectionService:HasTag(a1, "allycolor") or CollectionService:HasTag(a1, "enemycolor")

        if not v1 then
            local v2
            local Parent = a1.Parent

            if Parent ~= nil
                and Parent.Name == "Folder"
                and Parent.Parent ~= nil
                and Parent.Parent.Name == "Colour" then
                return true
            end

            if a1:IsA("GuiButton") then
                local Parent_2 = a1.Parent
                v2 = false

                if Parent_2 ~= nil then
                    v2 = false

                    if Parent_2.Name == "colors" then
                        v2 = false

                        if Parent_2.Parent ~= nil then
                            v2 = Parent_2.Parent.Name == "opened"
                        end
                    end
                end

                if v2 then
                    return true
                end
            end

            v2 = a1:IsA("ImageLabel") or a1:IsA("ImageButton")

            if v2 and Parent ~= nil then
                local Parent_3 = Parent.Parent
                v2 = false

                if Parent_3 ~= nil then
                    v2 = false

                    if Parent_3.Name == "colors" then
                        v2 = false

                        if Parent_3.Parent ~= nil then
                            v2 = Parent_3.Parent.Name == "opened"
                        end
                    end
                end

                if v2 then
                    return true
                end
            end

            return (picker(a1))
        end
    end

    return true
end

local function colouredGradient(a1) -- Line: 660
    local Value, v1, v2

    for i, j in a1:GetChildren() do
        if j:IsA("UIGradient") and j.Enabled then
            v1 = nil
            v2 = nil

            for k, n in j.Color.Keypoints, v1, v2 do
                Value = n.Value

                if not ((math.max(Value.R, Value.G, Value.B))
                    - math.min(Value.R, Value.G, Value.B)
                    < 0.12) then
                    return true
                end
            end
        end
    end

    return false
end

local function pictureBacked(a1) -- Line: 673; upvalues: Images (val)
    local AbsoluteSize, AbsoluteSize_2, Image, v1, v2, v3, v4

    for i, j in a1:GetChildren() do
        v2 = j:IsA("ImageLabel") or j:IsA("ImageButton")

        if v2
            and j.Visible
            and j.Image ~= ""
            and 0.2 <= j.ImageTransparency
            and j.ImageTransparency < 0.9 then
            Image = j.Image
            v3 = Image:match("^rbxassetid://(%d+)")
                or Image:match("[%?&]id=(%d+)") or Image:match("^(%d+)$")
            v2 = false

            if v3 ~= nil then
                v2 = Images.light[v3] ~= nil
            end

            if not v2 then
                AbsoluteSize = j.AbsoluteSize
                AbsoluteSize_2 = v1.AbsoluteSize
                v4 = if not (0 < AbsoluteSize.X)
                    or not (0 < AbsoluteSize.Y)
                        or not (0 < AbsoluteSize_2.X) or not (0 < AbsoluteSize_2.Y) then
                    j.Size.X.Scale * j.Size.Y.Scale
                else
                    AbsoluteSize.X * AbsoluteSize.Y
                        / (AbsoluteSize_2.X * AbsoluteSize_2.Y)

                if v4 >= 0.8 then
                    return true
                end
            end
        end
    end

    return false
end

local function scope(a1)
    -- Line: 691
    -- upvalues: u97 (val), u49 (val), u35 (val), u33 (ref), u36 (val), u38 (val), u34 (val)
    local Attribute, v1, v2
    local memo = u97.memo
    local Parent = a1
    local v3 = nil
    local v4 = true
    local v5 = true
    local v6 = false
    local v7 = a1

    while Parent do
        if Parent:IsA("LayerCollector") then
            v6 = Parent == v7

            if Parent.Parent == u49.gui then
                if u35[Parent.Name] == true then
                    v5 = false
                end

                if v4 then
                    v1 = Parent:IsA("ScreenGui") and u33[Parent.Name]

                    if type(v1) == "string" then
                        v2 = false

                        if v3 ~= nil then
                            v2 = v3.Name == v1
                        end

                        v4 = v2
                    elseif type(v1) ~= "table" then
                        v4 = v1 == true
                    else
                        v2 = false

                        if v3 ~= nil then
                            v2 = v1[v3.Name] == true
                        end

                        v4 = v2
                    end
                end
            else
                v4 = false
                v5 = false
            end
        elseif Parent == v7 then
            if Parent:IsA("Model") or Parent:IsA("BasePart") then
                v4 = false
                v5 = false
            else
                Attribute = Parent:GetAttribute("tone")
                v1 = if type(Attribute) ~= "string" then
                    if not u36[Parent.Name] then nil else "keep"
                else
                    Attribute

                if v1 == "skip" then
                    v4 = false
                    v5 = false
                elseif not u38.skipped(Parent) then
                    if u34[Parent.Name] then
                        v4 = false
                    end

                    v1 = u35[Parent.Name]

                    if v1 == true then
                        v5 = false
                    elseif not v1 or not Parent.Parent then
                        if Parent:GetAttribute("theme") == false then
                            v5 = false
                        end
                    elseif v1[Parent.Parent.Name] or Parent:GetAttribute("theme") == false then
                        v5 = false
                    end

                    if v4 or v5 then
                        v3 = Parent
                        Parent = Parent.Parent
                        continue
                    end
                else
                    v4 = false
                    v5 = false
                end
            end
        elseif not Parent:IsA("ViewportFrame") then
            v1 = memo and memo[Parent]

            if v1 then
                v4 = v4 and v1 % 2 == 1
                v5 = v5 and v1 >= 2
            elseif Parent:IsA("Model") or Parent:IsA("BasePart") then
                v4 = false
                v5 = false
            else
                Attribute = Parent:GetAttribute("tone")
                v1 = if type(Attribute) ~= "string" then
                    if not u36[Parent.Name] then nil else "keep"
                else
                    Attribute

                if v1 == "skip" then
                    v4 = false
                    v5 = false
                elseif not u38.skipped(Parent) then
                    if u34[Parent.Name] then
                        v4 = false
                    end

                    v1 = u35[Parent.Name]

                    if v1 == true then
                        v5 = false
                    elseif not v1 or not Parent.Parent then
                        if Parent:GetAttribute("theme") == false then
                            v5 = false
                        end
                    elseif v1[Parent.Parent.Name] or Parent:GetAttribute("theme") == false then
                        v5 = false
                    end

                    if v4 or v5 then
                        v3 = Parent
                        Parent = Parent.Parent
                        continue
                    end
                else
                    v4 = false
                    v5 = false
                end
            end
        else
            v4 = false
            v5 = false
        end

        if memo and not v6 then
            memo[v7] = if not v7:IsA("ViewportFrame") then
                (if not v4 then 0 else 1) + (if not v5 then 0 else 2)
            else
                0
        end

        return v4, v5
    end

    if memo and not v6 then
        memo[v7] = if not v7:IsA("ViewportFrame") then 0 else 0
    end

    return v4, v5
end

local function roleOf(a1, a2)
    -- Line: 758
    -- upvalues: u36 (val), swatch (val), CollectionService (val), u38 (val), picker (val)
    local v1, v2
    local Attribute = a1:GetAttribute("tone")

    if (if type(Attribute) ~= "string" then
        if not u36[a1.Name] then nil else "keep"
    else
        Attribute)
        == "keep" then
        return nil
    end

    if not a1:IsA("GuiObject") then
        if a1:IsA("UIStroke") then
            if a2 == "Color" and not picker(a1) then
                return "uistroke"
            end

            return nil
        end

        if a1:IsA("UIGradient") then
            if a2 == "Transparency" then
                return "veilfade"
            end

            if a2 == "Color" then
                return "gradient"
            end

            return nil
        end

        if a1.ClassName == "UIShadow" then
            if a2 == "Transparency" then
                return "shadow"
            end

            if a2 == "Color" then
                return "glow"
            end

            return nil
        end

        if a1.ClassName == "Path2D" then
            if a2 == "Color3" then
                return "path"
            end

            return nil
        end

        return nil
    end

    if v1 == "shade" then
        if a2 == "BackgroundTransparency" then
            return "shade"
        end

        return nil
    end

    if a2 == "BackgroundColor3" then
        if not swatch(a1) then
            return "surface"
        end

        return nil
    end

    if a2 == "BorderColor3" then
        return "edge"
    end

    if a2 == "TextColor3" then
        v2 = a1:IsA("TextLabel") or a1:IsA("TextButton") or a1:IsA("TextBox")

        if v2 then
            v2 = CollectionService:HasTag(a1, "allycolor") or CollectionService:HasTag(a1, "enemycolor")

            if not v2 then
                return "text"
            end
        end

        return nil
    end

    if a2 == "PlaceholderColor3" then
        v2 = a1:IsA("TextLabel") or a1:IsA("TextButton") or a1:IsA("TextBox")

        if v2 then
            return "text"
        end

        return nil
    end

    if a2 == "TextStrokeColor3" then
        v2 = a1:IsA("TextLabel") or a1:IsA("TextButton") or a1:IsA("TextBox")

        if v2 then
            return "stroke"
        end

        return nil
    end

    if a2 == "Text" then
        if not a1:IsA("TextLabel") and not a1:IsA("TextButton") then
            return nil
        end

        if a1.RichText then
            return "rich"
        end

        return nil
    end

    if a2 == "ImageColor3" then
        if a1:IsA("ViewportFrame") then
            return "silhouette"
        end

        v2 = a1:IsA("ImageLabel") or a1:IsA("ImageButton")

        if v2 and not swatch(a1) then
            return "image"
        end

        return nil
    end

    if a2 == "ScrollBarImageColor3" then
        if a1:IsA("ScrollingFrame") then
            return "scroll"
        end

        return nil
    end

    if a2 ~= "BackgroundTransparency" then
        return nil
    end

    if u38.solid(a1) then
        return "solid"
    end

    return "veil"
end

local function propsOf(a1) -- Line: 808; upvalues: u36 (val), u38 (val)
    local v1
    local Attribute = a1:GetAttribute("tone")

    if (if type(Attribute) ~= "string" then
        if not u36[a1.Name] then nil else "keep"
    else
        Attribute)
        == "keep" then
        return nil
    end

    if not a1:IsA("GuiObject") then
        if a1:IsA("UIGradient") then
            local Parent = a1.Parent

            if Parent and Parent:IsA("GuiObject") and Parent.BackgroundTransparency < 0.95 then
                local BackgroundColor3_2 = Parent.BackgroundColor3

                if (math.max(BackgroundColor3_2.R, BackgroundColor3_2.G, BackgroundColor3_2.B))
                    - math.min(BackgroundColor3_2.R, BackgroundColor3_2.G, BackgroundColor3_2.B)
                    < 0.12 then
                    return {"Color", "Transparency"}
                end
            end

            return {"Color"}
        end

        if a1:IsA("UIStroke") then
            return {"Color"}
        end

        if a1.ClassName == "UIShadow" then
            return {"Transparency", "Color"}
        end

        if a1.ClassName == "Path2D" then
            return {"Color3"}
        end

        return nil
    end

    if v1 == "shade" then
        return {"BackgroundTransparency"}
    end

    local v2 = {"BackgroundColor3"}

    if 0 < a1.BorderSizePixel then
        table.insert(v2, "BorderColor3")
    end

    local v3 = a1:IsA("TextLabel") or a1:IsA("TextButton") or a1:IsA("TextBox")

    if not v3 then
        v3 = a1:IsA("ImageLabel") or a1:IsA("ImageButton")

        if v3 or a1:IsA("ViewportFrame") then
            table.insert(v2, "ImageColor3")
        end
    else
        table.insert(v2, "TextColor3")

        if a1.TextStrokeTransparency < 1 then
            table.insert(v2, "TextStrokeColor3")
        end

        if a1:IsA("TextBox") then
            table.insert(v2, "PlaceholderColor3")
        elseif a1.RichText then
            table.insert(v2, "Text")
        end
    end

    if a1:IsA("ScrollingFrame") then
        table.insert(v2, "ScrollBarImageColor3")
    end

    local BackgroundTransparency = a1.BackgroundTransparency

    if not (BackgroundTransparency >= 0.05) then
        if u38.solid(a1) then
            table.insert(v2, "BackgroundTransparency")
        end
    elseif BackgroundTransparency <= 0.6 then
        local BackgroundColor3 = a1.BackgroundColor3

        if (math.max(BackgroundColor3.R, BackgroundColor3.G, BackgroundColor3.B))
                - math.min(BackgroundColor3.R, BackgroundColor3.G, BackgroundColor3.B)
                < 0.12
            or u38.solid(a1) then
            table.insert(v2, "BackgroundTransparency")
        end
    elseif u38.solid(a1) then
        table.insert(v2, "BackgroundTransparency")
    end

    return v2
end

local function gradientOf(a1) -- Line: 858
    for i, j in a1:GetChildren() do
        if j:IsA("UIGradient") and j.Enabled then
            return j
        end
    end

    return nil
end

local function opacity(a1) -- Line: 867; upvalues: gradientOf (val)
    local v1 = gradientOf(a1)

    if not v1 then
        return 1
    end

    local Keypoints = v1.Transparency.Keypoints
    v1 = 0
    local v2 = #Keypoints

    for i = 2, v2 do
        v1 = v1
            + (Keypoints[i].Time - Keypoints[i - 1].Time)
                * (2 - Keypoints[i].Value - Keypoints[i - 1].Value)
                / 2
    end

    return v1
end

local function blend(a1, a2) -- Line: 880; upvalues: gradientOf (val)
    local Value, Value_2
    local v1 = gradientOf(a1)

    if not v1 then
        return a2
    end

    local Keypoints = v1.Color.Keypoints
    local v2 = 0
    local v3 = 0
    local v4 = 0
    local v5 = #Keypoints

    for i = 2, v5 do
        v1 = (Keypoints[i].Time - Keypoints[i - 1].Time) / 2
        Value = Keypoints[i - 1].Value
        Value_2 = Keypoints[i].Value
        v2 = v2 + v1 * (Value.R + Value_2.R)
        v3 = v3 + v1 * (Value.G + Value_2.G)
        v4 = v4 + v1 * (Value.B + Value_2.B)
    end

    return Color3.new(a2.R * v2, a2.G * v3, a2.B * v4)
end

local function thin(a1) -- Line: 897
    local AbsoluteSize = a1.AbsoluteSize
    local v1 = false

    if 0 < AbsoluteSize.X then
        v1 = false

        if 0 < AbsoluteSize.Y then
            v1 = (math.min(AbsoluteSize.X, AbsoluteSize.Y)) <= 4
        end
    end

    return v1
end

local function covers(a1, a2) -- Line: 902
    if a1 ~= a2 and a2:IsA("GuiObject") then
        local AbsoluteSize = a1.AbsoluteSize
        local AbsoluteSize_2 = a2.AbsoluteSize
        local v1 = AbsoluteSize.X * AbsoluteSize.Y

        return 0.5 * AbsoluteSize_2.X * AbsoluteSize_2.Y <= v1
    end

    return true
end

local function spans(a1) -- Line: 910
    local v1 = 1
    local v2 = 1
    local Parent = a1

    while Parent do
        if not Parent:IsA("GuiObject") then
            break
        end

        v1 = v1 * Parent.Size.X.Scale
        v2 = v2 * Parent.Size.Y.Scale
        Parent = Parent.Parent
    end

    if not Parent or not Parent:IsA("LayerCollector") then
        v1 = 0
        v2 = 0
    end

    local CurrentCamera = workspace.CurrentCamera

    if CurrentCamera then
        local ViewportSize = CurrentCamera.ViewportSize
        local AbsoluteSize = a1.AbsoluteSize

        if 0 < ViewportSize.X and 0 < ViewportSize.Y then
            v1 = math.max(v1, AbsoluteSize.X / ViewportSize.X)
            v2 = math.max(v2, AbsoluteSize.Y / ViewportSize.Y)
        end
    end

    return v1, v2
end

local function dim(a1, a2) -- Line: 933; upvalues: spans (val), gradientOf (val)
    local v1 = math.max(a2.R, a2.G, a2.B)

    if not (v1 > 0.13) then
        local v2 = (math.max(a2.R, a2.G, a2.B))
            - math.min(a2.R, a2.G, a2.B)
            < 0.12

        if v2 then
            local v3
            v2, v3 = spans(a1)

            if not (0.8 <= v2 * v3) then
                if not (v2 < 0.6)
                    and not (v3 < 0.15)
                    and string.find(string.lower(a1.Name), "focus", 1, true) then
                    v3 = gradientOf(a1)

                    if v3 then
                        for k, n in v3.Transparency.Keypoints do
                            if 0.9 <= n.Value then
                                return true
                            end
                        end
                    end

                    return false
                end

                return false
            end

            local BackgroundTransparency = a1.BackgroundTransparency

            if v1 <= 0.03 then
                return true
            end

            if BackgroundTransparency >= 0.14 and BackgroundTransparency < 0.95 then
                return true
            end

            if not (v2 < 0.6)
                and not (v3 < 0.15)
                and string.find(string.lower(a1.Name), "focus", 1, true) then
                v3 = gradientOf(a1)

                if v3 then
                    for i, j in v3.Transparency.Keypoints do
                        if 0.9 <= j.Value then
                            return true
                        end
                    end
                end

                return false
            end

            return false
        end
    end

    return false
end

local function surfaceKind(a1, a2, a3)
    -- Line: 959
    -- upvalues: u36 (val), opacity (val), swatch (val), colouredGradient (val), pictureBacked (val), dim (val)
    -- upvalues: Images (val)
    if a1:IsA("ViewportFrame") and 0.65 <= a1.BackgroundTransparency then
        return nil
    end

    if a1.BackgroundTransparency < 0.65 then
        local Attribute = a1:GetAttribute("tone")

        if (if type(Attribute) ~= "string" then
                if not u36[a1.Name] then nil else "keep"
            else
                Attribute)
                ~= "shade"
            and 0.35 < (1 - a1.BackgroundTransparency) * opacity(a1) then
            if not swatch(a1) then
                local Attribute_2 = a1:GetAttribute("tone")

                if (if type(Attribute_2) ~= "string" then
                        if not u36[a1.Name] then nil else "keep"
                    else
                        Attribute_2)
                        ~= "keep"
                    and not colouredGradient(a1)
                    and not pictureBacked(a1)
                    and not dim(a1, a1.BackgroundColor3) then
                    local BackgroundColor3 = a1.BackgroundColor3

                    if (math.max(BackgroundColor3.R, BackgroundColor3.G, BackgroundColor3.B))
                        - math.min(BackgroundColor3.R, BackgroundColor3.G, BackgroundColor3.B)
                        < 0.12 then
                        return "inverted"
                    end

                    return "kept"
                end
            end

            return "kept"
        end
    end

    if a1 ~= a2 then
        local v1 = a1:IsA("ImageLabel") or a1:IsA("ImageButton")

        if v1 and a1.Image ~= "" and a1.ImageTransparency < 0.65 then
            v1 = (1 - a1.ImageTransparency) * opacity(a1)

            if v1 > 0.35 then
                if a3 then
                    if a1 == a2 then
                        v1 = true
                    elseif a2:IsA("GuiObject") then
                        local AbsoluteSize = a1.AbsoluteSize
                        local AbsoluteSize_2 = a2.AbsoluteSize
                        local v2 = AbsoluteSize.X * AbsoluteSize.Y
                        v1 = 0.5 * AbsoluteSize_2.X * AbsoluteSize_2.Y <= v2
                    else
                        v1 = true
                    end

                    if not v1 then
                        return nil
                    end
                end

                local Image = a1.Image
                local v3 = Image:match("^rbxassetid://(%d+)")
                    or Image:match("[%?&]id=(%d+)") or Image:match("^(%d+)$")
                local v4 = v3 and Images.light[v3]
                v1 = false

                if type(v4) == "number" then
                    v1 = v4 >= 0.45
                end

                if v1 then
                    local ImageColor3 = a1.ImageColor3

                    if (math.max(ImageColor3.R, ImageColor3.G, ImageColor3.B))
                        - math.min(ImageColor3.R, ImageColor3.G, ImageColor3.B)
                        < 0.12 then
                        return "inverted"
                    end

                    return "kept"
                end

                local Image_2 = a1.Image
                v3 = Image_2:match("^rbxassetid://(%d+)")
                    or Image_2:match("[%?&]id=(%d+)") or Image_2:match("^(%d+)$")
                v1 = false

                if v3 ~= nil then
                    v1 = Images.solid[v3] == true
                end

                if v1 then
                    return "kept"
                end
            end
        end
    end

    return nil
end

local u172 = {"UIListLayout", "UIGridLayout", "UITableLayout", "UIPageLayout"}

local function laidOut(a1) -- Line: 981; upvalues: u172 (val)
    for i, j in u172 do
        if a1:FindFirstChildOfClass(j) then
            return true
        end
    end

    return false
end

local function overlaps(a1, a2) -- Line: 990
    if 0.9 <= a1.Size.X.Scale and 0.9 <= a1.Size.Y.Scale then
        return true
    end

    local AbsoluteSize = a1.AbsoluteSize
    local AbsoluteSize_2 = a2.AbsoluteSize

    if not (AbsoluteSize_2.X <= 0)
        and not (AbsoluteSize_2.Y <= 0)
        and not (AbsoluteSize.X <= 0)
        and not (AbsoluteSize.Y <= 0) then
        local AbsolutePosition = a1.AbsolutePosition
        local AbsolutePosition_2 = a2.AbsolutePosition
        local v1 = (math.max(0, (math.min(AbsolutePosition.X + AbsoluteSize.X, AbsolutePosition_2.X + AbsoluteSize_2.X)) - (math.max(AbsolutePosition.X, AbsolutePosition_2.X))))
            * (math.max(0, (math.min(AbsolutePosition.Y + AbsoluteSize.Y, AbsolutePosition_2.Y + AbsoluteSize_2.Y)) - (math.max(AbsolutePosition.Y, AbsolutePosition_2.Y))))

        return 0.6 * AbsoluteSize_2.X * AbsoluteSize_2.Y <= v1
    end

    return false
end

local function layerBehind(a1, a2) -- Line: 1004; upvalues: u172 (val), overlaps (val), surfaceKind (val)
    local Parent = a1.Parent

    if Parent then
        local Children, ZIndex, v1, v2, v3, v4, v5, v6, v7, v8
        local v9 = u172
        local v10 = nil
        local v11 = nil

        for i, j in v9, v10, v11 do
            if Parent:FindFirstChildOfClass(j) then
                if true then
                    return nil, nil
                end

                v7 = nil
                v9 = nil
                v10 = nil
                v11 = nil
                v8 = nil
                Children = Parent:GetChildren()

                for k, n in Children do
                    if n == a1 then
                        v8 = k
                        break
                    end
                end

                v3 = nil
                v4 = nil
                v1, v2 = a1, a2

                for m, i5 in Children, v3, v4 do
                    if i5 ~= v1 and i5:IsA("GuiObject") and i5.Visible then
                        ZIndex = i5.ZIndex
                        v5 = true

                        if not (ZIndex < v1.ZIndex) then
                            v5 = false

                            if ZIndex == v1.ZIndex then
                                v5 = false

                                if v8 ~= nil then
                                    v5 = m < v8
                                end
                            end
                        end

                        if v5 and overlaps(i5, v1) then
                            v6 = surfaceKind(i5, v2, false)

                            if v6 then
                                if not v7 or v10 < ZIndex or ZIndex == v10 and v11 < m then
                                    v7 = i5
                                    v9 = v6
                                    v10 = ZIndex
                                    v11 = m
                                end
                            end
                        end
                    end
                end

                return v9, v7
            end
        end

        v7 = false

        if not v7 then
            v7 = nil
            v9 = nil
            v10 = nil
            v11 = nil
            v8 = nil
            Children = Parent:GetChildren()

            for i6, i7 in Children do
                if i7 == a1 then
                    v8 = i6
                    break
                end
            end

            v3 = nil
            v4 = nil
            v1, v2 = a1, a2

            for i8, i9 in Children, v3, v4 do
                if i9 ~= v1 and i9:IsA("GuiObject") and i9.Visible then
                    ZIndex = i9.ZIndex
                    v5 = true

                    if not (ZIndex < v1.ZIndex) then
                        v5 = false

                        if ZIndex == v1.ZIndex then
                            v5 = false

                            if v8 ~= nil then
                                v5 = i8 < v8
                            end
                        end
                    end

                    if v5 and overlaps(i9, v1) then
                        v6 = surfaceKind(i9, v2, false)

                        if v6 then
                            if not v7 or v10 < ZIndex or ZIndex == v10 and v11 < i8 then
                                v7 = i9
                                v9 = v6
                                v10 = ZIndex
                                v11 = i8
                            end
                        end
                    end
                end
            end

            return v9, v7
        end
    end

    return nil, nil
end

local function shown(a1) -- Line: 1033
    local Parent = a1

    while Parent do
        if Parent:IsA("LayerCollector") then
            break
        end

        if Parent:IsA("GuiObject") and not Parent.Visible then
            return false
        end

        Parent = Parent.Parent
    end

    local Enabled = false

    if Parent ~= nil then
        Enabled = Parent.Enabled
    end

    return Enabled
end

local function beneath(a1, a2) -- Line: 1044; upvalues: u49 (val), shown (val), surfaceKind (val), scope (val)
    local AbsoluteSize = a1.AbsoluteSize

    if not (AbsoluteSize.X <= 0) and not (AbsoluteSize.Y <= 0) and u49.gui then
        local v1
        local v2 = a1.AbsolutePosition + AbsoluteSize / 2
        local v3 = false

        for i, j in u49.gui:GetGuiObjectsAtPosition(v2.X, v2.Y) do
            if j == a1 then
                v3 = true
            elseif v3 and not j:IsDescendantOf(a2) and shown(j) then
                v1 = surfaceKind(j, a1, false)

                if v1 then
                    if v1 == "inverted" and not scope(j) then
                        v1 = "kept"
                    end

                    return v1, j
                end
            end
        end

        return nil, nil
    end

    return nil, nil
end

local function backdropOf(a1) -- Line: 1067; upvalues: surfaceKind (val), layerBehind (val), u37 (val), beneath (val)
    local v1, v2, v3
    local Parent = a1
    local v4 = a1

    while Parent do
        if Parent:IsA("LayerCollector") then
            break
        end

        if Parent:IsA("GuiObject") then
            v1 = surfaceKind(Parent, v4, Parent ~= v4)

            if v1 then
                return v1, Parent
            end

            v2, v3 = layerBehind(Parent, v4)

            if v2 then
                return v2, v3
            end
        end

        Parent = Parent.Parent
    end

    if Parent and u37[Parent.Name] and v4:IsA("GuiObject") then
        v1, v2 = beneath(v4, Parent)

        if v1 then
            return v1, v2
        end
    end

    return "none", nil
end

local function fillOf(a1, a2) -- Line: 1091; upvalues: u36 (val), opacity (val), Images (val), blend (val)
    if a1 == "kept" and a2 then
        if a2.BackgroundTransparency < 0.65 then
            local Attribute = a2:GetAttribute("tone")

            if (if type(Attribute) ~= "string" then
                    if not u36[a2.Name] then nil else "keep"
                else
                    Attribute)
                    ~= "shade"
                and 0.35 < (1 - a2.BackgroundTransparency) * opacity(a2) then
                return blend(a2, a2.BackgroundColor3)
            end
        end

        local v1 = a2:IsA("ImageLabel") or a2:IsA("ImageButton")

        if v1 then
            local Image = a2.Image
            local v2 = Image:match("^rbxassetid://(%d+)")
                or Image:match("[%?&]id=(%d+)") or Image:match("^(%d+)$")
            local v3 = v2 and Images.light[v2]
            v1 = false

            if type(v3) == "number" then
                v1 = v3 >= 0.45
            end

            if v1 then
                return blend(a2, a2.ImageColor3)
            end
        end

        return nil
    end

    return nil
end

local function washed(a1, a2) -- Line: 1106; upvalues: u94 (val), toHsl (val), fromHsl (val), u79 (val), u80 (ref)
    if a2 and typeof(a1) == "Color3" then
        local R = a1.R
        local v1 = R <= 0.04045 and R / 12.92 or ((R + 0.055) / 1.055) ^ 2.4
        local v2 = 0.2126 * v1
        local G = a1.G
        local v3 = G <= 0.04045 and G / 12.92 or ((G + 0.055) / 1.055) ^ 2.4
        local v4 = v2 + 0.7152 * v3
        local B = a1.B
        v1 = B <= 0.04045 and B / 12.92 or ((B + 0.055) / 1.055) ^ 2.4
        local v5 = v4 + 0.0722 * v1
        local fg = u94.fg
        local R_2 = a2.R
        local v6 = R_2 <= 0.04045 and R_2 / 12.92 or ((R_2 + 0.055) / 1.055) ^ 2.4
        v3 = 0.2126 * v6
        local G_2 = a2.G
        local v7 = G_2 <= 0.04045 and G_2 / 12.92 or ((G_2 + 0.055) / 1.055) ^ 2.4
        v1 = v3 + 0.7152 * v7
        local v8 = 0.0722
        local B_2 = a2.B
        v6 = B_2 <= 0.04045 and B_2 / 12.92 or ((B_2 + 0.055) / 1.055) ^ 2.4
        local v9 = v1 + v8 * v6

        if not (v5 <= math.max(fg, v9)) then
            local R_3 = a1.R
            v8 = R_3 <= 0.04045 and R_3 / 12.92 or ((R_3 + 0.055) / 1.055) ^ 2.4
            v1 = 0.2126 * v8
            local G_3 = a1.G
            v6 = G_3 <= 0.04045 and G_3 / 12.92 or ((G_3 + 0.055) / 1.055) ^ 2.4
            v9 = v1 + 0.7152 * v6
            local B_3 = a1.B
            v8 = B_3 <= 0.04045 and B_3 / 12.92 or ((B_3 + 0.055) / 1.055) ^ 2.4
            v4 = v9 + 0.0722 * v8
            local R_4 = a2.R
            v8 = R_4 <= 0.04045 and R_4 / 12.92 or ((R_4 + 0.055) / 1.055) ^ 2.4
            v1 = 0.2126 * v8
            local G_4 = a2.G
            v6 = G_4 <= 0.04045 and G_4 / 12.92 or ((G_4 + 0.055) / 1.055) ^ 2.4
            v9 = v1 + 0.7152 * v6
            v3 = 0.0722
            local B_4 = a2.B
            v8 = B_4 <= 0.04045 and B_4 / 12.92 or ((B_4 + 0.055) / 1.055) ^ 2.4
            v2 = v9 + v3 * v8

            if v4 < v2 then
                v9 = v2
                v2 = v4
                v4 = v9
            end

            v5 = (v4 + 0.05) / (v2 + 0.05)
            v4 = false

            if v5 < 3 then
                v1 = (math.max(a1.R, a1.G, a1.B))
                    - math.min(a1.R, a1.G, a1.B)
                    < 0.12

                if not v1 then
                    function v1(a1) -- Line: 253; upvalues: u94 (upval), toHsl (upval), fromHsl (upval)
                        local B_2, G_2, R_2, v1, v2, v3, v4, v5, v6
                        local R = a1.R
                        local v7 = R <= 0.04045 and R / 12.92 or ((R + 0.055) / 1.055) ^ 2.4
                        local v8 = 0.2126 * v7
                        local G = a1.G
                        local v9 = G <= 0.04045 and G / 12.92 or ((G + 0.055) / 1.055) ^ 2.4
                        local v10 = v8 + 0.7152 * v9
                        local B = a1.B
                        v7 = B <= 0.04045 and B / 12.92 or ((B + 0.055) / 1.055) ^ 2.4

                        if v10 + 0.0722 * v7 <= u94.fg then
                            return a1
                        end

                        v1, v10, v8 = toHsl(a1)
                        v10 = math.min(v10, 0.7)
                        local v11 = 0
                        v7 = v8

                        for i = 1, 14 do
                            v8 = (v11 + v7) / 2
                            v2 = fromHsl(v1, v10, v8)
                            R_2 = v2.R
                            v5 = R_2 <= 0.04045 and R_2 / 12.92 or ((R_2 + 0.055) / 1.055) ^ 2.4
                            v4 = 0.2126 * v5
                            G_2 = v2.G
                            v6 = G_2 <= 0.04045 and G_2 / 12.92 or ((G_2 + 0.055) / 1.055) ^ 2.4
                            v3 = v4 + 0.7152 * v6
                            B_2 = v2.B
                            v5 = B_2 <= 0.04045 and B_2 / 12.92 or ((B_2 + 0.055) / 1.055) ^ 2.4

                            if not (v3 + 0.0722 * v5 <= u94.fg) then
                                v7 = v8
                            else
                                v11 = v8
                            end
                        end

                        return fromHsl(v1, v10, v11)
                    end

                    v3 = string.format("%s%.4f,%.4f,%.4f", "d", a1.R, a1.G, a1.B)
                    v9 = u79[v3]

                    if not v9 then
                        v9 = v1(a1)

                        if u80 > 4000 then
                            table.clear(u79)

                            u80 = 0
                        end

                        u79[v3] = v9
                        u80 = u80 + 1
                    end
                else
                    function v1(a1) -- Line: 246; upvalues: toHsl (upval), fromHsl (upval), u94 (upval)
                        local v1, v2, v3 = toHsl(a1)
                        return fromHsl(v1, v2, u94.lo + (u94.hi - u94.lo) * (1 - v3))
                    end

                    v3 = string.format("%s%.4f,%.4f,%.4f", "i", a1.R, a1.G, a1.B)
                    v9 = u79[v3]

                    if not v9 then
                        v8, v6, v7 = toHsl(a1)
                        v9 = fromHsl(v8, v6, u94.lo + (u94.hi - u94.lo) * (1 - v7))

                        if u80 > 4000 then
                            table.clear(u79)

                            u80 = 0
                        end

                        u79[v3] = v9
                        u80 = u80 + 1
                    end
                end

                local R_7 = v9.R
                local v10 = R_7 <= 0.04045 and R_7 / 12.92 or ((R_7 + 0.055) / 1.055) ^ 2.4
                v6 = 0.2126 * v10
                local G_7 = v9.G
                local v11 = G_7 <= 0.04045 and G_7 / 12.92 or ((G_7 + 0.055) / 1.055) ^ 2.4
                v8 = v6 + 0.7152 * v11
                local B_7 = v9.B
                v10 = B_7 <= 0.04045 and B_7 / 12.92 or ((B_7 + 0.055) / 1.055) ^ 2.4
                v1 = v8 + 0.0722 * v10
                local R_8 = a2.R
                v10 = R_8 <= 0.04045 and R_8 / 12.92 or ((R_8 + 0.055) / 1.055) ^ 2.4
                v6 = 0.2126 * v10
                local G_8 = a2.G
                v11 = G_8 <= 0.04045 and G_8 / 12.92 or ((G_8 + 0.055) / 1.055) ^ 2.4
                v8 = v6 + 0.7152 * v11
                local B_8 = a2.B
                v10 = B_8 <= 0.04045 and B_8 / 12.92 or ((B_8 + 0.055) / 1.055) ^ 2.4
                v3 = v8 + 0.0722 * v10

                if v1 < v3 then
                    v8 = v3
                    v3 = v1
                    v1 = v8
                end

                v4 = v5 < (v1 + 0.05) / (v3 + 0.05)
            end

            return v4
        end
    end

    return false
end

local function imageSurface(a1) -- Line: 1114
    if a1.ScaleType == Enum.ScaleType.Slice then
        return true
    end

    for i, j in a1:GetChildren() do
        if j:IsA("GuiObject") then
            return true
        end
    end

    local Parent = a1.Parent

    if Parent and Parent:IsA("GuiObject") then
        local AbsoluteSize = a1.AbsoluteSize
        local AbsoluteSize_2 = Parent.AbsoluteSize

        if 0 < AbsoluteSize_2.X and 0 < AbsoluteSize_2.Y then
            local v1 = AbsoluteSize.X * AbsoluteSize.Y

            if 0.6 * AbsoluteSize_2.X * AbsoluteSize_2.Y <= v1 then
                return true
            end
        end
    end

    return false
end

local function silhouette(a1) -- Line: 1133
    local Ambient = a1.Ambient

    if (math.max(Ambient.R, Ambient.G, Ambient.B))
            - math.min(Ambient.R, Ambient.G, Ambient.B)
            < 0.12
        and 0.9 <= Ambient.R then
        local Color
        local v1 = 0

        for i, j in a1:GetDescendants() do
            if j:IsA("BasePart") then
                Color = j.Color

                if (math.max(Color.R, Color.G, Color.B))
                        - math.min(Color.R, Color.G, Color.B)
                        < 0.12
                    and 0.9 <= Color.R then
                    v1 = v1 + 1

                    if v1 >= 24 then
                        break
                    end

                    continue
                end

                return false
            end
        end

        return v1 > 0
    end

    return false
end

local function textGradient(a1, a2) -- Line: 1154
    local Parent = a1.Parent

    if Parent then
        local v1 = Parent:IsA("TextLabel") or Parent:IsA("TextButton") or Parent:IsA("TextBox")

        if v1 and Parent.Text ~= "" and 0.95 <= Parent.BackgroundTransparency then
            local Value
            local v2 = nil
            local v3 = nil

            for i, j in a2.Keypoints, v2, v3 do
                Value = j.Value

                if not ((math.max(Value.R, Value.G, Value.B))
                    - math.min(Value.R, Value.G, Value.B)
                    < 0.12) then
                    return true
                end
            end

            return false
        end
    end

    return false
end

local function veiled(a1)
    -- Line: 1167
    -- upvalues: u36 (val), source (val), dim (val), swatch (val), colouredGradient (val), pictureBacked (val)
    if a1:IsA("GuiObject") then
        local Attribute = a1:GetAttribute("tone")
        local v1 = if type(Attribute) ~= "string" then
            if not u36[a1.Name] then nil else "keep"
        else
            Attribute

        if v1 == nil then
            v1 = source(a1.BackgroundColor3, "surface")

            if (math.max(v1.R, v1.G, v1.B))
                    - math.min(v1.R, v1.G, v1.B)
                    < 0.12
                and not dim(a1, v1)
                and not swatch(a1)
                and not colouredGradient(a1)
                and not pictureBacked(a1) then
                local Parent_2, v2
                local Parent = a1.Parent

                while Parent do
                    if not Parent:IsA("GuiObject") then
                        break
                    end

                    if Parent.BackgroundTransparency < 0.65
                        and dim(Parent, Parent.BackgroundColor3) then
                        return true
                    end

                    Parent_2 = Parent.Parent

                    if Parent_2 then
                        v2 = false

                        for i, j in Parent_2:GetChildren() do
                            if j == Parent then
                                v2 = true
                            elseif j:IsA("GuiObject") and j.Visible and j.BackgroundTransparency < 0.65 then
                                if not (j.ZIndex < Parent.ZIndex) then
                                    if j.ZIndex == Parent.ZIndex
                                        and not v2
                                        and dim(j, j.BackgroundColor3) then
                                        return true
                                    end

                                    continue
                                end

                                if dim(j, j.BackgroundColor3) then
                                    return true
                                end
                            end
                        end
                    end

                    Parent = Parent_2
                end

                return false
            end

            return false
        end
    end

    return false
end

local function lightValue(a1, a2, a3)
    -- Line: 1198
    -- upvalues: dim (val), colouredGradient (val), pictureBacked (val), u94 (val), toHsl (val), fromHsl (val)
    -- upvalues: u79 (val), u80 (ref), backdropOf (val), washed (val), fillOf (val), source (val), silhouette (val)
    -- upvalues: mapTags (val), fg (val), Images (val), imageSurface (val), u38 (val), textGradient (val)
    -- upvalues: mapSequence (val), soften (val), veiled (val)
    local v1, v2, v3, v4, v5, v6

    if a2 == "surface" then
        if typeof(a3) == "Color3"
            and not dim(a1, a3)
            and not colouredGradient(a1)
            and not pictureBacked(a1) then
            v1 = (math.max(a3.R, a3.G, a3.B))
                - math.min(a3.R, a3.G, a3.B)
                < 0.12

            if v1 then
                function v2(a1) -- Line: 246; upvalues: toHsl (upval), fromHsl (upval), u94 (upval)
                    local v1, v2, v3 = toHsl(a1)
                    return fromHsl(v1, v2, u94.lo + (u94.hi - u94.lo) * (1 - v3))
                end

                v3 = string.format("%s%.4f,%.4f,%.4f", "i", a3.R, a3.G, a3.B)
                v1 = u79[v3]

                if v1 then
                    return v1
                end

                v4, v5, v6 = toHsl(a3)
                v1 = fromHsl(v4, v5, u94.lo + (u94.hi - u94.lo) * (1 - v6))

                if u80 > 4000 then
                    table.clear(u79)

                    u80 = 0
                end

                u79[v3] = v1
                u80 = u80 + 1

                return v1
            end

            local AbsoluteSize = a1.AbsoluteSize
            v2 = false

            if 0 < AbsoluteSize.X then
                v2 = false

                if 0 < AbsoluteSize.Y then
                    v2 = (math.min(AbsoluteSize.X, AbsoluteSize.Y)) <= 4
                end
            end

            if not v2 then
                v1 = a3
            else
                function v2(a1) -- Line: 253; upvalues: u94 (upval), toHsl (upval), fromHsl (upval)
                    local B_2, G_2, R_2, v1, v2, v3, v4, v5, v6
                    local R = a1.R
                    local v7 = R <= 0.04045 and R / 12.92 or ((R + 0.055) / 1.055) ^ 2.4
                    local v8 = 0.2126 * v7
                    local G = a1.G
                    local v9 = G <= 0.04045 and G / 12.92 or ((G + 0.055) / 1.055) ^ 2.4
                    local v10 = v8 + 0.7152 * v9
                    local B = a1.B
                    v7 = B <= 0.04045 and B / 12.92 or ((B + 0.055) / 1.055) ^ 2.4

                    if v10 + 0.0722 * v7 <= u94.fg then
                        return a1
                    end

                    v1, v10, v8 = toHsl(a1)
                    v10 = math.min(v10, 0.7)
                    local v11 = 0
                    v7 = v8

                    for i = 1, 14 do
                        v8 = (v11 + v7) / 2
                        v2 = fromHsl(v1, v10, v8)
                        R_2 = v2.R
                        v5 = R_2 <= 0.04045 and R_2 / 12.92 or ((R_2 + 0.055) / 1.055) ^ 2.4
                        v4 = 0.2126 * v5
                        G_2 = v2.G
                        v6 = G_2 <= 0.04045 and G_2 / 12.92 or ((G_2 + 0.055) / 1.055) ^ 2.4
                        v3 = v4 + 0.7152 * v6
                        B_2 = v2.B
                        v5 = B_2 <= 0.04045 and B_2 / 12.92 or ((B_2 + 0.055) / 1.055) ^ 2.4

                        if not (v3 + 0.0722 * v5 <= u94.fg) then
                            v7 = v8
                        else
                            v11 = v8
                        end
                    end

                    return fromHsl(v1, v10, v11)
                end

                v3 = string.format("%s%.4f,%.4f,%.4f", "d", a3.R, a3.G, a3.B)
                v1 = u79[v3]

                if not v1 then
                    v1 = v2(a3)

                    if u80 > 4000 then
                        table.clear(u79)

                        u80 = 0
                    end

                    u79[v3] = v1
                    u80 = u80 + 1
                end

                if not v1 then
                    v1 = a3
                end
            end

            return v1
        end

        return a3
    end

    if a2 ~= "edge" and a2 ~= "scroll" then
        local v7, v8

        if a2 == "text" then
            if colouredGradient(a1) then
                return a3
            end

            v1, v2 = backdropOf(a1)

            if v1 == "inverted" then
                v4 = (math.max(a3.R, a3.G, a3.B))
                    - math.min(a3.R, a3.G, a3.B)
                    < 0.12

                if not v4 then
                    function v4(a1) -- Line: 253; upvalues: u94 (upval), toHsl (upval), fromHsl (upval)
                        local B_2, G_2, R_2, v1, v2, v3, v4, v5, v6
                        local R = a1.R
                        local v7 = R <= 0.04045 and R / 12.92 or ((R + 0.055) / 1.055) ^ 2.4
                        local v8 = 0.2126 * v7
                        local G = a1.G
                        local v9 = G <= 0.04045 and G / 12.92 or ((G + 0.055) / 1.055) ^ 2.4
                        local v10 = v8 + 0.7152 * v9
                        local B = a1.B
                        v7 = B <= 0.04045 and B / 12.92 or ((B + 0.055) / 1.055) ^ 2.4

                        if v10 + 0.0722 * v7 <= u94.fg then
                            return a1
                        end

                        v1, v10, v8 = toHsl(a1)
                        v10 = math.min(v10, 0.7)
                        local v11 = 0
                        v7 = v8

                        for i = 1, 14 do
                            v8 = (v11 + v7) / 2
                            v2 = fromHsl(v1, v10, v8)
                            R_2 = v2.R
                            v5 = R_2 <= 0.04045 and R_2 / 12.92 or ((R_2 + 0.055) / 1.055) ^ 2.4
                            v4 = 0.2126 * v5
                            G_2 = v2.G
                            v6 = G_2 <= 0.04045 and G_2 / 12.92 or ((G_2 + 0.055) / 1.055) ^ 2.4
                            v3 = v4 + 0.7152 * v6
                            B_2 = v2.B
                            v5 = B_2 <= 0.04045 and B_2 / 12.92 or ((B_2 + 0.055) / 1.055) ^ 2.4

                            if not (v3 + 0.0722 * v5 <= u94.fg) then
                                v7 = v8
                            else
                                v11 = v8
                            end
                        end

                        return fromHsl(v1, v10, v11)
                    end

                    v5 = string.format("%s%.4f,%.4f,%.4f", "d", a3.R, a3.G, a3.B)
                    v3 = u79[v5]

                    if v3 then
                        return v3
                    end

                    v3 = v4(a3)

                    if u80 > 4000 then
                        table.clear(u79)

                        u80 = 0
                    end

                    u79[v5] = v3
                    u80 = u80 + 1

                    return v3
                end

                function v4(a1) -- Line: 246; upvalues: toHsl (upval), fromHsl (upval), u94 (upval)
                    local v1, v2, v3 = toHsl(a1)
                    return fromHsl(v1, v2, u94.lo + (u94.hi - u94.lo) * (1 - v3))
                end

                v5 = string.format("%s%.4f,%.4f,%.4f", "i", a3.R, a3.G, a3.B)
                v3 = u79[v5]

                if v3 then
                    return v3
                end

                v6, v8, v7 = toHsl(a3)
                v3 = fromHsl(v6, v8, u94.lo + (u94.hi - u94.lo) * (1 - v7))

                if u80 > 4000 then
                    table.clear(u79)

                    u80 = 0
                end

                u79[v5] = v3
                u80 = u80 + 1

                return v3
            end

            if not washed(a3, fillOf(v1, v2)) then
                v3 = a3
            else
                v4 = (math.max(a3.R, a3.G, a3.B))
                    - math.min(a3.R, a3.G, a3.B)
                    < 0.12

                if not v4 then
                    function v4(a1) -- Line: 253; upvalues: u94 (upval), toHsl (upval), fromHsl (upval)
                        local B_2, G_2, R_2, v1, v2, v3, v4, v5, v6
                        local R = a1.R
                        local v7 = R <= 0.04045 and R / 12.92 or ((R + 0.055) / 1.055) ^ 2.4
                        local v8 = 0.2126 * v7
                        local G = a1.G
                        local v9 = G <= 0.04045 and G / 12.92 or ((G + 0.055) / 1.055) ^ 2.4
                        local v10 = v8 + 0.7152 * v9
                        local B = a1.B
                        v7 = B <= 0.04045 and B / 12.92 or ((B + 0.055) / 1.055) ^ 2.4

                        if v10 + 0.0722 * v7 <= u94.fg then
                            return a1
                        end

                        v1, v10, v8 = toHsl(a1)
                        v10 = math.min(v10, 0.7)
                        local v11 = 0
                        v7 = v8

                        for i = 1, 14 do
                            v8 = (v11 + v7) / 2
                            v2 = fromHsl(v1, v10, v8)
                            R_2 = v2.R
                            v5 = R_2 <= 0.04045 and R_2 / 12.92 or ((R_2 + 0.055) / 1.055) ^ 2.4
                            v4 = 0.2126 * v5
                            G_2 = v2.G
                            v6 = G_2 <= 0.04045 and G_2 / 12.92 or ((G_2 + 0.055) / 1.055) ^ 2.4
                            v3 = v4 + 0.7152 * v6
                            B_2 = v2.B
                            v5 = B_2 <= 0.04045 and B_2 / 12.92 or ((B_2 + 0.055) / 1.055) ^ 2.4

                            if not (v3 + 0.0722 * v5 <= u94.fg) then
                                v7 = v8
                            else
                                v11 = v8
                            end
                        end

                        return fromHsl(v1, v10, v11)
                    end

                    v5 = string.format("%s%.4f,%.4f,%.4f", "d", a3.R, a3.G, a3.B)
                    v3 = u79[v5]

                    if not v3 then
                        v3 = v4(a3)

                        if u80 > 4000 then
                            table.clear(u79)

                            u80 = 0
                        end

                        u79[v5] = v3
                        u80 = u80 + 1
                    end
                else
                    function v4(a1) -- Line: 246; upvalues: toHsl (upval), fromHsl (upval), u94 (upval)
                        local v1, v2, v3 = toHsl(a1)
                        return fromHsl(v1, v2, u94.lo + (u94.hi - u94.lo) * (1 - v3))
                    end

                    v5 = string.format("%s%.4f,%.4f,%.4f", "i", a3.R, a3.G, a3.B)
                    v3 = u79[v5]

                    if not v3 then
                        v6, v8, v7 = toHsl(a3)
                        v3 = fromHsl(v6, v8, u94.lo + (u94.hi - u94.lo) * (1 - v7))

                        if u80 > 4000 then
                            table.clear(u79)

                            u80 = 0
                        end

                        u79[v5] = v3
                        u80 = u80 + 1
                    end
                end

                if not v3 then
                    v3 = a3
                end
            end

            return v3
        end

        if a2 == "stroke" then
            v1, v2 = backdropOf(a1)

            if v1 ~= "inverted"
                and not washed(source(a1.TextColor3, "text"), fillOf(v1, v2)) then
                return a3
            end

            if not ((math.max(a3.R, a3.G, a3.B))
                - math.min(a3.R, a3.G, a3.B)
                < 0.12) then
                return a3
            end

            function v4(a1) -- Line: 246; upvalues: toHsl (upval), fromHsl (upval), u94 (upval)
                local v1, v2, v3 = toHsl(a1)
                return fromHsl(v1, v2, u94.lo + (u94.hi - u94.lo) * (1 - v3))
            end

            v5 = string.format("%s%.4f,%.4f,%.4f", "i", a3.R, a3.G, a3.B)
            v3 = u79[v5]

            if v3 then
                return v3
            end

            v6, v8, v7 = toHsl(a3)
            v3 = fromHsl(v6, v8, u94.lo + (u94.hi - u94.lo) * (1 - v7))

            if u80 > 4000 then
                table.clear(u79)

                u80 = 0
            end

            u79[v5] = v3
            u80 = u80 + 1

            return v3
        end

        if a2 == "silhouette" then
            if not silhouette(a1) then
                return a3
            end

            v1, v2 = backdropOf(a1)

            if v1 == "inverted" then
                v4 = (math.max(a3.R, a3.G, a3.B))
                    - math.min(a3.R, a3.G, a3.B)
                    < 0.12

                if not v4 then
                    function v4(a1) -- Line: 253; upvalues: u94 (upval), toHsl (upval), fromHsl (upval)
                        local B_2, G_2, R_2, v1, v2, v3, v4, v5, v6
                        local R = a1.R
                        local v7 = R <= 0.04045 and R / 12.92 or ((R + 0.055) / 1.055) ^ 2.4
                        local v8 = 0.2126 * v7
                        local G = a1.G
                        local v9 = G <= 0.04045 and G / 12.92 or ((G + 0.055) / 1.055) ^ 2.4
                        local v10 = v8 + 0.7152 * v9
                        local B = a1.B
                        v7 = B <= 0.04045 and B / 12.92 or ((B + 0.055) / 1.055) ^ 2.4

                        if v10 + 0.0722 * v7 <= u94.fg then
                            return a1
                        end

                        v1, v10, v8 = toHsl(a1)
                        v10 = math.min(v10, 0.7)
                        local v11 = 0
                        v7 = v8

                        for i = 1, 14 do
                            v8 = (v11 + v7) / 2
                            v2 = fromHsl(v1, v10, v8)
                            R_2 = v2.R
                            v5 = R_2 <= 0.04045 and R_2 / 12.92 or ((R_2 + 0.055) / 1.055) ^ 2.4
                            v4 = 0.2126 * v5
                            G_2 = v2.G
                            v6 = G_2 <= 0.04045 and G_2 / 12.92 or ((G_2 + 0.055) / 1.055) ^ 2.4
                            v3 = v4 + 0.7152 * v6
                            B_2 = v2.B
                            v5 = B_2 <= 0.04045 and B_2 / 12.92 or ((B_2 + 0.055) / 1.055) ^ 2.4

                            if not (v3 + 0.0722 * v5 <= u94.fg) then
                                v7 = v8
                            else
                                v11 = v8
                            end
                        end

                        return fromHsl(v1, v10, v11)
                    end

                    v5 = string.format("%s%.4f,%.4f,%.4f", "d", a3.R, a3.G, a3.B)
                    v3 = u79[v5]

                    if v3 then
                        return v3
                    end

                    v3 = v4(a3)

                    if u80 > 4000 then
                        table.clear(u79)

                        u80 = 0
                    end

                    u79[v5] = v3
                    u80 = u80 + 1

                    return v3
                end

                function v4(a1) -- Line: 246; upvalues: toHsl (upval), fromHsl (upval), u94 (upval)
                    local v1, v2, v3 = toHsl(a1)
                    return fromHsl(v1, v2, u94.lo + (u94.hi - u94.lo) * (1 - v3))
                end

                v5 = string.format("%s%.4f,%.4f,%.4f", "i", a3.R, a3.G, a3.B)
                v3 = u79[v5]

                if v3 then
                    return v3
                end

                v6, v8, v7 = toHsl(a3)
                v3 = fromHsl(v6, v8, u94.lo + (u94.hi - u94.lo) * (1 - v7))

                if u80 > 4000 then
                    table.clear(u79)

                    u80 = 0
                end

                u79[v5] = v3
                u80 = u80 + 1

                return v3
            end

            if not washed(a3, fillOf(v1, v2)) then
                v3 = a3
            else
                v4 = (math.max(a3.R, a3.G, a3.B))
                    - math.min(a3.R, a3.G, a3.B)
                    < 0.12

                if not v4 then
                    function v4(a1) -- Line: 253; upvalues: u94 (upval), toHsl (upval), fromHsl (upval)
                        local B_2, G_2, R_2, v1, v2, v3, v4, v5, v6
                        local R = a1.R
                        local v7 = R <= 0.04045 and R / 12.92 or ((R + 0.055) / 1.055) ^ 2.4
                        local v8 = 0.2126 * v7
                        local G = a1.G
                        local v9 = G <= 0.04045 and G / 12.92 or ((G + 0.055) / 1.055) ^ 2.4
                        local v10 = v8 + 0.7152 * v9
                        local B = a1.B
                        v7 = B <= 0.04045 and B / 12.92 or ((B + 0.055) / 1.055) ^ 2.4

                        if v10 + 0.0722 * v7 <= u94.fg then
                            return a1
                        end

                        v1, v10, v8 = toHsl(a1)
                        v10 = math.min(v10, 0.7)
                        local v11 = 0
                        v7 = v8

                        for i = 1, 14 do
                            v8 = (v11 + v7) / 2
                            v2 = fromHsl(v1, v10, v8)
                            R_2 = v2.R
                            v5 = R_2 <= 0.04045 and R_2 / 12.92 or ((R_2 + 0.055) / 1.055) ^ 2.4
                            v4 = 0.2126 * v5
                            G_2 = v2.G
                            v6 = G_2 <= 0.04045 and G_2 / 12.92 or ((G_2 + 0.055) / 1.055) ^ 2.4
                            v3 = v4 + 0.7152 * v6
                            B_2 = v2.B
                            v5 = B_2 <= 0.04045 and B_2 / 12.92 or ((B_2 + 0.055) / 1.055) ^ 2.4

                            if not (v3 + 0.0722 * v5 <= u94.fg) then
                                v7 = v8
                            else
                                v11 = v8
                            end
                        end

                        return fromHsl(v1, v10, v11)
                    end

                    v5 = string.format("%s%.4f,%.4f,%.4f", "d", a3.R, a3.G, a3.B)
                    v3 = u79[v5]

                    if not v3 then
                        v3 = v4(a3)

                        if u80 > 4000 then
                            table.clear(u79)

                            u80 = 0
                        end

                        u79[v5] = v3
                        u80 = u80 + 1
                    end
                else
                    function v4(a1) -- Line: 246; upvalues: toHsl (upval), fromHsl (upval), u94 (upval)
                        local v1, v2, v3 = toHsl(a1)
                        return fromHsl(v1, v2, u94.lo + (u94.hi - u94.lo) * (1 - v3))
                    end

                    v5 = string.format("%s%.4f,%.4f,%.4f", "i", a3.R, a3.G, a3.B)
                    v3 = u79[v5]

                    if not v3 then
                        v6, v8, v7 = toHsl(a3)
                        v3 = fromHsl(v6, v8, u94.lo + (u94.hi - u94.lo) * (1 - v7))

                        if u80 > 4000 then
                            table.clear(u79)

                            u80 = 0
                        end

                        u79[v5] = v3
                        u80 = u80 + 1
                    end
                end

                if not v3 then
                    v3 = a3
                end
            end

            return v3
        end

        if a2 == "rich" then
            if type(a3) == "string" and a3:find("color", 1, true) then
                v1, v2 = backdropOf(a1)

                if v1 == "inverted" then
                    return (mapTags(a3, fg))
                end

                local u585 = fillOf(v1, v2)

                return u585
                    and mapTags(
                        a3,
                        function(a1)
                            -- Line: 1242
                            -- upvalues: washed (upval), u585 (val), toHsl (upval), fromHsl (upval), u94 (upval)
                            -- upvalues: u79 (upval), u80 (upval)
                            local v1

                            if not washed(a1, u585) then
                                v1 = a1
                            else
                                local v2
                                local v3 = (math.max(a1.R, a1.G, a1.B))
                                    - math.min(a1.R, a1.G, a1.B)
                                    < 0.12

                                if not v3 then
                                    function v3(a1)
                                        -- Line: 253
                                        -- upvalues: u94 (upval), toHsl (upval), fromHsl (upval)
                                        local B_2, G_2, R_2, v1, v2, v3, v4, v5, v6
                                        local R = a1.R
                                        local v7 = R <= 0.04045 and R / 12.92
                                            or ((R + 0.055) / 1.055) ^ 2.4
                                        local v8 = 0.2126 * v7
                                        local G = a1.G
                                        local v9 = G <= 0.04045 and G / 12.92
                                            or ((G + 0.055) / 1.055) ^ 2.4
                                        local v10 = v8 + 0.7152 * v9
                                        local B = a1.B
                                        v7 = B <= 0.04045 and B / 12.92 or ((B + 0.055) / 1.055) ^ 2.4

                                        if v10 + 0.0722 * v7 <= u94.fg then
                                            return a1
                                        end

                                        v1, v10, v8 = toHsl(a1)
                                        v10 = math.min(v10, 0.7)
                                        local v11 = 0
                                        v7 = v8

                                        for i = 1, 14 do
                                            v8 = (v11 + v7) / 2
                                            v2 = fromHsl(v1, v10, v8)
                                            R_2 = v2.R
                                            v5 = R_2 <= 0.04045 and R_2 / 12.92
                                                or ((R_2 + 0.055) / 1.055) ^ 2.4
                                            v4 = 0.2126 * v5
                                            G_2 = v2.G
                                            v6 = G_2 <= 0.04045 and G_2 / 12.92
                                                or ((G_2 + 0.055) / 1.055) ^ 2.4
                                            v3 = v4 + 0.7152 * v6
                                            B_2 = v2.B
                                            v5 = B_2 <= 0.04045 and B_2 / 12.92
                                                or ((B_2 + 0.055) / 1.055) ^ 2.4

                                            if not (v3 + 0.0722 * v5 <= u94.fg) then
                                                v7 = v8
                                            else
                                                v11 = v8
                                            end
                                        end

                                        return fromHsl(v1, v10, v11)
                                    end

                                    v2 = string.format("%s%.4f,%.4f,%.4f", "d", a1.R, a1.G, a1.B)
                                    v1 = u79[v2]

                                    if not v1 then
                                        v1 = v3(a1)

                                        if u80 > 4000 then
                                            table.clear(u79)

                                            u80 = 0
                                        end

                                        u79[v2] = v1
                                        u80 = u80 + 1
                                    end
                                else
                                    function v3(a1)
                                        -- Line: 246
                                        -- upvalues: toHsl (upval), fromHsl (upval), u94 (upval)
                                        local v1, v2, v3 = toHsl(a1)
                                        return fromHsl(v1, v2, u94.lo + (u94.hi - u94.lo) * (1 - v3))
                                    end

                                    v2 = string.format("%s%.4f,%.4f,%.4f", "i", a1.R, a1.G, a1.B)
                                    v1 = u79[v2]

                                    if not v1 then
                                        local v4, v5, v6 = toHsl(a1)
                                        v1 = fromHsl(v4, v5, u94.lo + (u94.hi - u94.lo) * (1 - v6))

                                        if u80 > 4000 then
                                            table.clear(u79)

                                            u80 = 0
                                        end

                                        u79[v2] = v1
                                        u80 = u80 + 1
                                    end
                                end

                                if not v1 then
                                    v1 = a1
                                end
                            end

                            return v1
                        end
                    )
                    or a3
            end

            return a3
        end

        if a2 ~= "image" then
            if a2 == "uistroke" then
                if a1:FindFirstChild("SkinBevel") then
                    return a3
                end

                local Parent = a1.Parent

                if Parent then
                    v2 = Parent:IsA("TextLabel") or Parent:IsA("TextButton") or Parent:IsA("TextBox")

                    if v2 and a1.ApplyStrokeMode == Enum.ApplyStrokeMode.Contextual then
                        local v9
                        v2, v3 = backdropOf(Parent)

                        if v2 ~= "inverted"
                            and not washed(source(Parent.TextColor3, "text"), fillOf(v2, v3)) then
                            return a3
                        end

                        if not ((math.max(a3.R, a3.G, a3.B))
                            - math.min(a3.R, a3.G, a3.B)
                            < 0.12) then
                            return a3
                        end

                        function v5(a1) -- Line: 246; upvalues: toHsl (upval), fromHsl (upval), u94 (upval)
                            local v1, v2, v3 = toHsl(a1)
                            return fromHsl(v1, v2, u94.lo + (u94.hi - u94.lo) * (1 - v3))
                        end

                        v6 = string.format("%s%.4f,%.4f,%.4f", "i", a3.R, a3.G, a3.B)
                        v4 = u79[v6]

                        if v4 then
                            return v4
                        end

                        v8, v7, v9 = toHsl(a3)
                        v4 = fromHsl(v8, v7, u94.lo + (u94.hi - u94.lo) * (1 - v9))

                        if u80 > 4000 then
                            table.clear(u79)

                            u80 = 0
                        end

                        u79[v6] = v4
                        u80 = u80 + 1

                        return v4
                    end
                end

                if not ((math.max(a3.R, a3.G, a3.B))
                    - math.min(a3.R, a3.G, a3.B)
                    < 0.12) then
                    return a3
                end

                function v3(a1) -- Line: 246; upvalues: toHsl (upval), fromHsl (upval), u94 (upval)
                    local v1, v2, v3 = toHsl(a1)
                    return fromHsl(v1, v2, u94.lo + (u94.hi - u94.lo) * (1 - v3))
                end

                v1 = string.format("%s%.4f,%.4f,%.4f", "i", a3.R, a3.G, a3.B)
                v2 = u79[v1]

                if v2 then
                    return v2
                end

                v4, v5, v6 = toHsl(a3)
                v2 = fromHsl(v4, v5, u94.lo + (u94.hi - u94.lo) * (1 - v6))

                if u80 > 4000 then
                    table.clear(u79)

                    u80 = 0
                end

                u79[v1] = v2
                u80 = u80 + 1

                return v2
            end

            if a2 == "gradient" then
                if typeof(a3) ~= "ColorSequence" then
                    return a3
                end

                if not textGradient(a1, a3) then
                    return mapSequence(a3, soften)
                end

                v1, v2 = backdropOf(a1.Parent)

                if v1 == "inverted" then
                    return mapSequence(a3, fg)
                end

                local u1047 = fillOf(v1, v2)

                return u1047
                    and mapSequence(
                        a3,
                        function(a1)
                            -- Line: 1280
                            -- upvalues: washed (upval), u1047 (val), toHsl (upval), fromHsl (upval), u94 (upval)
                            -- upvalues: u79 (upval), u80 (upval)
                            local v1

                            if not washed(a1, u1047) then
                                v1 = a1
                            else
                                local v2
                                local v3 = (math.max(a1.R, a1.G, a1.B))
                                    - math.min(a1.R, a1.G, a1.B)
                                    < 0.12

                                if not v3 then
                                    function v3(a1)
                                        -- Line: 253
                                        -- upvalues: u94 (upval), toHsl (upval), fromHsl (upval)
                                        local B_2, G_2, R_2, v1, v2, v3, v4, v5, v6
                                        local R = a1.R
                                        local v7 = R <= 0.04045 and R / 12.92
                                            or ((R + 0.055) / 1.055) ^ 2.4
                                        local v8 = 0.2126 * v7
                                        local G = a1.G
                                        local v9 = G <= 0.04045 and G / 12.92
                                            or ((G + 0.055) / 1.055) ^ 2.4
                                        local v10 = v8 + 0.7152 * v9
                                        local B = a1.B
                                        v7 = B <= 0.04045 and B / 12.92 or ((B + 0.055) / 1.055) ^ 2.4

                                        if v10 + 0.0722 * v7 <= u94.fg then
                                            return a1
                                        end

                                        v1, v10, v8 = toHsl(a1)
                                        v10 = math.min(v10, 0.7)
                                        local v11 = 0
                                        v7 = v8

                                        for i = 1, 14 do
                                            v8 = (v11 + v7) / 2
                                            v2 = fromHsl(v1, v10, v8)
                                            R_2 = v2.R
                                            v5 = R_2 <= 0.04045 and R_2 / 12.92
                                                or ((R_2 + 0.055) / 1.055) ^ 2.4
                                            v4 = 0.2126 * v5
                                            G_2 = v2.G
                                            v6 = G_2 <= 0.04045 and G_2 / 12.92
                                                or ((G_2 + 0.055) / 1.055) ^ 2.4
                                            v3 = v4 + 0.7152 * v6
                                            B_2 = v2.B
                                            v5 = B_2 <= 0.04045 and B_2 / 12.92
                                                or ((B_2 + 0.055) / 1.055) ^ 2.4

                                            if not (v3 + 0.0722 * v5 <= u94.fg) then
                                                v7 = v8
                                            else
                                                v11 = v8
                                            end
                                        end

                                        return fromHsl(v1, v10, v11)
                                    end

                                    v2 = string.format("%s%.4f,%.4f,%.4f", "d", a1.R, a1.G, a1.B)
                                    v1 = u79[v2]

                                    if not v1 then
                                        v1 = v3(a1)

                                        if u80 > 4000 then
                                            table.clear(u79)

                                            u80 = 0
                                        end

                                        u79[v2] = v1
                                        u80 = u80 + 1
                                    end
                                else
                                    function v3(a1)
                                        -- Line: 246
                                        -- upvalues: toHsl (upval), fromHsl (upval), u94 (upval)
                                        local v1, v2, v3 = toHsl(a1)
                                        return fromHsl(v1, v2, u94.lo + (u94.hi - u94.lo) * (1 - v3))
                                    end

                                    v2 = string.format("%s%.4f,%.4f,%.4f", "i", a1.R, a1.G, a1.B)
                                    v1 = u79[v2]

                                    if not v1 then
                                        local v4, v5, v6 = toHsl(a1)
                                        v1 = fromHsl(v4, v5, u94.lo + (u94.hi - u94.lo) * (1 - v6))

                                        if u80 > 4000 then
                                            table.clear(u79)

                                            u80 = 0
                                        end

                                        u79[v2] = v1
                                        u80 = u80 + 1
                                    end
                                end

                                if not v1 then
                                    v1 = a1
                                end
                            end

                            return v1
                        end
                    )
                    or a3
            end

            if a2 ~= "shadow" and a2 ~= "shade" then
                if a2 == "solid" then
                    if type(a3) == "number" and not (a3 >= 0.95) then
                        v2 = source(a1.BackgroundColor3, "surface")

                        if (math.max(v2.R, v2.G, v2.B))
                            - math.min(v2.R, v2.G, v2.B)
                            < 0.12 then
                            return a3 * u38.keep
                        end
                    end

                    return a3
                end

                if a2 == "veil" then
                    if type(a3) == "number"
                        and not (a3 < 0.05)
                        and not (a3 > 0.6)
                        and veiled(a1) then
                        return a3 * 0.15
                    end

                    return a3
                end

                if a2 ~= "veilfade" then
                    return a3
                end

                local Parent_2 = a1.Parent

                if typeof(a3) == "NumberSequence" and Parent_2 and veiled(Parent_2) then
                    local Value
                    v1 = false
                    v2 = {}
                    v4 = nil
                    v5 = nil

                    for i, j in a3.Keypoints, v4, v5 do
                        Value = j.Value

                        if Value > 0 and Value < 0.6 then
                            Value = Value * 0.15
                            v1 = true
                        end

                        v2[i] = (NumberSequenceKeypoint.new(j.Time, Value, j.Envelope))
                    end

                    return v1 and NumberSequence.new(v2) or a3
                end

                return a3
            end

            if type(a3) == "number" and not (a3 >= 1) then
                v3 = 1 - a3
                return 1 - v3 * (if a2 ~= "shadow" then 0.5 else 0.55)
            end

            return a3
        end

        local Image = a1.Image
        v2 = Image:match("^rbxassetid://(%d+)")
            or Image:match("[%?&]id=(%d+)") or Image:match("^(%d+)$")
        v1 = false

        if v2 ~= nil then
            v1 = Images.light[v2] ~= nil
        end

        if not v1 then
            return a3
        end

        if not imageSurface(a1) then
            v1, v2 = backdropOf(a1)

            if v1 == "inverted" then
                v4 = (math.max(a3.R, a3.G, a3.B))
                    - math.min(a3.R, a3.G, a3.B)
                    < 0.12

                if not v4 then
                    function v4(a1) -- Line: 253; upvalues: u94 (upval), toHsl (upval), fromHsl (upval)
                        local B_2, G_2, R_2, v1, v2, v3, v4, v5, v6
                        local R = a1.R
                        local v7 = R <= 0.04045 and R / 12.92 or ((R + 0.055) / 1.055) ^ 2.4
                        local v8 = 0.2126 * v7
                        local G = a1.G
                        local v9 = G <= 0.04045 and G / 12.92 or ((G + 0.055) / 1.055) ^ 2.4
                        local v10 = v8 + 0.7152 * v9
                        local B = a1.B
                        v7 = B <= 0.04045 and B / 12.92 or ((B + 0.055) / 1.055) ^ 2.4

                        if v10 + 0.0722 * v7 <= u94.fg then
                            return a1
                        end

                        v1, v10, v8 = toHsl(a1)
                        v10 = math.min(v10, 0.7)
                        local v11 = 0
                        v7 = v8

                        for i = 1, 14 do
                            v8 = (v11 + v7) / 2
                            v2 = fromHsl(v1, v10, v8)
                            R_2 = v2.R
                            v5 = R_2 <= 0.04045 and R_2 / 12.92 or ((R_2 + 0.055) / 1.055) ^ 2.4
                            v4 = 0.2126 * v5
                            G_2 = v2.G
                            v6 = G_2 <= 0.04045 and G_2 / 12.92 or ((G_2 + 0.055) / 1.055) ^ 2.4
                            v3 = v4 + 0.7152 * v6
                            B_2 = v2.B
                            v5 = B_2 <= 0.04045 and B_2 / 12.92 or ((B_2 + 0.055) / 1.055) ^ 2.4

                            if not (v3 + 0.0722 * v5 <= u94.fg) then
                                v7 = v8
                            else
                                v11 = v8
                            end
                        end

                        return fromHsl(v1, v10, v11)
                    end

                    v5 = string.format("%s%.4f,%.4f,%.4f", "d", a3.R, a3.G, a3.B)
                    v3 = u79[v5]

                    if v3 then
                        return v3
                    end

                    v3 = v4(a3)

                    if u80 > 4000 then
                        table.clear(u79)

                        u80 = 0
                    end

                    u79[v5] = v3
                    u80 = u80 + 1

                    return v3
                end

                function v4(a1) -- Line: 246; upvalues: toHsl (upval), fromHsl (upval), u94 (upval)
                    local v1, v2, v3 = toHsl(a1)
                    return fromHsl(v1, v2, u94.lo + (u94.hi - u94.lo) * (1 - v3))
                end

                v5 = string.format("%s%.4f,%.4f,%.4f", "i", a3.R, a3.G, a3.B)
                v3 = u79[v5]

                if v3 then
                    return v3
                end

                v6, v8, v7 = toHsl(a3)
                v3 = fromHsl(v6, v8, u94.lo + (u94.hi - u94.lo) * (1 - v7))

                if u80 > 4000 then
                    table.clear(u79)

                    u80 = 0
                end

                u79[v5] = v3
                u80 = u80 + 1

                return v3
            end

            if not washed(a3, fillOf(v1, v2)) then
                v3 = a3
            else
                v4 = (math.max(a3.R, a3.G, a3.B))
                    - math.min(a3.R, a3.G, a3.B)
                    < 0.12

                if not v4 then
                    function v4(a1) -- Line: 253; upvalues: u94 (upval), toHsl (upval), fromHsl (upval)
                        local B_2, G_2, R_2, v1, v2, v3, v4, v5, v6
                        local R = a1.R
                        local v7 = R <= 0.04045 and R / 12.92 or ((R + 0.055) / 1.055) ^ 2.4
                        local v8 = 0.2126 * v7
                        local G = a1.G
                        local v9 = G <= 0.04045 and G / 12.92 or ((G + 0.055) / 1.055) ^ 2.4
                        local v10 = v8 + 0.7152 * v9
                        local B = a1.B
                        v7 = B <= 0.04045 and B / 12.92 or ((B + 0.055) / 1.055) ^ 2.4

                        if v10 + 0.0722 * v7 <= u94.fg then
                            return a1
                        end

                        v1, v10, v8 = toHsl(a1)
                        v10 = math.min(v10, 0.7)
                        local v11 = 0
                        v7 = v8

                        for i = 1, 14 do
                            v8 = (v11 + v7) / 2
                            v2 = fromHsl(v1, v10, v8)
                            R_2 = v2.R
                            v5 = R_2 <= 0.04045 and R_2 / 12.92 or ((R_2 + 0.055) / 1.055) ^ 2.4
                            v4 = 0.2126 * v5
                            G_2 = v2.G
                            v6 = G_2 <= 0.04045 and G_2 / 12.92 or ((G_2 + 0.055) / 1.055) ^ 2.4
                            v3 = v4 + 0.7152 * v6
                            B_2 = v2.B
                            v5 = B_2 <= 0.04045 and B_2 / 12.92 or ((B_2 + 0.055) / 1.055) ^ 2.4

                            if not (v3 + 0.0722 * v5 <= u94.fg) then
                                v7 = v8
                            else
                                v11 = v8
                            end
                        end

                        return fromHsl(v1, v10, v11)
                    end

                    v5 = string.format("%s%.4f,%.4f,%.4f", "d", a3.R, a3.G, a3.B)
                    v3 = u79[v5]

                    if not v3 then
                        v3 = v4(a3)

                        if u80 > 4000 then
                            table.clear(u79)

                            u80 = 0
                        end

                        u79[v5] = v3
                        u80 = u80 + 1
                    end
                else
                    function v4(a1) -- Line: 246; upvalues: toHsl (upval), fromHsl (upval), u94 (upval)
                        local v1, v2, v3 = toHsl(a1)
                        return fromHsl(v1, v2, u94.lo + (u94.hi - u94.lo) * (1 - v3))
                    end

                    v5 = string.format("%s%.4f,%.4f,%.4f", "i", a3.R, a3.G, a3.B)
                    v3 = u79[v5]

                    if not v3 then
                        v6, v8, v7 = toHsl(a3)
                        v3 = fromHsl(v6, v8, u94.lo + (u94.hi - u94.lo) * (1 - v7))

                        if u80 > 4000 then
                            table.clear(u79)

                            u80 = 0
                        end

                        u79[v5] = v3
                        u80 = u80 + 1
                    end
                end

                if not v3 then
                    v3 = a3
                end
            end

            return v3
        end

        if a1.Parent and u38.solid(a1.Parent) then
            v1, v2 = backdropOf(a1)

            if v1 == "inverted" then
                v4 = (math.max(a3.R, a3.G, a3.B))
                    - math.min(a3.R, a3.G, a3.B)
                    < 0.12

                if not v4 then
                    function v4(a1) -- Line: 253; upvalues: u94 (upval), toHsl (upval), fromHsl (upval)
                        local B_2, G_2, R_2, v1, v2, v3, v4, v5, v6
                        local R = a1.R
                        local v7 = R <= 0.04045 and R / 12.92 or ((R + 0.055) / 1.055) ^ 2.4
                        local v8 = 0.2126 * v7
                        local G = a1.G
                        local v9 = G <= 0.04045 and G / 12.92 or ((G + 0.055) / 1.055) ^ 2.4
                        local v10 = v8 + 0.7152 * v9
                        local B = a1.B
                        v7 = B <= 0.04045 and B / 12.92 or ((B + 0.055) / 1.055) ^ 2.4

                        if v10 + 0.0722 * v7 <= u94.fg then
                            return a1
                        end

                        v1, v10, v8 = toHsl(a1)
                        v10 = math.min(v10, 0.7)
                        local v11 = 0
                        v7 = v8

                        for i = 1, 14 do
                            v8 = (v11 + v7) / 2
                            v2 = fromHsl(v1, v10, v8)
                            R_2 = v2.R
                            v5 = R_2 <= 0.04045 and R_2 / 12.92 or ((R_2 + 0.055) / 1.055) ^ 2.4
                            v4 = 0.2126 * v5
                            G_2 = v2.G
                            v6 = G_2 <= 0.04045 and G_2 / 12.92 or ((G_2 + 0.055) / 1.055) ^ 2.4
                            v3 = v4 + 0.7152 * v6
                            B_2 = v2.B
                            v5 = B_2 <= 0.04045 and B_2 / 12.92 or ((B_2 + 0.055) / 1.055) ^ 2.4

                            if not (v3 + 0.0722 * v5 <= u94.fg) then
                                v7 = v8
                            else
                                v11 = v8
                            end
                        end

                        return fromHsl(v1, v10, v11)
                    end

                    v5 = string.format("%s%.4f,%.4f,%.4f", "d", a3.R, a3.G, a3.B)
                    v3 = u79[v5]

                    if v3 then
                        return v3
                    end

                    v3 = v4(a3)

                    if u80 > 4000 then
                        table.clear(u79)

                        u80 = 0
                    end

                    u79[v5] = v3
                    u80 = u80 + 1

                    return v3
                end

                function v4(a1) -- Line: 246; upvalues: toHsl (upval), fromHsl (upval), u94 (upval)
                    local v1, v2, v3 = toHsl(a1)
                    return fromHsl(v1, v2, u94.lo + (u94.hi - u94.lo) * (1 - v3))
                end

                v5 = string.format("%s%.4f,%.4f,%.4f", "i", a3.R, a3.G, a3.B)
                v3 = u79[v5]

                if v3 then
                    return v3
                end

                v6, v8, v7 = toHsl(a3)
                v3 = fromHsl(v6, v8, u94.lo + (u94.hi - u94.lo) * (1 - v7))

                if u80 > 4000 then
                    table.clear(u79)

                    u80 = 0
                end

                u79[v5] = v3
                u80 = u80 + 1

                return v3
            end

            if not washed(a3, fillOf(v1, v2)) then
                v3 = a3
            else
                v4 = (math.max(a3.R, a3.G, a3.B))
                    - math.min(a3.R, a3.G, a3.B)
                    < 0.12

                if not v4 then
                    function v4(a1) -- Line: 253; upvalues: u94 (upval), toHsl (upval), fromHsl (upval)
                        local B_2, G_2, R_2, v1, v2, v3, v4, v5, v6
                        local R = a1.R
                        local v7 = R <= 0.04045 and R / 12.92 or ((R + 0.055) / 1.055) ^ 2.4
                        local v8 = 0.2126 * v7
                        local G = a1.G
                        local v9 = G <= 0.04045 and G / 12.92 or ((G + 0.055) / 1.055) ^ 2.4
                        local v10 = v8 + 0.7152 * v9
                        local B = a1.B
                        v7 = B <= 0.04045 and B / 12.92 or ((B + 0.055) / 1.055) ^ 2.4

                        if v10 + 0.0722 * v7 <= u94.fg then
                            return a1
                        end

                        v1, v10, v8 = toHsl(a1)
                        v10 = math.min(v10, 0.7)
                        local v11 = 0
                        v7 = v8

                        for i = 1, 14 do
                            v8 = (v11 + v7) / 2
                            v2 = fromHsl(v1, v10, v8)
                            R_2 = v2.R
                            v5 = R_2 <= 0.04045 and R_2 / 12.92 or ((R_2 + 0.055) / 1.055) ^ 2.4
                            v4 = 0.2126 * v5
                            G_2 = v2.G
                            v6 = G_2 <= 0.04045 and G_2 / 12.92 or ((G_2 + 0.055) / 1.055) ^ 2.4
                            v3 = v4 + 0.7152 * v6
                            B_2 = v2.B
                            v5 = B_2 <= 0.04045 and B_2 / 12.92 or ((B_2 + 0.055) / 1.055) ^ 2.4

                            if not (v3 + 0.0722 * v5 <= u94.fg) then
                                v7 = v8
                            else
                                v11 = v8
                            end
                        end

                        return fromHsl(v1, v10, v11)
                    end

                    v5 = string.format("%s%.4f,%.4f,%.4f", "d", a3.R, a3.G, a3.B)
                    v3 = u79[v5]

                    if not v3 then
                        v3 = v4(a3)

                        if u80 > 4000 then
                            table.clear(u79)

                            u80 = 0
                        end

                        u79[v5] = v3
                        u80 = u80 + 1
                    end
                else
                    function v4(a1) -- Line: 246; upvalues: toHsl (upval), fromHsl (upval), u94 (upval)
                        local v1, v2, v3 = toHsl(a1)
                        return fromHsl(v1, v2, u94.lo + (u94.hi - u94.lo) * (1 - v3))
                    end

                    v5 = string.format("%s%.4f,%.4f,%.4f", "i", a3.R, a3.G, a3.B)
                    v3 = u79[v5]

                    if not v3 then
                        v6, v8, v7 = toHsl(a3)
                        v3 = fromHsl(v6, v8, u94.lo + (u94.hi - u94.lo) * (1 - v7))

                        if u80 > 4000 then
                            table.clear(u79)

                            u80 = 0
                        end

                        u79[v5] = v3
                        u80 = u80 + 1
                    end
                end

                if not v3 then
                    v3 = a3
                end
            end

            return v3
        end

        if not ((math.max(a3.R, a3.G, a3.B))
            - math.min(a3.R, a3.G, a3.B)
            < 0.12) then
            return a3
        end

        function v2(a1) -- Line: 246; upvalues: toHsl (upval), fromHsl (upval), u94 (upval)
            local v1, v2, v3 = toHsl(a1)
            return fromHsl(v1, v2, u94.lo + (u94.hi - u94.lo) * (1 - v3))
        end

        v3 = string.format("%s%.4f,%.4f,%.4f", "i", a3.R, a3.G, a3.B)
        v1 = u79[v3]

        if v1 then
            return v1
        end

        v4, v5, v6 = toHsl(a3)
        v1 = fromHsl(v4, v5, u94.lo + (u94.hi - u94.lo) * (1 - v6))

        if u80 > 4000 then
            table.clear(u79)

            u80 = 0
        end

        u79[v3] = v1
        u80 = u80 + 1

        return v1
    end

    if not ((math.max(a3.R, a3.G, a3.B))
        - math.min(a3.R, a3.G, a3.B)
        < 0.12) then
        return a3
    end

    function v2(a1) -- Line: 246; upvalues: toHsl (upval), fromHsl (upval), u94 (upval)
        local v1, v2, v3 = toHsl(a1)
        return fromHsl(v1, v2, u94.lo + (u94.hi - u94.lo) * (1 - v3))
    end

    v3 = string.format("%s%.4f,%.4f,%.4f", "i", a3.R, a3.G, a3.B)
    v1 = u79[v3]

    if v1 then
        return v1
    end

    v4, v5, v6 = toHsl(a3)
    v1 = fromHsl(v4, v5, u94.lo + (u94.hi - u94.lo) * (1 - v6))

    if u80 > 4000 then
        table.clear(u79)

        u80 = 0
    end

    u79[v3] = v1
    u80 = u80 + 1

    return v1
end

local function paintValue(a1, a2, a3, a4, a5) -- Line: 1320; upvalues: tintValue (val), lightValue (val)
    local v1 = a3

    if a5 then
        v1 = tintValue(a2, a3)
    end

    local v2 = v1 ~= a3

    if a4 then
        v1 = lightValue(a1, a2, v1)
    end

    return v1, v2
end

local function hostOf(a1) -- Line: 1332
    if a1.role ~= "uistroke" and a1.role ~= "gradient" then
        return a1.inst
    end

    return a1.inst.Parent
end

function same(a1, a2) -- Line: 1339; upvalues: same (val)
    local v1 = typeof(a1)

    if v1 ~= typeof(a2) then
        return false
    end

    if v1 == "Color3" then
        local v2 = false

        if (math.abs(a1.R - a2.R)) < 0.002 then
            v2 = false

            if (math.abs(a1.G - a2.G)) < 0.002 then
                v2 = (math.abs(a1.B - a2.B)) < 0.002
            end
        end

        return v2
    end

    if v1 == "number" then
        return (math.abs(a1 - a2)) < 0.0001
    end

    if v1 ~= "ColorSequence" then
        return a1 == a2
    end

    local Keypoints = a1.Keypoints
    local Keypoints_2 = a2.Keypoints

    if #Keypoints ~= #Keypoints_2 then
        return false
    end

    local v3 = #Keypoints

    for i = 1, v3 do
        if not (0.0001 < (math.abs(Keypoints[i].Time - Keypoints_2[i].Time)))
            and same(Keypoints[i].Value, Keypoints_2[i].Value) then
            continue
        end

        return false
    end

    return true
end

function u38.styled(a1, a2) -- Line: 1363; upvalues: same (val)
    local success, err, v1 = pcall(function() -- Line: 1364; upvalues: a1 (val), a2 (val)
        return (a1:GetStyled(a2)), a1[a2]
    end)
    return success and not same(err, v1)
end

local function near(a1, a2) -- Line: 1370
    if typeof(a1) == "Color3" and typeof(a2) == "Color3" then
        return (math.max(math.abs(a1.R - a2.R), math.abs(a1.G - a2.G), (math.abs(a1.B - a2.B))))
            < 0.35
    end

    return false
end

local function put(a1, a2) -- Line: 1377; upvalues: same (val)
    a1.out = a2
    local success, err = pcall(function() -- Line: 1379; upvalues: a1 (val)
        return a1.inst[a1.prop]
    end)

    if success and not same(err, a2) then
        pcall(function() -- Line: 1383; upvalues: a1 (val), a2 (val)
            a1.inst[a1.prop] = a2
        end)
    end
end

local function touch(a1) -- Line: 1389; upvalues: u73 (val), u78 (val)
    local v1 = u73[a1]

    if v1 then
        for i in v1 do
            u78[i] = true
        end
    end
end

local function watch(a1, a2) -- Line: 1398; upvalues: u77 (val), u73 (val), u78 (val)
    local v1 = u77[a1]

    if not v1 then
        u77[a1] = {}
    end

    if v1[a2] then
        return
    end

    local success, err = pcall(a1.GetPropertyChangedSignal, a1, a2)

    if success then
        v1[a2] = (err:Connect(function() -- Line: 1409; upvalues: a1 (val), u73 (upval), u78 (upval)
            local v1 = u73[a1]

            if v1 then
                for i in v1 do
                    u78[i] = true
                end
            end
        end))
    end
end

local function link(a1, a2) -- Line: 1415; upvalues: u73 (val), watch (val)
    local inst

    if a1.links then
        local v1

        for i in a1.links do
            v1 = u73[i]

            if v1 then
                v1[a1] = nil
            end
        end
    end

    local u16 = {}
    a1.links = u16

    local function add(a1_2, a2) -- Line: 1426; upvalues: u16 (val), u73 (upval), a1 (val), watch (upval)
        if a1_2 and a1_2:IsA("GuiObject") then
            u16[a1_2] = true
            local v1 = u73[a1_2]

            if not v1 then
                v1 = setmetatable(
                    {},
                    {__mode = "k"}
                )
                u73[a1_2] = v1
            end

            v1[a1] = true

            for i, j in a2 do
                watch(a1_2, j)
            end
        end
    end

    add(
        if a1.role == "uistroke" then a1.inst.Parent else if a1.role ~= "gradient" then a1.inst else a1.inst.Parent,
        {"BackgroundTransparency"}
    )

    local Parent = inst and inst.Parent

    while Parent do
        if not Parent:IsA("GuiObject") or Parent == a2 then
            break
        end

        add(
            Parent,
            not (not Parent:IsA("ImageLabel") and not Parent:IsA("ImageButton"))
                and {"BackgroundTransparency", "ImageTransparency"}
                or {"BackgroundTransparency"}
        )

        Parent = Parent.Parent
    end

    if a2 then
        local v2 = a2:IsA("ImageLabel") or a2:IsA("ImageButton")

        if v2 then
            add(
                a2,
                {"BackgroundTransparency", "ImageTransparency", "ImageColor3", "Image", "Visible"}
            )
            return
        end

        add(
            a2,
            {"BackgroundTransparency", "BackgroundColor3", "Visible"}
        )
    end
end

local function needsBackdrop(a1) -- Line: 1457
    local role = a1.role
    local v1 = true

    if role ~= "text" then
        v1 = true

        if role ~= "stroke" then
            v1 = true

            if role ~= "image" then
                v1 = true

                if role ~= "uistroke" then
                    v1 = true

                    if role ~= "gradient" then
                        v1 = true

                        if role ~= "rich" then
                            v1 = role == "silhouette"
                        end
                    end
                end
            end
        end
    end

    return v1
end

local function finish(a1, a2, a3) -- Line: 1462; upvalues: same (val), u83 (val), u84 (ref), stamp (val)
    if same(a2, a1) then
        return a1
    end

    local v1 = typeof(a2)

    if v1 == "string" then
        if u83[a2] == nil then
            if u84 > 2000 then
                table.clear(u83)

                u84 = 0
            end

            u84 = u84 + 1
        end

        u83[a2] = a1

        return a2
    end

    if v1 == "Color3" then
        return (stamp(a1, a2, a3))
    end

    if v1 == "ColorSequence" and typeof(a1) == "ColorSequence" then
        local Time, Value, Value_2, new
        local Keypoints = a1.Keypoints
        local v2 = {}
        local v3 = nil
        local v4 = nil

        for i, j in a2.Keypoints, v3, v4 do
            Value = Keypoints[i] and Keypoints[i].Value or j.Value
            new = ColorSequenceKeypoint.new
            Time = j.Time
            Value_2 = same(Value, j.Value) and j.Value
                or stamp(Value, j.Value, a3)
            v2[i] = (new(Time, Value_2))
        end

        return ColorSequence.new(v2)
    end

    return a2
end

local function relink(a1) -- Line: 1491; upvalues: backdropOf (val), link (val)
    local role = a1.role
    local v1 = true

    if role ~= "text" then
        v1 = true

        if role ~= "stroke" then
            v1 = true

            if role ~= "image" then
                v1 = true

                if role ~= "uistroke" then
                    v1 = true

                    if role ~= "gradient" then
                        v1 = true

                        if role ~= "rich" then
                            v1 = role == "silhouette"
                        end
                    end
                end
            end
        end
    end

    if v1 then
        local inst = if a1.role == "uistroke" then
            a1.inst.Parent
        else
            if a1.role ~= "gradient" then a1.inst else a1.inst.Parent

        if inst then
            local v2
            _, v2 = backdropOf(inst)

            link(a1, v2)
        end
    end
end

local function active() -- Line: 1501; upvalues: u49 (val)
    return u49.light or u49.tint
end

local function lightOn(a1) -- Line: 1505; upvalues: u49 (val), u43 (val)
    local light = u49.light

    if light then
        light = false

        if a1.ls == true then
            light = u43[a1.role] == true
        end
    end

    return light
end

local function tintable(a1, a2) -- Line: 1509; upvalues: Images (val), silhouette (val)
    if a2 ~= "image" then
        if a2 == "silhouette" then
            return (silhouette(a1))
        end

        return true
    end

    local v1 = a1.Image:find("thumb", 1, true)

    if not v1 then
        local Image = a1.Image
        local v2 = Image:match("^rbxassetid://(%d+)")
            or Image:match("[%?&]id=(%d+)") or Image:match("^(%d+)$")
        v1 = false

        if v2 ~= nil then
            v1 = Images.solid[v2] == true
        end
    end

    return not v1
end

local function tintOn(a1) -- Line: 1519; upvalues: u49 (val), u44 (val), Images (val), silhouette (val)
    local tint = u49.tint

    if tint then
        tint = false

        if a1.ts == true then
            tint = false

            if u44[a1.role] == true then
                local inst = a1.inst
                local role = a1.role

                if role == "image" then
                    local v1 = inst.Image:find("thumb", 1, true)

                    if not v1 then
                        local Image = inst.Image
                        local v2 = Image:match("^rbxassetid://(%d+)")
                            or Image:match("[%?&]id=(%d+)") or Image:match("^(%d+)$")
                        v1 = false

                        if v2 ~= nil then
                            v1 = Images.solid[v2] == true
                        end
                    end

                    return not v1
                end

                if role == "silhouette" then
                    return (silhouette(inst))
                end

                tint = true
            end
        end
    end

    return tint
end

local function record(a1, a2)
    -- Line: 1523
    -- upvalues: source (val), u49 (val), u44 (val), Images (val), silhouette (val), canonical (val), u97 (val)
    local v1
    local v2 = source(a2, a1.role)
    local tint = u49.tint

    if tint then
        tint = false

        if a1.ts == true then
            tint = false

            if u44[a1.role] == true then
                local inst = a1.inst
                local role = a1.role

                if role ~= "image" then
                    tint = if role ~= "silhouette" then true else silhouette(inst)
                else
                    v1 = inst.Image:find("thumb", 1, true)

                    if not v1 then
                        local Image = inst.Image
                        local v3 = Image:match("^rbxassetid://(%d+)")
                            or Image:match("[%?&]id=(%d+)") or Image:match("^(%d+)$")
                        v1 = false

                        if v3 ~= nil then
                            v1 = Images.solid[v3] == true
                        end
                    end

                    tint = not v1
                end
            end
        end
    end

    if tint then
        v2 = canonical(v2)
    end

    if a1.ts == true and u44[a1.role] then
        local v4 = typeof(v2)
        local v5 = false

        if v4 == "Color3" then
            v5 = 0.05
                <= (math.max(v2.R, v2.G, v2.B))
                    - math.min(v2.R, v2.G, v2.B)
        elseif v4 == "ColorSequence" then
            local Value
            local v6 = nil
            v1 = nil

            for i, j in v2.Keypoints, v6, v1 do
                Value = j.Value

                if 0.05
                    <= (math.max(Value.R, Value.G, Value.B))
                        - math.min(Value.R, Value.G, Value.B) then
                    u97.vivid[a1] = true
                    return v2
                end
            end
        elseif v4 == "string" then
            v5 = string.find(v2, "color", 1, true) ~= nil
        end

        u97.vivid[a1] = v5 or nil
    end

    return v2
end

local function paintRec(a1, a2)
    -- Line: 1548
    -- upvalues: u49 (val), u43 (val), paintValue (val), u44 (val), Images (val), silhouette (val), u58 (val)
    -- upvalues: backdropOf (val), link (val), finish (val)
    local light = u49.light

    if light then
        light = false

        if a1.ls == true then
            light = u43[a1.role] == true
        end
    end

    local inst = a1.inst
    local role = a1.role
    local tint = u49.tint

    if tint then
        tint = false

        if a1.ts == true then
            tint = false

            if u44[a1.role] == true then
                local inst_2 = a1.inst
                local role_2 = a1.role

                if role_2 ~= "image" then
                    tint = if role_2 ~= "silhouette" then true else silhouette(inst_2)
                else
                    local v1 = inst_2.Image:find("thumb", 1, true)

                    if not v1 then
                        local Image = inst_2.Image
                        local v2 = Image:match("^rbxassetid://(%d+)")
                            or Image:match("[%?&]id=(%d+)") or Image:match("^(%d+)$")
                        v1 = false

                        if v2 ~= nil then
                            v1 = Images.solid[v2] == true
                        end
                    end

                    tint = not v1
                end
            end
        end
    end

    local success, err, v3 = pcall(paintValue, inst, role, a2, light, tint)
    local v4 = u58
    v4[a1] = success and v3 or nil

    if light then
        local role_3 = a1.role
        v4 = true

        if role_3 ~= "text" then
            v4 = true

            if role_3 ~= "stroke" then
                v4 = true

                if role_3 ~= "image" then
                    v4 = true

                    if role_3 ~= "uistroke" then
                        v4 = true

                        if role_3 ~= "gradient" then
                            v4 = true

                            if role_3 ~= "rich" then
                                v4 = role_3 == "silhouette"
                            end
                        end
                    end
                end
            end
        end

        if v4 then
            local inst_3 = if a1.role == "uistroke" then
                a1.inst.Parent
            else
                if a1.role ~= "gradient" then a1.inst else a1.inst.Parent

            if inst_3 then
                local v5
                _, v5 = backdropOf(inst_3)

                link(a1, v5)
            end
        end
    end

    if not success then
        return a2
    end

    return finish(a2, err, a1.role)
end

local function onChange(a1)
    -- Line: 1561
    -- upvalues: same (val), u49 (val), u43 (val), put (val), u64 (val), record (val), paintRec (val)
    if not a1.live then
        return
    end

    local v1 = a1.inst[a1.prop]

    if same(v1, a1.out) then
        return
    end

    local light = u49.light

    if light then
        light = false

        if a1.ls == true then
            light = u43[a1.role] == true
        end
    end

    if light then
        if a1.hold then
            a1.pend = v1
            a1.quiet = 0

            put(a1, a1.out)

            return
        end

        local out = a1.out

        if if typeof(v1) ~= "Color3" then
            false
        else
            if typeof(out) == "Color3" then
                (math.max(math.abs(v1.R - out.R), math.abs(v1.G - out.G), (math.abs(v1.B - out.B))))
                    < 0.35
            else
                false then
            a1.hold = true
            a1.pend = v1
            a1.quiet = 0
            u64[a1] = true

            put(a1, a1.out)

            return
        end
    end

    a1.src = record(a1, v1)
    put(a1, paintRec(a1, a1.src))
end

local function release(a1) -- Line: 1589; upvalues: u64 (val), record (val)
    u64[a1] = nil
    a1.hold = false
    a1.src = record(a1, a1.pend)
    a1.pend = nil
end

local function restoreValue(a1)
    -- Line: 1596
    -- upvalues: record (val), u49 (val), u44 (val), Images (val), silhouette (val), tintValue (val), finish (val)
    local src = a1.hold and record(a1, a1.pend) or a1.src
    local tint = u49.tint

    if tint then
        tint = false

        if a1.ts == true then
            tint = false

            if u44[a1.role] == true then
                local inst = a1.inst
                local role = a1.role

                if role ~= "image" then
                    tint = if role ~= "silhouette" then true else silhouette(inst)
                else
                    local v1 = inst.Image:find("thumb", 1, true)

                    if not v1 then
                        local Image = inst.Image
                        local v2 = Image:match("^rbxassetid://(%d+)")
                            or Image:match("[%?&]id=(%d+)") or Image:match("^(%d+)$")
                        v1 = false

                        if v2 ~= nil then
                            v1 = Images.solid[v2] == true
                        end
                    end

                    tint = not v1
                end
            end
        end
    end

    if tint then
        local success, err = pcall(tintValue, a1.role, src)

        if success then
            return finish(src, err, a1.role)
        end
    end

    return src
end

local function drop(a1, a2)
    -- Line: 1607
    -- upvalues: restoreValue (val), u64 (val), u78 (val), u58 (val), u97 (val), u92 (val), u73 (val), u59 (val)
    a1.live = false

    if a1.conn then
        a1.conn:Disconnect()

        a1.conn = nil
    end

    if a1.extra then
        for i, j in a1.extra do
            j:Disconnect()
        end

        a1.extra = nil
    end

    if a2 then
        local u32 = restoreValue(a1)
        pcall(function() -- Line: 1621; upvalues: a1 (val), u32 (val)
            a1.inst[a1.prop] = u32
        end)
    end

    u64[a1] = nil
    u78[a1] = nil
    u58[a1] = nil
    u97.vivid[a1] = nil
    u97.tintOnly[a1] = nil
    u92[a1] = nil

    if a1.links then
        local v1

        for k in a1.links do
            v1 = u73[k]

            if v1 then
                v1[a1] = nil
            end
        end

        a1.links = nil
    end

    local v2 = u59[a1.inst]

    if v2 and v2[a1.prop] == a1 then
        v2[a1.prop] = nil

        if next(v2) == nil then
            u59[a1.inst] = nil
        end
    end
end

local function refresh(a1) -- Line: 1649; upvalues: put (val), paintRec (val)
    if a1.live and not a1.hold then
        put(a1, paintRec(a1, a1.src))
    end
end

local function adopt(a1, a2, a3, a4, a5)
    -- Line: 1656
    -- upvalues: u43 (val), u97 (val), record (val), u59 (val), onChange (val), put (val), paintRec (val), u78 (val)
    -- upvalues: u37 (val), u92 (val)
    local success, err = pcall(function() -- Line: 1657; upvalues: a1 (val), a2 (val)
        return a1[a2]
    end)

    if not success then
        return
    end

    local u9 = {
        live = true,
        inst = a1,
        prop = a2,
        role = a3,
        ls = a4,
        ts = a5,
        out = err,
    }

    if a4 ~= true or not u43[a3] then
        u97.tintOnly[u9] = true
    end

    u9.src = record(u9, err)
    local v1 = u59[a1]

    if not v1 then
        u59[a1] = {}
    end

    v1[a2] = u9
    u9.conn = (a1:GetPropertyChangedSignal(a2)):Connect(function() -- Line: 1674; upvalues: onChange (upval), u9 (val)
        onChange(u9)
    end)

    if a3 == "image" then
        u9.extra = {
            ((a1:GetPropertyChangedSignal("Image")):Connect(function()
                -- Line: 1679
                -- upvalues: u9 (val), put (upval), paintRec (upval)
                if u9.live then
                    if u9.hold then
                        return
                    end

                    put(u9, paintRec(u9, u9.src))
                end
            end)),
        }
    elseif a3 == "silhouette" then
        u9.extra = {
            a1.DescendantAdded:Connect(function() -- Line: 1685; upvalues: u78 (upval), u9 (val)
                u78[u9] = true
            end),
            ((a1:GetPropertyChangedSignal("Ambient")):Connect(function() -- Line: 1688; upvalues: u78 (upval), u9 (val)
                u78[u9] = true
            end)),
        }
    elseif a3 == "gradient" then
        u9.extra = {
            ((a1:GetPropertyChangedSignal("Enabled")):Connect(function()
                -- Line: 1694
                -- upvalues: a1 (val), u59 (upval), u78 (upval)
                local Parent = a1.Parent
                local v1 = Parent and u59[Parent]

                if v1 then
                    for i, j in v1 do
                        u78[j] = true
                    end
                end
            end)),
        }
    end

    local role = u9.role
    local v2 = true

    if role ~= "text" then
        v2 = true

        if role ~= "stroke" then
            v2 = true

            if role ~= "image" then
                v2 = true

                if role ~= "uistroke" then
                    v2 = true

                    if role ~= "gradient" then
                        v2 = true

                        if role ~= "rich" then
                            v2 = role == "silhouette"
                        end
                    end
                end
            end
        end
    end

    if v2 then
        v2 = a1:FindFirstAncestorWhichIsA("LayerCollector")

        if v2 and u37[v2.Name] then
            u92[u9] = true
        end
    end

    put(u9, paintRec(u9, u9.src))
end

local function claimed(a1, a2) -- Line: 1714; upvalues: u63 (val)
    local v1 = u63[a1]
    local v2 = false

    if v1 ~= nil then
        v2 = v1[a2] ~= nil
    end

    return v2
end

local function process(a1)
    -- Line: 1719
    -- upvalues: u49 (val), propsOf (val), u59 (val), scope (val), u63 (val), u38 (val), roleOf (val), u43 (val)
    -- upvalues: u44 (val), adopt (val)
    local light = u49.light or u49.tint

    if light and a1.Parent then
        local v1, v2, v3, v4
        local v5 = propsOf(a1)

        if not v5 then
            return
        end

        local v6 = u59[a1]

        if v6 then
            v3 = false

            for i, j in v5 do
                if not v6[j] then
                    v3 = true
                    break
                end
            end

            if not v3 then
                return
            end
        end

        v3, v4 = scope(a1)
        local v7 = u49.light and v3
        local v8 = u49.tint and v4

        if not v7 and not v8 then
            return
        end

        local v9 = nil
        local v10 = nil
        local v11 = a1

        for k, n in v5, v9, v10 do
            v6 = u59[v11]

            if not v6 or not v6[n] then
                v2 = u63[v11]
                v1 = false

                if v2 ~= nil then
                    v1 = v2[n] ~= nil
                end

                if not v1 and not u38.styled(v11, n) then
                    v1 = roleOf(v11, n)

                    if v1 then
                        if not v7 then
                            if v8 and u44[v1] then
                                adopt(v11, n, v1, v3, v4)
                            end
                        elseif u43[v1] or v8 and u44[v1] then
                            adopt(v11, n, v1, v3, v4)
                        end
                    end
                end
            end
        end
    end
end

local function enqueue(a1, a2) -- Line: 1756; upvalues: u97 (val), u69 (val), u65 (val)
    if a2 then
        u97.trees[a1] = true
    end

    if u69[a1] then
        return
    end

    u69[a1] = true
    table.insert(u65, a1)
end

local function enqueueAll() -- Line: 1767; upvalues: u49 (val), u33 (ref), u35 (val), u97 (val), u69 (val), u65 (val)
    local light, tint
    local v1 = {}
    local v2 = u49.gui and u49.gui:GetChildren() or {}
    local v3 = nil
    local v4 = nil

    for i, j in v2, v3, v4 do
        if j:IsA("LayerCollector") then
            light = u49.light and j:IsA("ScreenGui") and u33[j.Name] ~= nil
            tint = u49.tint and u35[j.Name] ~= true

            if light or tint then
                if not j.Enabled then
                    table.insert(u97.later, j)
                else
                    table.insert(v1, j)
                end
            end
        end
    end

    table.sort(
        v1,
        function(a1, a2) -- Line: 1782
            return (if not a1:IsA("ScreenGui") then 0 else a1.DisplayOrder)
                < (if not a2:IsA("ScreenGui") then 0 else a2.DisplayOrder)
        end
    )

    for k, n in v1 do
        u97.trees[n] = true

        if not u69[n] then
            u69[n] = true
            table.insert(u65, n)
        end
    end
end

local function queueRepaint(a1) -- Line: 1790; upvalues: u52 (val)
    if not a1.queued then
        a1.queued = true
        table.insert(u52, a1)
    end
end

local function unlinkAll() -- Line: 1797; upvalues: u77 (val), u73 (val), u59 (val), u88 (val)
    local v1 = nil
    local v2 = nil

    for i, j in u77, v1, v2 do
        for k, n in j do
            n:Disconnect()
        end

        u77[i] = nil
    end

    for m in u73 do
        u73[m] = nil
    end

    v1 = nil
    v2 = nil

    for i5, i6 in u59, v1, v2 do
        for i7, i8 in i6 do
            i8.links = nil
        end
    end

    v1 = nil
    v2 = nil

    for i9, i10 in u88, v1, v2 do
        for i11, i12 in i10 do
            i12.links = nil
        end
    end
end

local function rescope()
    -- Line: 1819
    -- upvalues: u59 (val), u49 (val), u43 (val), u44 (val), u64 (val), record (val), u52 (val), drop (val)
    -- upvalues: unlinkAll (val)
    local light, v1, v2
    local v3 = {}
    local v4 = nil
    local v5 = nil

    for i, j in u59, v4, v5 do
        v1 = nil
        v2 = nil

        for k, n in j, v1, v2 do
            light = u49.light

            if light then
                light = false

                if n.ls == true then
                    light = u43[n.role] == true
                end
            end

            if light then
                if n.hold and not light then
                    u64[n] = nil
                    n.hold = false
                    n.src = record(n, n.pend)
                    n.pend = nil
                end

                if not n.queued then
                    n.queued = true
                    table.insert(u52, n)
                end
            elseif not u49.tint or n.ts ~= true then
                table.insert(v3, n)
            elseif u44[n.role] == true then
                if n.hold and not light then
                    u64[n] = nil
                    n.hold = false
                    n.src = record(n, n.pend)
                    n.pend = nil
                end

                if not n.queued then
                    n.queued = true
                    table.insert(u52, n)
                end
            else
                table.insert(v3, n)
            end
        end
    end

    for m, i5 in v3 do
        drop(i5, true)
    end

    if not u49.light then
        unlinkAll()
    end
end

local function releaseAll()
    -- Line: 1842
    -- upvalues: u59 (val), drop (val), u64 (val), u78 (val), u92 (val), u65 (val), u97 (val), u52 (val), u53 (ref)
    -- upvalues: u58 (val), u77 (val), u73 (val), u69 (val), u88 (val)
    local v1 = {}
    local v2 = nil
    local v3 = nil

    for i, j in u59, v2, v3 do
        for k, n in j do
            table.insert(v1, n)
        end
    end

    for m, i5 in v1 do
        drop(i5, true)
    end

    table.clear(u59)
    table.clear(u64)
    table.clear(u78)
    table.clear(u92)
    table.clear(u65)
    table.clear(u97.later)
    table.clear(u97.trees)
    table.clear(u97.vivid)
    table.clear(u97.tintOnly)
    table.clear(u52)

    u53 = 1
    table.clear(u58)

    v2 = nil
    v3 = nil

    for i6, i7 in u77, v2, v3 do
        for i8, i9 in i7 do
            i9:Disconnect()
        end

        u77[i6] = nil
    end

    for i10 in u73 do
        u73[i10] = nil
    end

    for i11 in u69 do
        u69[i11] = nil
    end

    v2 = nil
    v3 = nil

    for i12, i13 in u88, v2, v3 do
        for i14, i15 in i13 do
            i15.links = nil
        end
    end
end

local function sweep() -- Line: 1883; upvalues: u59 (val), drop (val), u77 (val), u73 (val)
    local v1 = {}
    local v2 = nil
    local v3 = nil

    for i, j in u59, v2, v3 do
        if not i.Parent then
            for k, n in j do
                table.insert(v1, n)
            end
        end
    end

    for m, i5 in v1 do
        drop(i5, true)
    end

    v2 = nil
    v3 = nil

    for i6, i7 in u77, v2, v3 do
        if not i6.Parent then
            for i8, i9 in i7 do
                i9:Disconnect()
            end

            u77[i6] = nil
            u73[i6] = nil
        end
    end
end

local function applyIntensity(a1)
    -- Line: 1906
    -- upvalues: retune (val), u49 (val), u59 (val), u43 (val), u52 (val), u56 (ref)
    if retune(a1) and u49.started and u49.light then
        local light, v1, v2
        local v3 = nil
        local v4 = nil

        for i, j in u59, v3, v4 do
            v1 = nil
            v2 = nil

            for k, n in j, v1, v2 do
                light = u49.light

                if light then
                    light = false

                    if n.ls == true then
                        light = u43[n.role] == true
                    end
                end

                if light and not n.queued then
                    n.queued = true
                    table.insert(u52, n)
                end
            end
        end

        u56 = true
    end
end

local function applyTheme(a1)
    -- Line: 1920
    -- upvalues: baseTheme (val), u50 (val), u49 (val), u51 (val), releaseAll (val), u58 (val), u52 (val), u97 (val)
    -- upvalues: u44 (val), Images (val), silhouette (val), tintValue (val), enqueueAll (val), drop (val), rescope (val)
    -- upvalues: u56 (ref)
    local v1, v2, v3
    baseTheme()

    if a1 then
        local base = u50.base
        local v4 = false

        if (math.abs(a1.R - base.R)) < 0.006 then
            v4 = false

            if (math.abs(a1.G - base.G)) < 0.006 then
                v4 = (math.abs(a1.B - base.B)) < 0.006
            end
        end

        if v4 then
            a1 = nil
        end
    end

    local tint = u49.tint

    if not a1 and not tint then
        return
    end

    if a1 and tint then
        local colour = u50.colour
        v1 = false

        if (math.abs(a1.R - colour.R)) < 0.006 then
            v1 = false

            if (math.abs(a1.G - colour.G)) < 0.006 then
                v1 = (math.abs(a1.B - colour.B)) < 0.006
            end
        end

        if v1 then
            return
        end
    end

    u50.version = u50.version + 1
    u50.tag = "t" .. u50.version
    u50.glowTag = "g" .. u50.version

    if not a1 then
        u50.colour = nil
        u50.altColour = nil
        u50.canonT = false
        u50.canonA = false
    else
        v1, v2, v3 = a1:ToHSV()
        u50.colour = a1
        u50.dh = v1 - u50.h0
        u50.s1 = v2
        u50.sr = 0 < u50.s0 and v2 / u50.s0 or 0
        u50.vr = 0 < u50.v0 and v3 / u50.v0 or 0
        local v5, v6, v7 = u50.alt:ToHSV()
        u50.altColour = Color3.fromHSV((v5 + u50.dh) % 1, math.clamp(if v6 <= u50.s0 then v6 * u50.sr else if not (1 <= u50.s0) then u50.s1 + (v6 - u50.s0) / (1 - u50.s0) * (1 - u50.s1) * math.min(1, u50.sr) else v6 * u50.sr, 0, 1), (math.clamp(v7 * u50.vr, 0, 1)))
        u50.canonT = 0.05
            <= (math.max(a1.R, a1.G, a1.B))
                - math.min(a1.R, a1.G, a1.B)
            and not u51[string.format("%d,%d,%d", math.floor(a1.R * 255 + 0.5), math.floor(a1.G * 255 + 0.5), (math.floor(a1.B * 255 + 0.5)))]
        local altColour = u50.altColour
        local v8 = 0.05
            <= (math.max(altColour.R, altColour.G, altColour.B))
                - math.min(altColour.R, altColour.G, altColour.B)

        if v8 then
            local altColour_2 = u50.altColour
            v8 = not u51[string.format("%d,%d,%d", math.floor(altColour_2.R * 255 + 0.5), math.floor(altColour_2.G * 255 + 0.5), (math.floor(altColour_2.B * 255 + 0.5)))]
        end

        u50.canonA = v8
    end

    u49.tint = a1 ~= nil

    if u49.started then
        local light = u49.light or u49.tint

        if not light then
            releaseAll()
        else
            local Image, inst, role, tint_2, v9, v10

            if not tint then
                if not u49.light then
                    if not u49.light then
                        rescope()

                        if u49.tint and not tint then
                            enqueueAll()
                        end
                    else
                        v1 = {}

                        for i in u97.tintOnly do
                            table.insert(v1, i)
                        end

                        for j, k in v1 do
                            drop(k, true)
                        end

                        for n in u58 do
                            if not n.queued then
                                n.queued = true
                                table.insert(u52, n)
                            end
                        end
                    end
                elseif u49.tint then
                    v2 = nil
                    v3 = nil

                    for i8 in u97.vivid, v2, v3 do
                        tint_2 = u49.tint

                        if tint_2 then
                            tint_2 = false

                            if i8.ts == true then
                                tint_2 = false

                                if u44[i8.role] == true then
                                    inst = i8.inst
                                    role = i8.role

                                    if role ~= "image" then
                                        tint_2 = if role ~= "silhouette" then true else silhouette(inst)
                                    else
                                        v9 = inst.Image:find("thumb", 1, true)

                                        if not v9 then
                                            Image = inst.Image
                                            v10 = Image:match("^rbxassetid://(%d+)")
                                                or Image:match("[%?&]id=(%d+)") or Image:match("^(%d+)$")
                                            v9 = false

                                            if v10 ~= nil then
                                                v9 = Images.solid[v10] == true
                                            end
                                        end

                                        tint_2 = not v9
                                    end
                                end
                            end
                        end

                        if tint_2
                            and (tintValue(i8.role, i8.src)) ~= i8.src
                            and not i8.queued then
                            i8.queued = true
                            table.insert(u52, i8)
                        end
                    end

                    enqueueAll()
                elseif not u49.light then
                    rescope()

                    if u49.tint and not tint then
                        enqueueAll()
                    end
                else
                    v1 = {}

                    for m in u97.tintOnly do
                        table.insert(v1, m)
                    end

                    for i5, i6 in v1 do
                        drop(i6, true)
                    end

                    for i7 in u58 do
                        if not i7.queued then
                            i7.queued = true
                            table.insert(u52, i7)
                        end
                    end
                end
            elseif u49.tint then
                for i18 in u58 do
                    if not i18.queued then
                        i18.queued = true
                        table.insert(u52, i18)
                    end
                end
            elseif not u49.light then
                if not u49.light then
                    rescope()

                    if u49.tint and not tint then
                        enqueueAll()
                    end
                else
                    v1 = {}

                    for i9 in u97.tintOnly do
                        table.insert(v1, i9)
                    end

                    for i10, i11 in v1 do
                        drop(i11, true)
                    end

                    for i12 in u58 do
                        if not i12.queued then
                            i12.queued = true
                            table.insert(u52, i12)
                        end
                    end
                end
            elseif u49.tint then
                v2 = nil
                v3 = nil

                for i17 in u97.vivid, v2, v3 do
                    tint_2 = u49.tint

                    if tint_2 then
                        tint_2 = false

                        if i17.ts == true then
                            tint_2 = false

                            if u44[i17.role] == true then
                                inst = i17.inst
                                role = i17.role

                                if role ~= "image" then
                                    tint_2 = if role ~= "silhouette" then true else silhouette(inst)
                                else
                                    v9 = inst.Image:find("thumb", 1, true)

                                    if not v9 then
                                        Image = inst.Image
                                        v10 = Image:match("^rbxassetid://(%d+)")
                                            or Image:match("[%?&]id=(%d+)") or Image:match("^(%d+)$")
                                        v9 = false

                                        if v10 ~= nil then
                                            v9 = Images.solid[v10] == true
                                        end
                                    end

                                    tint_2 = not v9
                                end
                            end
                        end
                    end

                    if tint_2
                        and (tintValue(i17.role, i17.src)) ~= i17.src
                        and not i17.queued then
                        i17.queued = true
                        table.insert(u52, i17)
                    end
                end

                enqueueAll()
            elseif not u49.light then
                rescope()

                if u49.tint and not tint then
                    enqueueAll()
                end
            else
                v1 = {}

                for i13 in u97.tintOnly do
                    table.insert(v1, i13)
                end

                for i14, i15 in v1 do
                    drop(i15, true)
                end

                for i16 in u58 do
                    if not i16.queued then
                        i16.queued = true
                        table.insert(u52, i16)
                    end
                end
            end
        end
    end

    if u50.value then
        local value = u50.value
        local colour_2 = u50.colour or u50.base
        value.Value = colour_2
    end

    if u50.altValue then
        local altValue = u50.altValue
        local altColour_3 = u50.altColour or u50.alt
        altValue.Value = altColour_3
    end

    u56 = true
end

local function step(a1)
    -- Line: 1993
    -- upvalues: u97 (val), u65 (val), u53 (ref), u52 (val), u78 (val), u54 (ref), u55 (ref), applyTheme (val)
    -- upvalues: u95 (ref), u96 (ref), applyIntensity (val), u64 (val), record (val), put (val), paintRec (val)
    -- upvalues: u92 (val), u93 (ref), u49 (val), u43 (val), u56 (ref), u57 (ref), BindableEvent (val), u69 (val)
    -- upvalues: process (val)
    local err_3, success_4
    local v1 = u97
    local rate = v1.rate
    v1.rate = rate + ((a1 or u97.rate) - u97.rate) * u97.ease

    if #u65 > 0 or #u97.later > 0 or u53 <= #u52 then
        if not (u97.rate < u97.fast) then
            u97.boost = math.max(1, u97.boost * 0.5)
        else
            u97.boost = math.min(u97.top, u97.boost + u97.rise)
        end
    elseif next(u78) == nil then
        u97.boost = 1
    elseif not (u97.rate < u97.fast) then
        u97.boost = math.max(1, u97.boost * 0.5)
    else
        u97.boost = math.min(u97.top, u97.boost + u97.rise)
    end

    if u54 and 0.08 <= os.clock() - u55 then
        local value = u54.value
        u54 = nil
        u55 = os.clock()
        local success, err = pcall(applyTheme, value)

        if not success then
            warn("[LightMode] " .. tostring(err))
        end
    end

    if u95 then
        v1 = os.clock() - u96

        if v1 >= 0.08 then
            v1 = u95
            u95 = nil
            u96 = os.clock()
            local success_2, err_2 = pcall(applyIntensity, v1)

            if not success_2 then
                warn("[LightMode] " .. tostring(err_2))
            end
        end
    end

    v1 = u64
    local v2 = nil
    local v3 = nil

    for i in v1, v2, v3 do
        if i.live then
            i.quiet = i.quiet + 1

            if 2 <= i.quiet then
                u64[i] = nil
                i.hold = false
                i.src = record(i, i.pend)
                i.pend = nil

                put(i, paintRec(i, i.src))
            end
        else
            u64[i] = nil
        end
    end

    if next(u92) and 0.5 <= os.clock() - u93 then
        local light
        u93 = os.clock()
        v2 = nil
        v3 = nil

        for j in u92, v2, v3 do
            if j.live then
                light = u49.light

                if light then
                    light = false

                    if j.ls == true then
                        light = u43[j.role] == true
                    end
                end

                if light then
                    u78[j] = true
                end
            end
        end
    end

    if next(u78) then
        local owner, v4
        v1 = {}

        for k in u78 do
            if not k.queued then
                table.insert(v1, k)
            end
        end

        table.clear(u78)

        v2 = os.clock()

        for n, m in v1 do
            v4 = os.clock() - v2

            if 0.004 * u97.boost <= v4 then
                v4 = #v1

                for i5 = n, v4 do
                    u78[v1[i5]] = true
                end

                break
            end

            if m.claim then
                owner = m.owner

                if owner and owner.repaintEntry then
                    pcall(owner.repaintEntry, owner, m.inst, m.prop)
                end
            elseif m.live and not m.hold then
                put(m, paintRec(m, m.src))
            end
        end
    end

    if u53 <= #u52 then
        v1 = os.clock()

        while u53 <= #u52 do
            if not (os.clock() - v1 < 0.003 * u97.boost) then
                break
            end

            v2 = u52[u53]
            u53 = u53 + 1
            v2.queued = false

            if v2.live and not v2.hold then
                put(v2, paintRec(v2, v2.src))
            end
        end

        v2 = u53

        if #u52 < v2 then
            table.clear(u52)

            u53 = 1
        end
    end

    if u56 and 0.25 <= os.clock() - u57 then
        u56 = false
        u57 = os.clock()

        BindableEvent:Fire(u49.light)
    end

    local light_3 = u49.light or u49.tint

    if not light_3 then
        return
    end

    if #u65 == 0 and #u97.later == 0 then
        return
    end

    v1 = os.clock()
    v2 = 0.004 * u97.boost
    u97.memo = {}

    while os.clock() - v1 < v2 do
        v3 = table.remove(u65)

        if not v3 then
            v3 = table.remove(u97.later)

            if not v3 then
                break
            end

            u97.trees[v3] = true
            success_4, err_3 = pcall(process, v3)

            if not success_4 then
                warn("[LightMode] " .. tostring(err_3))
            end

            if u97.trees[v3] then
                u97.trees[v3] = nil

                if v3.Parent and not v3:IsA("ViewportFrame") then
                    for i6, i7 in v3:GetChildren() do
                        if not i7:IsA("GuiObject") or i7.Visible then
                            u97.trees[i7] = true

                            if not u69[i7] then
                                u69[i7] = true
                                table.insert(u65, i7)
                            end
                        else
                            table.insert(u97.later, i7)
                        end
                    end
                end
            end
        else
            u69[v3] = nil
            success_4, err_3 = pcall(process, v3)

            if not success_4 then
                warn("[LightMode] " .. tostring(err_3))
            end

            if u97.trees[v3] then
                u97.trees[v3] = nil

                if v3.Parent and not v3:IsA("ViewportFrame") then
                    for i8, i9 in v3:GetChildren() do
                        if not i9:IsA("GuiObject") or i9.Visible then
                            u97.trees[i9] = true

                            if not u69[i9] then
                                u69[i9] = true
                                table.insert(u65, i9)
                            end
                        else
                            table.insert(u97.later, i9)
                        end
                    end
                end
            end
        end
    end

    u97.memo = nil
end

function u22.enabled() -- Line: 2122; upvalues: u49 (val)
    return u49.light
end

function u22.affects(a1, a2) -- Line: 2126; upvalues: roleOf (val)
    local v1 = roleOf(a1, a2)
    local v2 = false

    if v1 ~= nil then
        v2 = false

        if v1 ~= "veil" then
            v2 = false

            if v1 ~= "veilfade" then
                v2 = v1 ~= "solid"
            end
        end
    end

    return v2
end

local function unlink(a1) -- Line: 2131; upvalues: u73 (val), u78 (val)
    if a1.links then
        local v1

        for i in a1.links do
            v1 = u73[i]

            if v1 then
                v1[a1] = nil
            end
        end

        a1.links = nil
    end

    u78[a1] = nil
end

function u22.source(a1) -- Line: 2144; upvalues: canonical (val), source (val)
    return (canonical((source(a1))))
end

function u22.alpha(a1, a2, a3) -- Line: 2148; upvalues: u49 (val), roleOf (val), scope (val), lightValue (val)
    if u49.light and type(a3) == "number" then
        local v1 = roleOf(a1, a2)

        if v1 ~= "veil" and v1 ~= "solid" then
            return a3
        end

        if not scope(a1) then
            return a3
        end

        local success, err = pcall(lightValue, a1, v1, a3)

        if success and type(err) == "number" then
            return err
        end

        return a3
    end

    return a3
end

function u22.tone(a1, a2)
    -- Line: 2166
    -- upvalues: u49 (val), u38 (val), stamp (val), toHsl (val), fromHsl (val), u94 (val), u79 (val), u80 (ref)
    local v1, v2, v3, v4, v5, v6

    if not u49.light then
        return a1
    end

    if type(a1) == "number" then
        return a1 * u38.keep
    end

    if typeof(a1) ~= "Color3" then
        return a1
    end

    if a2 == "ink" then
        v2 = (math.max(a1.R, a1.G, a1.B))
            - math.min(a1.R, a1.G, a1.B)
            < 0.12

        if not v2 then
            function v2(a1) -- Line: 253; upvalues: u94 (upval), toHsl (upval), fromHsl (upval)
                local B_2, G_2, R_2, v1, v2, v3, v4, v5, v6
                local R = a1.R
                local v7 = R <= 0.04045 and R / 12.92 or ((R + 0.055) / 1.055) ^ 2.4
                local v8 = 0.2126 * v7
                local G = a1.G
                local v9 = G <= 0.04045 and G / 12.92 or ((G + 0.055) / 1.055) ^ 2.4
                local v10 = v8 + 0.7152 * v9
                local B = a1.B
                v7 = B <= 0.04045 and B / 12.92 or ((B + 0.055) / 1.055) ^ 2.4

                if v10 + 0.0722 * v7 <= u94.fg then
                    return a1
                end

                v1, v10, v8 = toHsl(a1)
                v10 = math.min(v10, 0.7)
                local v11 = 0
                v7 = v8

                for i = 1, 14 do
                    v8 = (v11 + v7) / 2
                    v2 = fromHsl(v1, v10, v8)
                    R_2 = v2.R
                    v5 = R_2 <= 0.04045 and R_2 / 12.92 or ((R_2 + 0.055) / 1.055) ^ 2.4
                    v4 = 0.2126 * v5
                    G_2 = v2.G
                    v6 = G_2 <= 0.04045 and G_2 / 12.92 or ((G_2 + 0.055) / 1.055) ^ 2.4
                    v3 = v4 + 0.7152 * v6
                    B_2 = v2.B
                    v5 = B_2 <= 0.04045 and B_2 / 12.92 or ((B_2 + 0.055) / 1.055) ^ 2.4

                    if not (v3 + 0.0722 * v5 <= u94.fg) then
                        v7 = v8
                    else
                        v11 = v8
                    end
                end

                return fromHsl(v1, v10, v11)
            end

            v3 = string.format("%s%.4f,%.4f,%.4f", "d", a1.R, a1.G, a1.B)
            v1 = u79[v3]

            if not v1 then
                v1 = v2(a1)

                if u80 > 4000 then
                    table.clear(u79)

                    u80 = 0
                end

                u79[v3] = v1
                u80 = u80 + 1
            end
        else
            function v2(a1) -- Line: 246; upvalues: toHsl (upval), fromHsl (upval), u94 (upval)
                local v1, v2, v3 = toHsl(a1)
                return fromHsl(v1, v2, u94.lo + (u94.hi - u94.lo) * (1 - v3))
            end

            v3 = string.format("%s%.4f,%.4f,%.4f", "i", a1.R, a1.G, a1.B)
            v1 = u79[v3]

            if not v1 then
                v4, v5, v6 = toHsl(a1)
                v1 = fromHsl(v4, v5, u94.lo + (u94.hi - u94.lo) * (1 - v6))

                if u80 > 4000 then
                    table.clear(u79)

                    u80 = 0
                end

                u79[v3] = v1
                u80 = u80 + 1
            end
        end

        return (stamp(a1, v1, "text"))
    end

    if a2 == "deep" then
        function v2(a1) -- Line: 253; upvalues: u94 (upval), toHsl (upval), fromHsl (upval)
            local B_2, G_2, R_2, v1, v2, v3, v4, v5, v6
            local R = a1.R
            local v7 = R <= 0.04045 and R / 12.92 or ((R + 0.055) / 1.055) ^ 2.4
            local v8 = 0.2126 * v7
            local G = a1.G
            local v9 = G <= 0.04045 and G / 12.92 or ((G + 0.055) / 1.055) ^ 2.4
            local v10 = v8 + 0.7152 * v9
            local B = a1.B
            v7 = B <= 0.04045 and B / 12.92 or ((B + 0.055) / 1.055) ^ 2.4

            if v10 + 0.0722 * v7 <= u94.fg then
                return a1
            end

            v1, v10, v8 = toHsl(a1)
            v10 = math.min(v10, 0.7)
            local v11 = 0
            v7 = v8

            for i = 1, 14 do
                v8 = (v11 + v7) / 2
                v2 = fromHsl(v1, v10, v8)
                R_2 = v2.R
                v5 = R_2 <= 0.04045 and R_2 / 12.92 or ((R_2 + 0.055) / 1.055) ^ 2.4
                v4 = 0.2126 * v5
                G_2 = v2.G
                v6 = G_2 <= 0.04045 and G_2 / 12.92 or ((G_2 + 0.055) / 1.055) ^ 2.4
                v3 = v4 + 0.7152 * v6
                B_2 = v2.B
                v5 = B_2 <= 0.04045 and B_2 / 12.92 or ((B_2 + 0.055) / 1.055) ^ 2.4

                if not (v3 + 0.0722 * v5 <= u94.fg) then
                    v7 = v8
                else
                    v11 = v8
                end
            end

            return fromHsl(v1, v10, v11)
        end

        v3 = string.format("%s%.4f,%.4f,%.4f", "d", a1.R, a1.G, a1.B)
        v1 = u79[v3]

        if not v1 then
            v1 = v2(a1)

            if u80 > 4000 then
                table.clear(u79)

                u80 = 0
            end

            u79[v3] = v1
            u80 = u80 + 1
        end

        return (stamp(a1, v1, "text"))
    end

    function v2(a1) -- Line: 246; upvalues: toHsl (upval), fromHsl (upval), u94 (upval)
        local v1, v2, v3 = toHsl(a1)
        return fromHsl(v1, v2, u94.lo + (u94.hi - u94.lo) * (1 - v3))
    end

    v3 = string.format("%s%.4f,%.4f,%.4f", "i", a1.R, a1.G, a1.B)
    v1 = u79[v3]

    if not v1 then
        v4, v5, v6 = toHsl(a1)
        v1 = fromHsl(v4, v5, u94.lo + (u94.hi - u94.lo) * (1 - v6))

        if u80 > 4000 then
            table.clear(u79)

            u80 = 0
        end

        u79[v3] = v1
        u80 = u80 + 1
    end

    return (stamp(a1, v1, "surface"))
end

function u22.paint(a1, a2, a3, a4)
    -- Line: 2184
    -- upvalues: roleOf (val), source (val), u49 (val), scope (val), u43 (val), u44 (val), Images (val)
    -- upvalues: silhouette (val), canonical (val), paintValue (val), u88 (val), backdropOf (val), link (val)
    -- upvalues: finish (val)
    local v1 = roleOf(a1, a2)
    local v2 = source(a3, v1)
    local light = u49.light or u49.tint

    if light and v1 and v1 ~= "veil" and v1 ~= "veilfade" and v1 ~= "solid" then
        local v3, v4 = scope(a1)
        local light_2 = u49.light and v3 and u43[v1] == true
        local tint = u49.tint

        if tint then
            tint = v4

            if tint then
                tint = false

                if u44[v1] == true then
                    if v1 ~= "image" then
                        tint = if v1 ~= "silhouette" then true else silhouette(a1)
                    else
                        local v5 = a1.Image:find("thumb", 1, true)

                        if not v5 then
                            local Image = a1.Image
                            local v6 = Image:match("^rbxassetid://(%d+)")
                                or Image:match("[%?&]id=(%d+)") or Image:match("^(%d+)$")
                            v5 = false

                            if v6 ~= nil then
                                v5 = Images.solid[v6] == true
                            end
                        end

                        tint = not v5
                    end
                end
            end
        end

        if not light_2 and not tint then
            return v2
        end

        if tint then
            v2 = canonical(v2)
        end

        local success, err = pcall(paintValue, a1, v1, v2, light_2, tint)

        if a4 and light_2 then
            v4 = u88[a1]

            if not v4 then
                u88[a1] = {}
            end

            v3 = v4[a2]

            if not v3 then
                v4[a2] = {claim = true, inst = a1, prop = a2}
            end

            v3.owner = a4
            v3.role = v1
            local role = v3.role
            local v7 = true

            if role ~= "text" then
                v7 = true

                if role ~= "stroke" then
                    v7 = true

                    if role ~= "image" then
                        v7 = true

                        if role ~= "uistroke" then
                            v7 = true

                            if role ~= "gradient" then
                                v7 = true

                                if role ~= "rich" then
                                    v7 = role == "silhouette"
                                end
                            end
                        end
                    end
                end
            end

            if v7 then
                local inst = if v3.role == "uistroke" then
                    v3.inst.Parent
                else
                    if v3.role ~= "gradient" then v3.inst else v3.inst.Parent

                if inst then
                    local v8
                    _, v8 = backdropOf(inst)

                    link(v3, v8)
                end
            end
        end

        if not success then
            return v2
        end

        return finish(v2, err, v1)
    end

    return v2
end

function u22.claim(a1, a2) -- Line: 2221; upvalues: u63 (val), u59 (val), drop (val)
    local v1 = u63[a1]

    if not v1 then
        u63[a1] = {}
    end

    v1[a2] = (v1[a2] or 0) + 1
    v1 = u59[a1]
    local v2 = v1 and v1[a2]

    if v2 then
        drop(v2, true)
    end
end

function u22.unclaim(a1, a2)
    -- Line: 2235
    -- upvalues: u63 (val), u88 (val), u73 (val), u78 (val), u49 (val), u69 (val), u65 (val)
    local v1 = u63[a1]

    if v1 and v1[a2] then
        v1[a2] = v1[a2] - 1

        if v1[a2] <= 0 then
            v1[a2] = nil
        end
    end

    v1 = u63[a1]
    local v2 = false

    if v1 ~= nil then
        v2 = v1[a2] ~= nil
    end

    if not v2 then
        v2 = u88[a1]
        local v3 = v2 and v2[a2]

        if v3 then
            if v3.links then
                local v4

                for i in v3.links do
                    v4 = u73[i]

                    if v4 then
                        v4[v3] = nil
                    end
                end

                v3.links = nil
            end

            u78[v3] = nil
            v2[a2] = nil
        end

        local light = u49.light or u49.tint

        if light then
            if u69[a1] then
                return
            end

            u69[a1] = true
            table.insert(u65, a1)
        end
    end
end

function u22.retone(a1) -- Line: 2256; upvalues: u59 (val), drop (val), u49 (val), u69 (val), u65 (val)
    local v1 = u59[a1]

    if v1 then
        local v2 = {}

        for i, j in v1 do
            table.insert(v2, j)
        end

        for k, n in v2 do
            drop(n, true)
        end
    end

    local light = u49.light or u49.tint

    if light then
        if u69[a1] then
            return
        end

        u69[a1] = true
        table.insert(u65, a1)
    end
end

function u22.token(a1, a2, a3)
    -- Line: 2272
    -- upvalues: mapSequence (val), soften (val), u49 (val), BindableEvent (val)
    local Attribute = a1:GetAttribute(a2)

    if Attribute == nil then
        return
    end

    local u15 = a3

    if u15 == nil and typeof(Attribute) == "ColorSequence" then
        u15 = mapSequence(Attribute, soften)
    end

    if u15 == nil then
        return
    end

    BindableEvent.Event:Connect(function()
        -- Line: 2284
        -- upvalues: a1 (val), a2 (val), u49 (upval), u15 (ref), Attribute (val)
        a1:SetAttribute(a2, if not u49.light then Attribute else u15)
    end)

    a1:SetAttribute(a2, if not u49.light then Attribute else u15)
end

function u22.set(a1)
    -- Line: 2291
    -- upvalues: u49 (val), u95 (ref), retune (val), rescope (val), enqueueAll (val), releaseAll (val)
    -- upvalues: BindableEvent (val)
    local v1

    if a1 == true == u49.light then
        return
    end

    if u95 then
        retune(u95)

        u95 = nil
    end

    u49.light = v1

    if u49.started then
        local light = u49.light or u49.tint

        if not light then
            releaseAll()
        else
            rescope()

            if v1 then
                enqueueAll()
            end
        end
    end

    BindableEvent:Fire(v1)
end

function u22.setIntensity(a1) -- Line: 2314; upvalues: u49 (val), u95 (ref), retune (val)
    local v1 = tonumber(a1)

    if v1 == nil or v1 ~= v1 then
        v1 = 0.8
    end

    v1 = math.clamp(v1, 0, 1)

    if u49.started and u49.light then
        u95 = v1
        return
    end

    u95 = nil
    retune(v1)
end

function u22.encode(a1) -- Line: 2328
    if typeof(a1) ~= "Color3" then
        return false
    end

    return math.floor(a1.R * 255 + 0.5) * 65536
        + math.floor(a1.G * 255 + 0.5) * 256
        + math.floor(a1.B * 255 + 0.5)
end

function u22.decode(a1) -- Line: 2335
    if typeof(a1) == "Color3" then
        return a1
    end

    if type(a1) == "number" and a1 == a1 and not (a1 < 0) and not (a1 > 16777215) then
        local v1 = math.floor(a1)
        return Color3.fromRGB(math.floor(v1 / 65536) % 256, math.floor(v1 / 256) % 256, v1 % 256)
    end

    return nil
end

function u22.setTheme(a1) -- Line: 2346; upvalues: u54 (ref), u22 (val)
    u54 = {value = u22.decode(a1)}
end

function u22.defaultTheme() -- Line: 2350; upvalues: baseTheme (val), u50 (val)
    baseTheme()
    return u50.base
end

function u22.theme() -- Line: 2355; upvalues: baseTheme (val), u50 (val)
    baseTheme()
    return u50.colour or u50.base
end

function u22.themed(a1)
    -- Line: 2360
    -- upvalues: u50 (val), u49 (val), u51 (val), shift (val), u79 (val), u80 (ref), teamColour (val)
    local altColour, base, v1

    if typeof(a1) ~= "Color3" then
        return a1
    end

    if u50.canonT then
        local colour = u50.colour
        v1 = false

        if (math.abs(a1.R - colour.R)) < 0.006 then
            v1 = false

            if (math.abs(a1.G - colour.G)) < 0.006 then
                v1 = (math.abs(a1.B - colour.B)) < 0.006
            end
        end

        if v1 then
            base = u50.base
        elseif not u50.canonA then
            base = a1
        else
            altColour = u50.altColour
            v1 = false

            if (math.abs(a1.R - altColour.R)) < 0.006 then
                v1 = false

                if (math.abs(a1.G - altColour.G)) < 0.006 then
                    v1 = (math.abs(a1.B - altColour.B)) < 0.006
                end
            end

            base = if not v1 then a1 else u50.alt
        end
    elseif not u50.canonA then
        base = a1
    else
        altColour = u50.altColour
        v1 = false

        if (math.abs(a1.R - altColour.R)) < 0.006 then
            v1 = false

            if (math.abs(a1.G - altColour.G)) < 0.006 then
                v1 = (math.abs(a1.B - altColour.B)) < 0.006
            end
        end

        base = if not v1 then a1 else u50.alt
    end

    if not u49.tint then
        return base
    end

    local tag = u50.tag
    local u73 = 0.45

    local function v2(a1) -- Line: 490; upvalues: u73 (val), u50 (upval), u51 (upval), shift (upval)
        local v1
        local v2 = a1

        if (math.min(a1.R, a1.G, a1.B)) < 0
            or 1 < (math.max(a1.R, a1.G, a1.B)) then
            v2 = Color3.new(math.clamp(a1.R, 0, 1), math.clamp(a1.G, 0, 1), (math.clamp(a1.B, 0, 1)))
        end

        local v3 = 0.05
            <= (math.max(v2.R, v2.G, v2.B))
                - math.min(v2.R, v2.G, v2.B)

        if v3 then
            local v4
            v3, v4 = v2:ToHSV()

            if v4 < 0.12 then
                v1 = false
            elseif not (u73 < v4) then
                v4 = v3 - u50.h0

                if v4 > 0.5 then
                    v4 = v4 - 1
                elseif v4 < -0.5 then
                    v4 = v4 + 1
                end

                v1 = false

                if v4 >= -0.06111111111111111 then
                    v1 = v4 <= 0.025
                end
            else
                v1 = false
            end
        else
            v1 = false
        end

        if v1
            and not u51[string.format("%d,%d,%d", math.floor(v2.R * 255 + 0.5), math.floor(v2.G * 255 + 0.5), (math.floor(v2.B * 255 + 0.5)))] then
            return shift(v2)
        end

        return a1
    end

    local v3 = string.format("%s%.4f,%.4f,%.4f", tag, base.R, base.G, base.B)
    v1 = u79[v3]

    if not v1 then
        v1 = v2(base)

        if u80 > 4000 then
            table.clear(u79)

            u80 = 0
        end

        u79[v3] = v1
        u80 = u80 + 1
    end

    if v1 ~= base and teamColour(base) then
        return base
    end

    return v1
end

function u22.start(a1, a2)
    -- Line: 2367
    -- upvalues: u49 (val), RunService (val), u33 (ref), u34 (val), u35 (val), u36 (val), u37 (val), u38 (val)
    -- upvalues: baseTheme (val), u69 (val), u65 (val), step (val), sweep (val), enqueueAll (val)
    if not u49.started and RunService:IsClient() then
        local v1, v2, v3
        local v4 = a2 or {}
        u33 = v4.roots or {}

        for i, j in v4.skip or {} do
            u34[j] = true
        end

        local tintSkip = v4.tintSkip or {}
        local v5 = nil
        local v6 = nil
        local v7 = a1

        for k, n in tintSkip, v5, v6 do
            v1, v2 = string.match(n, "^(.+)/(.+)$")

            if not v1 then
                u35[n] = true
            else
                v3 = u35[v2]

                if v3 == nil then
                    u35[v2] = {}
                end

                if type(v3) == "table" then
                    v3[v1] = true
                end
            end
        end

        for m, i5 in v4.keep or {} do
            u36[i5] = true
        end

        for i6, i7 in v4.overlay or {} do
            u37[i7] = true
        end

        for i8, i9 in v4.solid or {} do
            u38.names[i9] = true
        end

        for i10, i11 in v4.skipTags or {} do
            u38.skips[i11] = true
        end

        baseTheme()

        u49.started = true
        u49.gui = v7

        v7.DescendantAdded:Connect(function(a1) -- Line: 2406; upvalues: u49 (upval), u69 (upval), u65 (upval)
            local light = u49.light or u49.tint

            if light then
                if u69[a1] then
                    return
                end

                u69[a1] = true
                table.insert(u65, a1)
            end
        end)

        RunService.Heartbeat:Connect(step)

        task.spawn(function() -- Line: 2412; upvalues: u49 (upval), sweep (upval)
            local light

            while true do
                task.wait(5)

                light = u49.light or u49.tint

                if light then
                    sweep()
                end
            end
        end)

        local light = u49.light or u49.tint

        if light then
            enqueueAll()
        end
    end
end

return u22