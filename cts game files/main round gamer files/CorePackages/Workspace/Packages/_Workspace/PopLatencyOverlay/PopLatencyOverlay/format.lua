-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.PopLatencyOverlay.PopLatencyOverlay.format
-- Decompile time: 143.85 ms

local u0 = {" ", "▁", "▂", "▃", "▄", "▅", "▆", "▇", "█"}
local v1 = Color3.fromRGB(14, 14, 18)
local u19 = Color3.fromRGB(70, 180, 200)
local u24 = Color3.fromRGB(255, 255, 255)
local u29 = Color3.fromRGB(140, 140, 150)
local u34 = Color3.fromRGB(200, 200, 220)
local v2 = Color3.fromRGB(220, 90, 90)
local u44 = Color3.fromRGB(80, 220, 100)
local u49 = Color3.fromRGB(220, 200, 80)
local u54 = Color3.fromRGB(220, 80, 80)
local u59 = Color3.fromRGB(110, 110, 120)

local function rgbTag(a1) -- Line: 54; types: a1: userdata
    return string.format("rgb(%d,%d,%d)", math.floor(a1.R * 255), math.floor(a1.G * 255), (math.floor(a1.B * 255)))
end

local function colorTag(a1, a2) -- Line: 58; types: a1: userdata, a2: string
    return string.format("<font color=\"%s\">%s</font>", string.format("rgb(%d,%d,%d)", math.floor(a1.R * 255), math.floor(a1.G * 255), (math.floor(a1.B * 255))), a2)
end

local function glyphPad(a1) -- Line: 68; types: a1: number
    return "<font transparency=\"1\">" .. (string.rep("█", a1)) .. "</font>"
end

local function cellPad(a1, a2) -- Line: 75; upvalues: u59 (val); types: a1: number, a2: boolean?
    if a2 then
        return "<font transparency=\"1\">" .. (string.rep("█", a1)) .. "</font>"
    end

    return (string.format("<font color=\"%s\">%s</font>", string.format("rgb(%d,%d,%d)", math.floor(u59.R * 255), math.floor(u59.G * 255), (math.floor(u59.B * 255))), (string.rep(" ", a1))))
end

local function bar(a1)
    -- Line: 79
    -- upvalues: colorTag (val), u59 (val), u44 (val), u49 (val), u54 (val)
    -- types: a1: number
    if a1 < 0 then
        return colorTag(u59, string.rep("░", 18))
    end

    local v1 = math.max(1, (math.min(18, (math.floor((math.min(a1 / 300, 1)) * 18 + 0.5)))))
    local v2 = if not (a1 < 0) then
        if not (a1 < 30) then if not (a1 < 80) then u54 else u49 else u44
    else
        u59
    local v3 = string.rep("█", v1)
    local v4 = string.format("<font color=\"%s\">%s</font>", string.format("rgb(%d,%d,%d)", math.floor(v2.R * 255), math.floor(v2.G * 255), (math.floor(v2.B * 255))), v3)
    local v5 = string.rep("▒", 18 - v1)

    return v4
        .. string.format("<font color=\"%s\">%s</font>", string.format("rgb(%d,%d,%d)", math.floor(u59.R * 255), math.floor(u59.G * 255), (math.floor(u59.B * 255))), v5)
end

