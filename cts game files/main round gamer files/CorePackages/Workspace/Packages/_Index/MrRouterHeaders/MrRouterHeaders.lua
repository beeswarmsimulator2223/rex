-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.MrRouterHeaders.MrRouterHeaders
-- Decompile time: 1.78 ms

local HttpService = game:GetService("HttpService")
local u10 = game:DefineFastString("MrRouterEnvName", "")
local u11 = {}

function u11.generateTraceparent() -- Line: 17; upvalues: HttpService (val)
    return string.format("00-%s-%s-01", (HttpService:GenerateGUID(false)):gsub("-", ""):lower(), (((HttpService:GenerateGUID(false)):gsub("-", "")):sub(1, 16):lower()))
end

function u11.mergeMrRouterInTracestate(a1, a2) -- Line: 23; types: a1: string?, a2: string
    local v1 = "mrrouter-env=" .. a2
    local v2 = {}

    if a1 and #a1 > 0 then
        for i in a1:gmatch(" *([^,]+)") do
            table.insert(v2, i)
        end
    end

    local function isMrRouterEntry(a1) -- Line: 33; types: a1: string
        return a1:sub(1, 13) == "mrrouter-env="
    end

    local v3 = nil

    for i2, v in ipairs(v2) do
        if v:sub(1, 13) == "mrrouter-env=" then
            v3 = i2
            break
        end
    end

    if v3 == nil then
        table.insert(v2, v1)
        return table.concat(v2, ",")
    end

    local v4 = {}

    for i3, j in ipairs(v2) do
        if not (j:sub(1, 13) == "mrrouter-env=") then
            table.insert(v4, j)
        end
    end

    table.insert(v4, v3, v1)

    return table.concat(v4, ",")
end

function u11.injectMrRouterHeaders(a1) -- Line: 64; upvalues: u10 (val), u11 (val); types: a1: table?
    if #u10 == 0 then
        return a1
    end

    local v1 = if not a1 then {} else table.clone(a1)

    if not v1.Traceparent then
        v1.Traceparent = u11.generateTraceparent()
    end

    v1.Tracestate = u11.mergeMrRouterInTracestate(v1.Tracestate, u10)

    return v1
end

u11["jest.config"] = script["jest.config"]

return u11