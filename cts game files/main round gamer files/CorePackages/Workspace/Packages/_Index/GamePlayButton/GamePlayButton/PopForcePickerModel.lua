-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.GamePlayButton.GamePlayButton.PopForcePickerModel
-- Decompile time: 3.27 ms

local u0 = {
    AMS = "Amsterdam",
    ATL = "Atlanta",
    BOM = "Mumbai",
    CDG = "Paris",
    DFW = "Dallas",
    FRA = "Frankfurt",
    GRU = "São Paulo",
    HKG = "Hong Kong",
    IAD = "Washington, DC",
    ICN = "Seoul",
    LAX = "Los Angeles",
    LHR = "London",
    NRT = "Tokyo",
    ORD = "Chicago",
    SEA = "Seattle",
    SFO = "San Francisco",
    SIN = "Singapore",
    SJC = "San Jose",
    SYD = "Sydney",
}

local function isReachablePing(a1) -- Line: 34
    local v1 = false

    if type(a1) == "number" then
        v1 = false

        if a1 >= 0 then
            v1 = a1 < (1 / 0)
        end
    end

    return v1
end

return {
    buildRoster = function(a1, a2) -- Line: 38; types: a1: table, a2: string
        local popCode, rttMs, v1, v2, v3
        local v4 = {}
        local v5 = {}
        local v6 = a2

        for i, v in ipairs(a1) do
            popCode = v.popCode

            if type(popCode) == "string" and popCode ~= "" then
                v1 = v4[popCode]
                v2 = v1 or {popCode = popCode}

                if not v1 then
                    v4[popCode] = v2
                    table.insert(v5, v2)
                end

                rttMs = v.rttMs
                v3 = false

                if type(rttMs) == "number" then
                    v3 = false

                    if rttMs >= 0 then
                        v3 = rttMs < (1 / 0)
                    end
                end

                if v3 then
                    if v2.rttMs == nil or rttMs < v2.rttMs then
                        v2.rttMs = rttMs
                    end
                end
            end
        end

        if v6 ~= "" and v4[v6] == nil then
            table.insert(
                v5,
                {popCode = v6}
            )
        end

        table.sort(
            v5,
            function(a1, a2) -- Line: 62
                if a1.rttMs ~= nil and a2.rttMs ~= nil then
                    if a1.rttMs == a2.rttMs then
                        return a1.popCode < a2.popCode
                    end

                    return a1.rttMs < a2.rttMs
                end

                if a1.rttMs ~= nil then
                    return true
                end

                if a2.rttMs ~= nil then
                    return false
                end

                return a1.popCode < a2.popCode
            end
        )

        return v5
    end,
    getDisplayCode = function(a1) -- Line: 76; types: a1: string
        return string.upper(a1)
    end,
    getLocationName = function(a1) -- Line: 80; upvalues: u0 (val); types: a1: string
        local v1 = string.upper(a1)
        local v2 = string.match(v1, "^([A-Z][A-Z][A-Z])%d*$")

        if v2 then
            return u0[v2] or v1
        end

        return v1
    end,
    formatPing = function(a1) -- Line: 86; types: a1: number?
        if a1 ~= nil then
            local v1 = false

            if type(a1) == "number" then
                v1 = false

                if a1 >= 0 then
                    v1 = a1 < (1 / 0)
                end
            end

            if v1 then
                return (string.format("%.0f ms", (math.floor(a1 + 0.5))))
            end
        end

        return "Ping unavailable"
    end,
    getVisibleRoster = function(a1, a2, a3) -- Line: 92; types: a1: table, a2: string, a3: boolean
        if a3 then
            return table.clone(a1)
        end

        local v1 = {}

        for i, v in ipairs(a1) do
            if i <= 5 or v.popCode == a2 then
                table.insert(v1, v)
            end
        end

        return v1
    end,
}