local function sparkline(a1, a2)
    -- Line: 91
    -- upvalues: u59 (val), colorTag (val), u0 (val), u44 (val), u49 (val), u54 (val)
    -- types: a1: table, a2: boolean?
    if a1 and #a1 ~= 0 then
        local v1, v2, v3, v4
        local v5 = 1

        for i, v in ipairs(a1) do
            if v >= 0 and v5 < v then
                v5 = v
            end
        end

        local v6 = 12 - #a1
        local v7 = {}

        if v6 > 0 then
            local v8

            if not a2 then
                local v9 = string.rep(" ", v6)
                v8 = string.format("<font color=\"%s\">%s</font>", string.format("rgb(%d,%d,%d)", math.floor(u59.R * 255), math.floor(u59.G * 255), (math.floor(u59.B * 255))), v9)
            else
                v8 = "<font transparency=\"1\">" .. (string.rep("█", v6)) .. "</font>"
            end

            table.insert(v7, v8)
        end

        local v10 = a2

        for i2, i3 in ipairs(a1) do
            if not (i3 < 0) then
                v1 = math.min(#u0, (math.max(1, (math.floor(i3 / v5 * (#u0 - 1) + 1)))))

                if v1 ~= 1 or not v10 then
                    v3 = if not (i3 < 0) then
                        if not (i3 < 30) then if not (i3 < 80) then u54 else u49 else u44
                    else
                        u59
                    v4 = u0[v1]
                    v2 = string.format("<font color=\"%s\">%s</font>", string.format("rgb(%d,%d,%d)", math.floor(v3.R * 255), math.floor(v3.G * 255), (math.floor(v3.B * 255))), v4)
                else
                    v2 = "<font transparency=\"1\">" .. (string.rep("█", 1)) .. "</font>"
                end

                table.insert(v7, v2)
            else
                table.insert(v7, (colorTag(u59, if not v10 then "×" else "░")))
            end
        end

        return table.concat(v7)
    end

    if a2 then
        return "<font transparency=\"1\">" .. (string.rep("█", 12)) .. "</font>"
    end

    return (string.format("<font color=\"%s\">%s</font>", string.format("rgb(%d,%d,%d)", math.floor(u59.R * 255), math.floor(u59.G * 255), (math.floor(u59.B * 255))), (string.rep(" ", 12))))
end

local function committedHistory(a1) -- Line: 128; types: a1: table
    local v1
    local v2 = nil
    local v3 = #a1

    for i = 1, v3 do
        v1 = a1[i]

        if v1 and v1 >= 0 then
            v2 = i
            break
        end
    end

    if not v2 then
        return {}
    end

    v3 = {}
    local v4 = #a1

    for j = v2, v4 do
        v3[#v3 + 1] = a1[j]
    end

    return v3
end

local function historyStats(a1) -- Line: 150; types: a1: table
    local v1 = 0
    local v2 = 0
    local v3 = 0

    for i, v in ipairs(a1) do
        if not (v < 0) then
            v2 = v2 + v
            v3 = v3 + 1
        else
            v1 = v1 + 1
        end
    end

    local v4 = 0

    if v3 >= 2 then
        local v5 = v2 / v3
        local v6 = 0

        for i2, i3 in ipairs(a1) do
            if i3 >= 0 then
                v6 = v6 + (i3 - v5) * (i3 - v5)
            end
        end

        v4 = math.sqrt(v6 / v3)
    end

    return #a1, v1, v4
end

local function historyMedian(a1) -- Line: 178; types: a1: table
    local v1 = {}

    for i, v in ipairs(a1) do
        if v >= 0 then
            v1[#v1 + 1] = v
        end
    end

    if #v1 == 0 then
        return nil
    end

    table.sort(v1)

    local v2 = #v1

    if v2 % 2 == 1 then
        return v1[(v2 + 1) // 2]
    end

    return (v1[v2 // 2] + v1[v2 // 2 + 1]) / 2
end

local function statsCell(a1)
    -- Line: 231
    -- upvalues: historyStats (val), colorTag (val), u59 (val), u44 (val), u54 (val), u49 (val)
    -- types: a1: table
    local v1, v2, v3 = historyStats(a1)

    if v1 == 0 then
        return colorTag(u59, (((string.format("%-" .. 11 .. "s", "—"):gsub("&", "&amp;")):gsub("<", "&lt;")):gsub(">", "&gt;")))
    end

    local v4 = math.floor(v2 / v1 * 100 + 0.5)

    return colorTag(not (v2 ~= 0) and u44 or v4 >= 25 and u54 or u49, (((string.format("%-" .. 11 .. "s", (string.format("%d%% ±%dms", v4, (math.floor(v3 + 0.5))))):gsub("&", "&amp;")):gsub("<", "&lt;")):gsub(">", "&gt;")))
end

local function rttCell(a1)
    -- Line: 246
    -- upvalues: colorTag (val), u59 (val), u44 (val), u49 (val), u54 (val)
    -- types: a1: number?
    if a1 and not (a1 < 0) then
        return colorTag(if not (a1 < 0) then if not (a1 < 30) then if not (a1 < 80) then u54 else u49 else u44 else u59, ((((string.format("%" .. 8 .. "s", string.format("%.1fms", a1))):gsub("&", "&amp;")):gsub("<", "&lt;")):gsub(">", "&gt;")))
    end

    return colorTag(u59, (string.rep(" ", 7)) .. "—")
end

local function timeoutCell() -- Line: 262; upvalues: colorTag (val), u59 (val)
    return colorTag(u59, (((string.format("%" .. 8 .. "s", "timeout"):gsub("&", "&amp;")):gsub("<", "&lt;")):gsub(">", "&gt;")))
end

local function formatInterval(a1) -- Line: 268; types: a1: number
    if a1 and not (a1 <= 0) then
        local v1 = math.floor(a1 / 1000 + 0.5)

        if v1 < 60 then
            return string.format("%ds", v1)
        end

        local v2 = v1 / 60

        if v2 == math.floor(v2) then
            return string.format("%dm", v2)
        end

        return string.format("%.1fm", v2)
    end

    return "?"
end

local function formatElapsed(a1) -- Line: 285; types: a1: number
    local v1 = math.max(0, (math.floor(a1)))
    return string.format("%d:%02d:%02d", math.floor(v1 / 3600), math.floor(v1 % 3600 / 60), v1 % 60)
end

local function formatIp(a1) -- Line: 295; types: a1: string
    local v1 = {}

    for i in a1:gmatch("[^.]+") do
        table.insert(v1, (string.format("%3s", i)))
    end

    return table.concat(v1, ".")
end

local function separator(a1) -- Line: 303; upvalues: colorTag (val), u19 (val); types: a1: number?
    return colorTag(u19, string.rep("─", a1 or 96))
end

local function vipCell(a1, a2, a3, a4)
    -- Line: 312
    -- upvalues: formatIp (val), colorTag (val), u29 (val)
    -- types: a1: string, a2: number?, a3: boolean, a4: number?
    local v1 = a4 or 20
    local v2 = ":"
    local v3 = a2 and a2 > 0 and a2 or 3478
    local v4 = v2 .. tostring(v3)

    if a3 then
        local v5 = v1 - #v4 - 2

        if not (#a1 <= v5) then
            local v6
            v3 = v5 - 1
            local v7 = math.ceil(v3 / 2)
            local v8 = a1:sub(1, v7)
            local v9 = a1:sub(#a1 - (v3 - v7) + 1)
            local v10 = v8:match("^(.*:)[^:]*$")

            if v10 then
                v6 = #v10 * 2

                if #v8 <= v6 then
                    v8 = v10
                end
            end

            v6 = v9:match("^[^:]*(:.*)$")

            if v6 then
                local v11 = #v6 * 2

                if #v9 <= v11 then
                    v9 = v6
                end
            end

            v2 = "[" .. v8 .. "~" .. v9 .. "]" .. v4
        else
            v2 = "[" .. a1 .. "]" .. v4
        end
    else
        v2 = (formatIp(a1)) .. v4
    end

    return colorTag(u29, ((((v2 .. string.rep(" ", (math.max(0, v1 - (utf8.len(v2) or #v2))))):gsub("&", "&amp;")):gsub("<", "&lt;")):gsub(">", "&gt;")))
end

local u85 = "    └ v6" .. string.rep(" ", 6)
local u91 = "    └ v6 dbg" .. string.rep(" ", 2)

local function ipv6DeltaCell(a1, a2) -- Line: 353; upvalues: u44 (val), u54 (val); types: a1: number?, a2: number?
    if a1 and a2 then
        local v1 = a1 - a2
        local v2 = v1 <= 0 and u44 or u54
        local v3 = ((string.format("Δ %+.1fms", v1):gsub("&", "&amp;")):gsub("<", "&lt;")):gsub(">", "&gt;")

        return "   "
            .. string.format("<font color=\"%s\">%s</font>", string.format("rgb(%d,%d,%d)", math.floor(v2.R * 255), math.floor(v2.G * 255), (math.floor(v2.B * 255))), v3)
    end

    return ""
end

local function renderIpv6Row(a1, a2, a3)
    -- Line: 366
    -- upvalues: committedHistory (val), historyMedian (val), rttCell (val), u59 (val), u29 (val), u91 (val), u85 (val)
    -- upvalues: statsCell (val), vipCell (val), bar (val), sparkline (val), u44 (val), u54 (val)
    -- types: a2: number?, a3: number
    local v1, v2, v3, v4
    local v5 = committedHistory(
        a1.history or {}
    )
    local v6 = false

    if a1.rttMs ~= nil then
        v6 = 0 <= a1.rttMs
    end

    local v7 = v6 and historyMedian(v5) or nil

    if not v6 then
        v2 = nil
    else
        v3 = 0
        local v8 = 0

        for i, v in ipairs(v5) do
            if v >= 0 then
                v3 = v3 + v
                v8 = v8 + 1
            end
        end

        v2 = (if v8 ~= 0 then v3 / v8 else nil) or nil
    end

    if not v6 then
        v4 = ((string.format("%" .. 8 .. "s", "timeout"):gsub("&", "&amp;")):gsub("<", "&lt;")):gsub(">", "&gt;")
        v3 = string.format("<font color=\"%s\">%s</font>", string.format("rgb(%d,%d,%d)", math.floor(u59.R * 255), math.floor(u59.G * 255), (math.floor(u59.B * 255))), v4)
    else
        v3 = rttCell(a1.rttMs)

        if not v3 then
            v4 = ((string.format("%" .. 8 .. "s", "timeout"):gsub("&", "&amp;")):gsub("<", "&lt;")):gsub(">", "&gt;")
            v3 = string.format("<font color=\"%s\">%s</font>", string.format("rgb(%d,%d,%d)", math.floor(u59.R * 255), math.floor(u59.G * 255), (math.floor(u59.B * 255))), v4)
        end
    end

    local v9 = u29
    local v10 = a1.debug and u91 or u85
    v4 = string.format("<font color=\"%s\">%s</font>", string.format("rgb(%d,%d,%d)", math.floor(v9.R * 255), math.floor(v9.G * 255), (math.floor(v9.B * 255))), v10)
    v9 = rttCell(v7)
    local v11 = rttCell(v2)
    local v12 = statsCell(v5)
    local v13 = vipCell(tostring(a1.ipString or "?"), tonumber(a1.port), true, a3)
    local v14 = bar(v7 or -1)
    local v15 = sparkline(v5, true)

    if not v7 then
        v1 = ""
    elseif a2 then
        local v16 = v7 - a2
        local v17 = v16 <= 0 and u44 or u54
        local v18 = ((string.format("Δ %+.1fms", v16):gsub("&", "&amp;")):gsub("<", "&lt;")):gsub(">", "&gt;")
        v1 = "   "
            .. string.format("<font color=\"%s\">%s</font>", string.format("rgb(%d,%d,%d)", math.floor(v17.R * 255), math.floor(v17.G * 255), (math.floor(v17.B * 255))), v18)
    else
        v1 = ""
    end

    return v4
        .. v9
            .. " "
                .. v11
                    .. " "
                        .. v3
                            .. "   "
                                .. v12 .. "   " .. v13 .. "   " .. v14 .. "   " .. v15 .. v1
end

local function renderPopRows(a1, a2, a3, a4, a5, a6)
    -- Line: 393
    -- upvalues: u24 (val), u29 (val), rttCell (val), u59 (val), statsCell (val), formatIp (val), bar (val)
    -- upvalues: sparkline (val), renderIpv6Row (val)
    -- types: a1: table, a3: string, a4: boolean, a5: number, a6: boolean
    local v1, v2
    local v3 = tostring(a2.popCode or "?")
    local v4 = tostring(a2.ipString or "—")
    local v5 = a4 and u24 or u29
    local v6 = ((string.format("%-10s", v3):gsub("&", "&amp;")):gsub("<", "&lt;")):gsub(">", "&gt;")
    local v7 = string.format("<font color=\"%s\">%s</font>", string.format("rgb(%d,%d,%d)", math.floor(v5.R * 255), math.floor(v5.G * 255), (math.floor(v5.B * 255))), v6)
    v5 = rttCell(a4 and a2.__med or nil)
    local v8 = rttCell(a4 and a2.__avg or nil)

    if not a4 then
        v2 = ((string.format("%" .. 8 .. "s", "timeout"):gsub("&", "&amp;")):gsub("<", "&lt;")):gsub(">", "&gt;")
        v1 = string.format("<font color=\"%s\">%s</font>", string.format("rgb(%d,%d,%d)", math.floor(u59.R * 255), math.floor(u59.G * 255), (math.floor(u59.B * 255))), v2)
    else
        v1 = rttCell(a2.rttMs)

        if not v1 then
            v2 = ((string.format("%" .. 8 .. "s", "timeout"):gsub("&", "&amp;")):gsub("<", "&lt;")):gsub(">", "&gt;")
            v1 = string.format("<font color=\"%s\">%s</font>", string.format("rgb(%d,%d,%d)", math.floor(u59.R * 255), math.floor(u59.G * 255), (math.floor(u59.B * 255))), v2)
        end
    end

    v2 = statsCell(a2.__hist)
    local v9 = tonumber(a2.port)
    local v10 = ":" .. tostring(v9 and v9 > 0 and v9 or 3478)
    local v11 = (formatIp(v4)) .. v10
    local v12 = utf8.len(v11) or #v11
    local v13 = (((v11 .. string.rep(" ", (math.max(0, (a5 or 20) - v12)))):gsub("&", "&amp;")):gsub("<", "&lt;")):gsub(">", "&gt;")

    table.insert(a1, a3 .. " " .. v7 .. v5 .. " " .. v8 .. " " .. v1 .. "   " .. v2 .. "   " .. (string.format("<font color=\"%s\">%s</font>", string.format("rgb(%d,%d,%d)", math.floor(u29.R * 255), math.floor(u29.G * 255), (math.floor(u29.B * 255))), v13)) .. "   " .. (bar(a4 and a2.__sort or -1)) .. "   " .. sparkline(a2.__hist, a6))

    if a2.v6 then
        table.insert(a1, (renderIpv6Row(a2.v6, a4 and a2.__med or nil, a5)))
    end
end

local function prepareRows(a1) -- Line: 427; upvalues: committedHistory (val), historyMedian (val); types: a1: table
    local __med, v1, v2, v3
    local v4 = {}
    local v5 = {}

    for i, v in ipairs(a1) do
        v.__hist = committedHistory(
            v.history or {}
        )

        if not v.rttMs or not (0 <= v.rttMs) then
            table.insert(v5, v)
        else
            v.__med = historyMedian(v.__hist)
            v1 = 0
            v2 = 0

            for i2, i3 in ipairs(v.__hist) do
                if i3 >= 0 then
                    v1 = v1 + i3
                    v2 = v2 + 1
                end
            end

            v3 = if v2 ~= 0 then v1 / v2 else nil
            v.__avg = v3
            __med = v.__med or v.rttMs
            v.__sort = __med

            table.insert(v4, v)
        end
    end

    table.sort(
        v4,
        function(a1, a2) -- Line: 442
            return a1.__sort < a2.__sort
        end
    )

    table.sort(
        v5,
        function(a1, a2) -- Line: 445
            return (tostring(a1.popCode)) < tostring(a2.popCode)
        end
    )

    return v4, v5
end

local function anyIpv6Enabled(a1) -- Line: 461; types: a1: table
    for i, v in ipairs(a1) do
        if v.ipv6Enabled then
            return true
        end
    end

    return false
end

return {
    POLL_INTERVAL_SECONDS = 1,
    HISTORY_LEN = 12,
    TEXT_SIZE = 14,
    SEP_WIDTH = 96,
    COLOR_BG = v1,
    COLOR_BORDER = u19,
    COLOR_HEADER = u34,
    COLOR_DIM = u29,
    COLOR_CLOSE = v2,
    COLOR_RED = u54,
    rttColor = function(a1) -- Line: 42; upvalues: u59 (val), u44 (val), u49 (val), u54 (val); types: a1: number
        if a1 < 0 then
            return u59
        end

        if a1 < 30 then
            return u44
        end

        if a1 < 80 then
            return u49
        end

        return u54
    end,
    colorTag = colorTag,
    escapeRich = function(a1) -- Line: 62; types: a1: string
        return (((a1:gsub("&", "&amp;")):gsub("<", "&lt;")):gsub(">", "&gt;"))
    end,
    bar = bar,
    sparkline = sparkline,
    rttCell = rttCell,
    formatIp = formatIp,
    vipCell = vipCell,
    separator = separator,
    formatInterval = formatInterval,
    formatElapsed = formatElapsed,
    committedHistory = committedHistory,
    historyStats = historyStats,
    historyMedian = historyMedian,
    historyMean = function(a1) -- Line: 199; types: a1: table
        local v1 = 0
        local v2 = 0

        for i, v in ipairs(a1) do
            if v >= 0 then
                v1 = v1 + v
                v2 = v2 + 1
            end
        end

        if v2 == 0 then
            return nil
        end

        return v1 / v2
    end,
    renderSnapshot = function(a1, a2, a3, a4)
        -- Line: 473
        -- upvalues: prepareRows (val), formatInterval (val), formatElapsed (val), u24 (val), u29 (val), separator (val)
        -- upvalues: colorTag (val), u34 (val), renderPopRows (val), u59 (val), u44 (val), u54 (val), u49 (val)
        -- types: a1: table, a2: number, a3: number, a4: number
        local __sort, v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19, v20, v21
        local v22 = {}
        local v23 = {}
        local v24, v25, v26, v27 = a1, a2, a3, a4

        for i, v in ipairs(a1) do
            table.insert(v.debug and v23 or v22, v)
        end

        local v28, v29 = prepareRows(v22)
        local v30, v31 = prepareRows(v23)
        local v32 = false

        for i2, i3 in ipairs(v24) do
            if i3.v6 then
                v32 = true
                break
            end
        end

        local v33 = if not v32 then 96 else 107
        local v34 = 20

        for i4, j in ipairs(v24) do
            if not v32 and not (10000 <= (tonumber(j.port) or 0)) then
                continue
            end

            v34 = 21
            break
        end

        local v35 = {}
        local v36 = 0

        for i5, k in ipairs(v24) do
            v3 = k.lastSampleEpochMs or 0

            if v36 < v3 then
                v36 = v3
            end
        end

        local v37 = ""

        if v36 > 0 and v27 and v27 > 0 then
            v37 = string.format("   next %ds", (math.max(0, (math.floor((v36 + v27 - (os.time()) * 1000) / 1000 + 0.5)))))
        end

        local v38 = string.format("probe #%d   every %s%s   up %s", v25, formatInterval(v27), v37, formatElapsed(v26))

        for i6, n in ipairs(v24) do
            if n.ipv6Enabled then
                v4 = v33
                    - #("Roblox TURN/STUN UDP Latency Monitor " .. "[engine] [v6 enabled]" .. "   " .. v38)

                if v4 < 3 then
                    v4 = 3
                end

                table.insert(v35, (string.format("<font color=\"%s\">%s</font>", string.format("rgb(%d,%d,%d)", math.floor(u24.R * 255), math.floor(u24.G * 255), (math.floor(u24.B * 255))), "Roblox TURN/STUN UDP Latency Monitor")) .. " " .. (string.format("<font color=\"%s\">%s</font>", string.format("rgb(%d,%d,%d)", math.floor(u29.R * 255), math.floor(u29.G * 255), (math.floor(u29.B * 255))), v2)) .. (string.rep(" ", v4)) .. string.format("<font color=\"%s\">%s</font>", string.format("rgb(%d,%d,%d)", math.floor(u29.R * 255), math.floor(u29.G * 255), (math.floor(u29.B * 255))), v38))
                table.insert(v35, (separator(v33)))

                v5 = "%" .. 8 .. "s"
                v6 = (((string.format("%-3s %-10s" .. v5 .. " " .. v5 .. " " .. v5 .. "   " .. ("%-" .. 11 .. "s") .. "   " .. ("%-" .. v34 .. "s") .. "   ", "#", "PoP", "Med RTT", "Avg RTT", "Last RTT", "Loss/Jit", "TURN VIP")):gsub("&", "&amp;")):gsub("<", "&lt;")):gsub(">", "&gt;")
                v10 = if not v32 then
                    ""
                else
                    ("<font transparency=\"1\">" .. (string.rep("█", 7)) .. "</font>") .. "   Δ v6"

                table.insert(v35, (colorTag(u34, v6 .. "Bar" .. (if not v1 then string.rep(" ", 15) else "<font transparency=\"1\">" .. (string.rep("█", 15)) .. "</font>") .. "   Trend" .. v10)))
                table.insert(v35, (separator(v33)))

                v6 = 1

                for i7, m in ipairs(v28) do
                    v17 = ((string.format("%2d.", v6):gsub("&", "&amp;")):gsub("<", "&lt;")):gsub(">", "&gt;")
                    v15 = string.format("<font color=\"%s\">%s</font>", string.format("rgb(%d,%d,%d)", math.floor(u29.R * 255), math.floor(u29.G * 255), (math.floor(u29.B * 255))), v17)

                    renderPopRows(v35, m, v15, true, v34, v1)

                    v6 = v6 + 1
                end

                for i8, i52 in ipairs(v29) do
                    v15 = string.format("<font color=\"%s\">%s</font>", string.format("rgb(%d,%d,%d)", math.floor(u59.R * 255), math.floor(u59.G * 255), (math.floor(u59.B * 255))), " — ")
                    renderPopRows(v35, i52, v15, false, v34, v1)
                end

                if #v23 > 0 then
                    table.insert(v35, (colorTag(u29, (((("debug — public STUN servers, not Roblox PoPs"):gsub("&", "&amp;")):gsub("<", "&lt;")):gsub(">", "&gt;")))))

                    for i9, i62 in ipairs(v30) do
                        v15 = string.format("<font color=\"%s\">%s</font>", string.format("rgb(%d,%d,%d)", math.floor(u29.R * 255), math.floor(u29.G * 255), (math.floor(u29.B * 255))), " · ")
                        renderPopRows(v35, i62, v15, true, v34, v1)
                    end

                    for i10, i72 in ipairs(v31) do
                        v15 = string.format("<font color=\"%s\">%s</font>", string.format("rgb(%d,%d,%d)", math.floor(u59.R * 255), math.floor(u59.G * 255), (math.floor(u59.B * 255))), " — ")
                        renderPopRows(v35, i72, v15, false, v34, v1)
                    end
                end

                table.insert(v35, (separator(v33)))

                v7 = 0
                v8 = 0
                v9 = nil
                v10 = nil
                v11 = nil
                v12 = nil

                for i11, i82 in ipairs(v28) do
                    v7 = v7 + 1
                    __sort = i82.__sort
                    v8 = v8 + __sort

                    if not v10 or __sort < v10 then
                        v10 = __sort
                        v9 = tostring(i82.popCode)
                    end

                    if not v12 or v12 < __sort then
                        v12 = __sort
                        v11 = tostring(i82.popCode)
                    end
                end

                v13 = v7 > 0 and v8 / v7 or 0
                v14 = #v29
                v15 = {}

                if v9 then
                    v20 = string.format("%s %.1fms", v9, v10)
                    table.insert(v15, "best " .. (string.format("<font color=\"%s\">%s</font>", string.format("rgb(%d,%d,%d)", math.floor(u44.R * 255), math.floor(u44.G * 255), (math.floor(u44.B * 255))), v20)))
                end

                if v11 then
                    v20 = string.format("%s %.1fms", v11, v12)
                    table.insert(v15, "worst " .. (string.format("<font color=\"%s\">%s</font>", string.format("rgb(%d,%d,%d)", math.floor(u54.R * 255), math.floor(u54.G * 255), (math.floor(u54.B * 255))), v20)))
                end

                if v7 > 0 then
                    v20 = string.format("%.1fms", v13)
                    table.insert(v15, "avg " .. (string.format("<font color=\"%s\">%s</font>", string.format("rgb(%d,%d,%d)", math.floor(u49.R * 255), math.floor(u49.G * 255), (math.floor(u49.B * 255))), v20)))
                end

                v19 = string.format("%d ok   ", v7)
                v20 = string.format("%d timeout", v14)

                table.insert(v15, v19 .. (string.format("<font color=\"%s\">%s</font>", string.format("rgb(%d,%d,%d)", math.floor(u59.R * 255), math.floor(u59.G * 255), (math.floor(u59.B * 255))), v20)))

                v16 = 0
                v17 = 0

                for i12, i92 in ipairs(v22) do
                    if i92.v6 and not i92.v6.debug then
                        v16 = v16 + 1

                        if i92.v6.rttMs and 0 <= i92.v6.rttMs then
                            v17 = v17 + 1
                        end
                    end
                end

                if v16 > 0 then
                    v18 = v17 > 0 and u44 or u54
                    v21 = string.format("%d/%d ok", v17, v16)

                    table.insert(v15, "v6 " .. (string.format("<font color=\"%s\">%s</font>", string.format("rgb(%d,%d,%d)", math.floor(v18.R * 255), math.floor(v18.G * 255), (math.floor(v18.B * 255))), v21)))
                end

                table.insert(v35, (table.concat(v15, "   │   ")))

                return table.concat(v35, "\n")
            end
        end

        v4 = v33 - #("Roblox TURN/STUN UDP Latency Monitor " .. "[engine]" .. "   " .. v38)

        if v4 < 3 then
            v4 = 3
        end

        table.insert(v35, (string.format("<font color=\"%s\">%s</font>", string.format("rgb(%d,%d,%d)", math.floor(u24.R * 255), math.floor(u24.G * 255), (math.floor(u24.B * 255))), "Roblox TURN/STUN UDP Latency Monitor")) .. " " .. (string.format("<font color=\"%s\">%s</font>", string.format("rgb(%d,%d,%d)", math.floor(u29.R * 255), math.floor(u29.G * 255), (math.floor(u29.B * 255))), v2)) .. (string.rep(" ", v4)) .. string.format("<font color=\"%s\">%s</font>", string.format("rgb(%d,%d,%d)", math.floor(u29.R * 255), math.floor(u29.G * 255), (math.floor(u29.B * 255))), v38))
        table.insert(v35, (separator(v33)))

        v5 = "%" .. 8 .. "s"
        v6 = (((string.format("%-3s %-10s" .. v5 .. " " .. v5 .. " " .. v5 .. "   " .. ("%-" .. 11 .. "s") .. "   " .. ("%-" .. v34 .. "s") .. "   ", "#", "PoP", "Med RTT", "Avg RTT", "Last RTT", "Loss/Jit", "TURN VIP")):gsub("&", "&amp;")):gsub("<", "&lt;")):gsub(">", "&gt;")
        v10 = if not v32 then
            ""
        else
            ("<font transparency=\"1\">" .. (string.rep("█", 7)) .. "</font>") .. "   Δ v6"

        table.insert(v35, (colorTag(u34, v6 .. "Bar" .. (if not v1 then string.rep(" ", 15) else "<font transparency=\"1\">" .. (string.rep("█", 15)) .. "</font>") .. "   Trend" .. v10)))
        table.insert(v35, (separator(v33)))

        v6 = 1

        for i13, i102 in ipairs(v28) do
            v17 = ((string.format("%2d.", v6):gsub("&", "&amp;")):gsub("<", "&lt;")):gsub(">", "&gt;")
            v15 = string.format("<font color=\"%s\">%s</font>", string.format("rgb(%d,%d,%d)", math.floor(u29.R * 255), math.floor(u29.G * 255), (math.floor(u29.B * 255))), v17)

            renderPopRows(v35, i102, v15, true, v34, v1)

            v6 = v6 + 1
        end

        for i14, i112 in ipairs(v29) do
            v15 = string.format("<font color=\"%s\">%s</font>", string.format("rgb(%d,%d,%d)", math.floor(u59.R * 255), math.floor(u59.G * 255), (math.floor(u59.B * 255))), " — ")
            renderPopRows(v35, i112, v15, false, v34, v1)
        end

        if #v23 > 0 then
            table.insert(v35, (colorTag(u29, (((("debug — public STUN servers, not Roblox PoPs"):gsub("&", "&amp;")):gsub("<", "&lt;")):gsub(">", "&gt;")))))

            for i15, i122 in ipairs(v30) do
                v15 = string.format("<font color=\"%s\">%s</font>", string.format("rgb(%d,%d,%d)", math.floor(u29.R * 255), math.floor(u29.G * 255), (math.floor(u29.B * 255))), " · ")
                renderPopRows(v35, i122, v15, true, v34, v1)
            end

            for i16, i132 in ipairs(v31) do
                v15 = string.format("<font color=\"%s\">%s</font>", string.format("rgb(%d,%d,%d)", math.floor(u59.R * 255), math.floor(u59.G * 255), (math.floor(u59.B * 255))), " — ")
                renderPopRows(v35, i132, v15, false, v34, v1)
            end
        end

        table.insert(v35, (separator(v33)))

        v7 = 0
        v8 = 0
        v9 = nil
        v10 = nil
        v11 = nil
        v12 = nil

        for i17, i142 in ipairs(v28) do
            v7 = v7 + 1
            __sort = i142.__sort
            v8 = v8 + __sort

            if not v10 or __sort < v10 then
                v10 = __sort
                v9 = tostring(i142.popCode)
            end

            if not v12 or v12 < __sort then
                v12 = __sort
                v11 = tostring(i142.popCode)
            end
        end

        v13 = v7 > 0 and v8 / v7 or 0
        v14 = #v29
        v15 = {}

        if v9 then
            v20 = string.format("%s %.1fms", v9, v10)
            table.insert(v15, "best " .. (string.format("<font color=\"%s\">%s</font>", string.format("rgb(%d,%d,%d)", math.floor(u44.R * 255), math.floor(u44.G * 255), (math.floor(u44.B * 255))), v20)))
        end

        if v11 then
            v20 = string.format("%s %.1fms", v11, v12)
            table.insert(v15, "worst " .. (string.format("<font color=\"%s\">%s</font>", string.format("rgb(%d,%d,%d)", math.floor(u54.R * 255), math.floor(u54.G * 255), (math.floor(u54.B * 255))), v20)))
        end

        if v7 > 0 then
            v20 = string.format("%.1fms", v13)
            table.insert(v15, "avg " .. (string.format("<font color=\"%s\">%s</font>", string.format("rgb(%d,%d,%d)", math.floor(u49.R * 255), math.floor(u49.G * 255), (math.floor(u49.B * 255))), v20)))
        end

        v19 = string.format("%d ok   ", v7)
        v20 = string.format("%d timeout", v14)

        table.insert(v15, v19 .. (string.format("<font color=\"%s\">%s</font>", string.format("rgb(%d,%d,%d)", math.floor(u59.R * 255), math.floor(u59.G * 255), (math.floor(u59.B * 255))), v20)))

        v16 = 0
        v17 = 0

        for i18, i152 in ipairs(v22) do
            if i152.v6 and not i152.v6.debug then
                v16 = v16 + 1

                if i152.v6.rttMs and 0 <= i152.v6.rttMs then
                    v17 = v17 + 1
                end
            end
        end

        if v16 > 0 then
            v18 = v17 > 0 and u44 or u54
            v21 = string.format("%d/%d ok", v17, v16)

            table.insert(v15, "v6 " .. (string.format("<font color=\"%s\">%s</font>", string.format("rgb(%d,%d,%d)", math.floor(v18.R * 255), math.floor(v18.G * 255), (math.floor(v18.B * 255))), v21)))
        end

        table.insert(v35, (table.concat(v15, "   │   ")))

        return table.concat(v35, "\n")
    end,
}