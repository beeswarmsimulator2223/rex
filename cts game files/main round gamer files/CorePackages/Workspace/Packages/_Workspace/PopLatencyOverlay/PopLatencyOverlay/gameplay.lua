-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.PopLatencyOverlay.PopLatencyOverlay.gameplay
-- Decompile time: 35.14 ms

local format = require(script.Parent.format)

local function regionOf(a1) -- Line: 37; types: a1: string
    return string.upper((string.sub(a1, 1, 3)))
end

local function median(a1) -- Line: 41; upvalues: format (val); types: a1: table
    return format.historyMedian(a1)
end

local function pooledHistory(a1) -- Line: 46; upvalues: format (val); types: a1: table
    local v1, v2
    local v3 = 0

    for i, j in a1 do
        v3 = math.max(v3, #j)
    end

    local v4 = table.create(v3, -1)
    local v5 = v3 - 1

    for k = 0, v5 do
        v2 = {}

        for n, m in a1 do
            v1 = m[#m - k]

            if v1 ~= nil and v1 >= 0 then
                table.insert(v2, v1)
            end
        end

        v4[v3 - k] = format.historyMedian(v2) or -1
    end

    return v4
end

local function statsByRegion(a1) -- Line: 65; upvalues: format (val), pooledHistory (val); types: a1: table
    local v1, v2, v3, v4, v5
    local v6 = {}
    local v7 = {}
    local v8 = nil
    local v9 = nil

    for i, j in a1, v8, v9 do
        if typeof(j.popCode) == "string" then
            v4 = string.upper((string.sub(j.popCode, 1, 3)))
            v5 = v6[v4] or {}
            v6[v4] = v5
            v5 = v7[v4] or {}
            v7[v4] = v5
            v5 = format.committedHistory(
                j.history or {}
            )
            v1 = false

            for k, n in v5 do
                if n >= 0 then
                    table.insert(v6[v4], n)

                    v1 = true
                end
            end

            if not v1 and typeof(j.rttMs) == "number" and 0 <= j.rttMs then
                table.insert(v6[v4], j.rttMs)
            end

            if #v5 > 0 then
                table.insert(v7[v4], v5)
            end
        end
    end

    local v10 = {}
    v9 = nil
    local v11 = nil

    for m, i5 in v6, v9, v11 do
        v5 = format.historyMedian(i5)

        if v5 then
            _, _, v2 = format.historyStats(i5)
            v3 = {
                medianMs = v5,
                jitterMs = if not (#i5 >= 2) then nil else v2,
                history = pooledHistory(v7[m]),
            }
            v10[m] = v3
        end
    end

    return v10
end

local function msText(a1) -- Line: 165; upvalues: format (val); types: a1: number?
    if a1 ~= nil and not (a1 < 0) then
        return format.colorTag(format.rttColor(a1), string.format("%.0f ms", a1))
    end

    return format.colorTag(format.COLOR_RED, "—")
end

local function jitterText(a1) -- Line: 172; upvalues: format (val); types: a1: number?
    if a1 then
        return (format.colorTag(format.COLOR_DIM, string.format(" ±%.0f ms jitter", a1)))
    end

    return ""
end

local function alternatives(a1, a2) -- Line: 176; types: a1: table, a2: string?
    local v1 = {}

    for i, j in a1 do
        if i ~= a2 then
            table.insert(
                v1,
                {region = i, medianMs = j.medianMs, jitterMs = j.jitterMs}
            )
        end
    end

    table.sort(
        v1,
        function(a1, a2) -- Line: 186
            return a1.medianMs < a2.medianMs
        end
    )

    while #v1 > 3 do
        table.remove(v1)
    end

    return v1
end

local function dim(a1) -- Line: 195; upvalues: format (val); types: a1: string
    return format.colorTag(format.COLOR_DIM, a1)
end

local u18 = string.rep(" ", 24)

local function deltaText(a1, a2) -- Line: 235; upvalues: format (val); types: a1: number?, a2: number?
    if a1 and a2 then
        return (format.colorTag(format.COLOR_DIM, string.format("%+.0f ms", a1 - a2)))
    end

    return nil
end

local u20 = {Server = "Server", Automatic = "Client (Automatic)"}

local function addPingLines(a1, a2) -- Line: 247; upvalues: format (val), u18 (val); types: a1: table, a2: table
    local v1
    local v2 = false

    if a2.lastMs ~= nil then
        v2 = false

        if a2.serverMs ~= nil then
            v2 = a2.clientMs ~= nil
        end
    end

    local dataMs = a2.dataMs
    table.insert(a1, "  Data Ping (RCC)       " .. (if dataMs == nil then format.colorTag(format.COLOR_RED, "—") else if not (dataMs < 0) then format.colorTag(format.rttColor(dataMs), string.format("%.0f ms", dataMs)) else format.colorTag(format.COLOR_RED, "—")))

    if v2 then
        local lastMs = a2.lastMs
        table.insert(a1, "  Last ping             " .. (if lastMs == nil then format.colorTag(format.COLOR_RED, "—") else if not (lastMs < 0) then format.colorTag(format.rttColor(lastMs), string.format("%.0f ms", lastMs)) else format.colorTag(format.COLOR_RED, "—")))

        local serverMs = a2.serverMs
        table.insert(a1, "    server              " .. (if serverMs == nil then format.colorTag(format.COLOR_RED, "—") else if not (serverMs < 0) then format.colorTag(format.rttColor(serverMs), string.format("%.0f ms", serverMs)) else format.colorTag(format.COLOR_RED, "—")))

        local clientMs = a2.clientMs
        table.insert(a1, "    client              " .. (if clientMs == nil then format.colorTag(format.COLOR_RED, "—") else if not (clientMs < 0) then format.colorTag(format.rttColor(clientMs), string.format("%.0f ms", clientMs)) else format.colorTag(format.COLOR_RED, "—")))

        local splitRakMs = a2.splitRakMs
        table.insert(a1, "    network (RakNet)    " .. (if splitRakMs == nil then format.colorTag(format.COLOR_RED, "—") else if not (splitRakMs < 0) then format.colorTag(format.rttColor(splitRakMs), string.format("%.0f ms", splitRakMs)) else format.colorTag(format.COLOR_RED, "—")))

        v1 = if not a2.lastMs
            or not a2.serverMs or not a2.clientMs or not a2.splitRakMs then
            nil
        else
            a2.lastMs - (a2.serverMs + a2.clientMs + a2.splitRakMs)

        if not v1 then
            if v1 and v1 > 10 then
                table.insert(a1, "    unaccounted         " .. (format.colorTag(format.COLOR_DIM, (string.format("+%.0f ms", v1)))))
            end
        elseif v1 < -10 then
            table.insert(a1, "    unaccounted         " .. (format.colorTag(format.COLOR_DIM, "stages out of sync")))
        elseif v1 and v1 > 10 then
            table.insert(a1, "    unaccounted         " .. (format.colorTag(format.COLOR_DIM, (string.format("+%.0f ms", v1)))))
        end
    end

    if a2.fps and 0 < a2.fps then
        table.insert(a1, "  Client frame rate     " .. (string.format("%.0f fps", a2.fps)) .. (format.colorTag(format.COLOR_DIM, (string.format(" · %.1f ms/frame", 1000 / a2.fps)))))

        if a2.worstFrameMs then
            v1 = string.format("worst frame %.0f ms", a2.worstFrameMs)
            table.insert(a1, u18 .. (if not (100 <= a2.worstFrameMs) then format.colorTag(format.COLOR_DIM, v1) else format.colorTag(format.COLOR_RED, v1)))
        end
    end

    return v2
end

local function addProbeLines(a1, a2, a3)
    -- Line: 287
    -- upvalues: format (val), u18 (val)
    -- types: a1: table, a2: table, a3: table?
    local medianMs = if not a3 then nil else a3.medianMs
    local jitterMs = if not a3 then nil else a3.jitterMs

    table.insert(a1, "  PoP probe             " .. (if medianMs == nil then format.colorTag(format.COLOR_RED, "—") else if not (medianMs < 0) then format.colorTag(format.rttColor(medianMs), string.format("%.0f ms", medianMs)) else format.colorTag(format.COLOR_RED, "—")) .. (if not jitterMs then "" else format.colorTag(format.COLOR_DIM, string.format(" ±%.0f ms jitter", jitterMs))))

    if a3 and #a3.history > 0 then
        table.insert(a1, u18 .. (format.sparkline(a3.history)))
    end

    if a2.probeIntervalMs and 0 < a2.probeIntervalMs then
        local probeTargets = a2.probeTargets or {}
        table.insert(a1, (string.format("  Probe rate            %.0f/s", 1000 / a2.probeIntervalMs)) .. (format.colorTag(format.COLOR_DIM, (string.format(" · every %.0f ms · %d PoP%s", a2.probeIntervalMs, #probeTargets, if #probeTargets ~= 1 then "s" else "")))))
    end

    if a2.probeDown then
        table.insert(a1, "  Probe loss (1 s)      " .. (format.colorTag(format.COLOR_DIM, "no replies · probe server may be draining")))
        return
    end

    if a2.probeLoss then
        local v1 = string.format("%.0f %%", a2.probeLoss * 100)
        local probeSilentPops = a2.probeSilentPops

        table.insert(a1, "  Probe loss (1 s)      " .. (if not (0 < a2.probeLoss) then v1 else format.colorTag(format.COLOR_RED, v1)) .. (format.colorTag(format.COLOR_DIM, if not probeSilentPops or not (#probeSilentPops > 0) then " · your link to the edge" else " · " .. (format.escapeRich(table.concat(probeSilentPops, ", "))) .. " not answering")))
    end
end

local function addPeerLines(a1, a2) -- Line: 344; upvalues: format (val); types: a1: table, a2: table
    if a2.peerStatsInvalid then
        table.insert(a1, "  RakNet peer stats     " .. (format.colorTag(format.COLOR_DIM, "unavailable")))
    end

    if a2.loss then
        local v1 = string.format("%.1f %%", a2.loss * 100)
        table.insert(a1, "  Packet loss           " .. (if not (0.01 <= a2.loss) then v1 else format.colorTag(format.COLOR_RED, v1)))
    end

    if a2.resendMsgs then
        table.insert(a1, (string.format("  Resend queue          %d %s%s", a2.resendMsgs, if a2.resendMsgs ~= 1 then "msgs" else "msg", if not a2.resendBytes then "" else format.colorTag(format.COLOR_DIM, (string.format(" · %.1f KB", a2.resendBytes / 1024))))))
    end

    if a2.sendKbps or a2.receiveKbps then
        table.insert(a1, (string.format("  Bandwidth             ↑ %.0f kB/s · ↓ %.0f kB/s", a2.sendKbps or 0, a2.receiveKbps or 0)))
    end

    if a2.congested ~= nil then
        table.insert(a1, "  Congestion limited    " .. (if not a2.congested then "no" else format.colorTag(format.COLOR_RED, "<b>YES</b>")))
    end
end

local function locationText(a1, a2) -- Line: 386; upvalues: format (val); types: a1: table?, a2: string?
    if a1 == nil then
        return "Connecting…"
    end

    if a1.localServer == true then
        return "LOCAL RCC"
            .. format.colorTag(format.COLOR_DIM, " · this machine, region not applicable")
    end

    if a2 then
        return format.escapeRich(if not a1.popCode then a2 else string.upper(a1.popCode))
    end

    return format.escapeRich(string.format("unknown location (DC %s)", (tostring(a1.dataCenterId or "?"))))
end

return {
    render = function(a1, a2, a3, a4)
        -- Line: 398
        -- upvalues: statsByRegion (val), dim (val), locationText (val), format (val), u20 (val), addPingLines (val)
        -- upvalues: addProbeLines (val), addPeerLines (val), alternatives (val)
        -- types: a1: table?, a2: table, a3: table, a4: string?
        local v1
        local v2 = statsByRegion(a2)
        local v3 = if a1 == nil or a1.localServer or not a1.popCode then
            nil
        else
            string.upper((string.sub(a1.popCode, 1, 3)))
        local v4 = if not v3 then nil else v2[v3]
        local v5 = false

        if a1 ~= nil then
            v5 = a1.localServer == true
        end

        local v6 = {}
        table.insert(v6, (dim("CONNECTED TO")))
        table.insert(v6, "<b>" .. (locationText(a1, v3)) .. "</b>")

        if a1 and a1.udmuxEndpoint then
            table.insert(v6, "  Edge (UDMUX)          " .. (format.colorTag(format.COLOR_DIM, (format.escapeRich(a1.udmuxEndpoint)))))
        end

        if a1 and a1.rccEndpoint then
            table.insert(v6, "  RCC                   " .. (format.colorTag(format.COLOR_DIM, (format.escapeRich(a1.rccEndpoint)))))
        end

        if a1 and a1.ipVersion then
            table.insert(v6, "  IP version            IPv" .. (tostring(a1.ipVersion)))
        end

        if a4 then
            table.insert(v6, "  Authority             " .. (format.escapeRich(u20[a4] or a4)))
        end

        local v7 = addPingLines(v6, a3)
        table.insert(v6, "")
        table.insert(v6, (dim("CONNECTION")))

        local v8 = "  RakPing               "
        local rakMs = a3.rakMs

        table.insert(v6, v8 .. (if rakMs == nil then format.colorTag(format.COLOR_RED, "—") else if not (rakMs < 0) then format.colorTag(format.rttColor(rakMs), string.format("%.0f ms", rakMs)) else format.colorTag(format.COLOR_RED, "—")))

        if not v5 then
            addProbeLines(v6, a3, v4)
        end

        if not v7 then
            local dataMs = a3.dataMs
            local rakMs_2 = a3.rakMs
            v1 = if not dataMs then
                nil
            else
                if not rakMs_2 then
                    nil
                else
                    format.colorTag(format.COLOR_DIM, string.format("%+.0f ms", dataMs - rakMs_2))

            if v1 then
                table.insert(v6, "  Replication overhead  " .. v1)
            end
        end

        if not v5 then
            local rakMs_3 = a3.rakMs
            local medianMs = if not v4 then nil else v4.medianMs
            v1 = if not rakMs_3 then
                nil
            else
                if not medianMs then
                    nil
                else
                    format.colorTag(format.COLOR_DIM, string.format("%+.0f ms", rakMs_3 - medianMs))
        else
            v1 = nil
        end

        if v1 then
            table.insert(v6, "  RakPing vs probe      " .. v1)
        end

        addPeerLines(v6, a3)

        local v9 = alternatives(v2, v3)

        if #v9 > 0 then
            local format_2, jitterMs, medianMs_2, v10
            table.insert(v6, "")
            table.insert(v6, (dim(if not v5 then "OTHER REGIONS · probe only" else "PoP REGIONS · probe only")))

            v8 = nil
            local v11 = nil

            for i, j in v9, v8, v11 do
                format_2 = string.format
                v10 = format.escapeRich(j.region)
                medianMs_2 = j.medianMs
                jitterMs = j.jitterMs

                table.insert(v6, (format_2("  %-20s  %s%s", v10, if medianMs_2 == nil then format.colorTag(format.COLOR_RED, "—") else if not (medianMs_2 < 0) then format.colorTag(format.rttColor(medianMs_2), string.format("%.0f ms", medianMs_2)) else format.colorTag(format.COLOR_RED, "—"), if not jitterMs then "" else format.colorTag(format.COLOR_DIM, string.format(" ±%.0f ms jitter", jitterMs)))))
            end
        end

        return table.concat(v6, "\n")
    end,
    peerStatsPlausible = function(a1, a2) -- Line: 333; types: a1: number?, a2: number?
        if not a1 then
            if a2 then
                if not (a2 < 0) and not (a2 > 1000000) then
                    return true
                end

                return false
            end

            return true
        end

        if not (a1 < 0) and not (a1 > 1) then
            if not a2 then
                return true
            end

            if not (a2 < 0) and not (a2 > 1000000) then
                return true
            end

            return false
        end

        return false
    end,
    statsByRegion = statsByRegion,
    currentRegion = function(a1) -- Line: 156; upvalues: regionOf (val); types: a1: table?
        if a1 ~= nil and not a1.localServer then
            if a1.popCode then
                return regionOf(a1.popCode)
            end

            return nil
        end

        return nil
    end,
    recentProbe = function(a1, a2, a3) -- Line: 119; upvalues: format (val); types: a1: table, a2: string, a3: number
        local v1, v2, v3, v4
        local v5 = 0
        local v6 = 0
        local v7 = 0
        local v8 = {}
        local v9 = {}
        local v10 = nil
        local v11 = nil
        local v12, v13 = a2, a3

        for i, j in a1, v10, v11 do
            if typeof(j.popCode) == "string"
                and string.upper((string.sub(j.popCode, 1, 3))) == v12 then
                v7 = v7 + 1
                v1 = format.committedHistory(
                    j.history or {}
                )
                v2 = {}
                v4 = math.max(1, #v1 - v13 + 1)
                v3 = #v1

                for k = v4, v3 do
                    table.insert(v2, v1[k])
                end

                v3 = {}

                for n, m in v2 do
                    if m >= 0 then
                        table.insert(v3, m)
                    end
                end

                if not (v13 <= #v2) then
                    v5 = v5 + #v2
                    v6 = v6 + (#v2 - #v3)

                    for i5, i6 in v3 do
                        table.insert(v8, i6)
                    end
                elseif #v3 ~= 0 then
                    v5 = v5 + #v2
                    v6 = v6 + (#v2 - #v3)

                    for i7, i8 in v3 do
                        table.insert(v8, i8)
                    end
                else
                    table.insert(v9, j.popCode)
                end
            end
        end

        local v14 = {
            loss = if not (v5 > 0) then nil else v6 / v5,
            medianMs = format.historyMedian(v8),
            silentPops = v9,
        }
        v10 = false

        if v7 > 0 then
            v10 = #v9 == v7
        end

        v14.allSilent = v10

        return v14
    end,
}