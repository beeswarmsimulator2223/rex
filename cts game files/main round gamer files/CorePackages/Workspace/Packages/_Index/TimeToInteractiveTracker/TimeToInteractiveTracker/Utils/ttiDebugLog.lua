-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.TimeToInteractiveTracker.TimeToInteractiveTracker.Utils.ttiDebugLog
-- Decompile time: 5.37 ms

local HttpService = game:GetService("HttpService")
require(script.Parent.Parent.Stores.types)

local FFlagDebugTimeToInteractiveTracker = require(script.Parent.FFlagDebugTimeToInteractiveTracker)

local function formatPayload(a1) -- Line: 9; upvalues: HttpService (val)
    if a1 == nil then
        return ""
    end

    if type(a1) ~= "table" then
        return (tostring(a1))
    end

    local success, err = pcall(function() -- Line: 18; upvalues: HttpService (upval), a1 (val)
        return HttpService:JSONEncode(a1)
    end)

    if success then
        return err
    end

    return (tostring(a1))
end

local function formatMilestones(a1) -- Line: 28; types: a1: table?
    if a1 and #a1 ~= 0 then
        local v1
        local v2 = {}
        local v3 = nil
        local v4 = nil

        for i, j in a1, v3, v4 do
            v1 = ""

            if j.totalMemoryMB or j.luaHeapMB then
                v1 = (" [mem: total=%.1fMB lua=%.1fMB]"):format(j.totalMemoryMB or 0, j.luaHeapMB or 0)
            end

            table.insert(v2, (("  %s %.0fms%s"):format(j.name, j.deltaMs, v1)))

            if j.subphases then
                for k, n in j.subphases do
                    table.insert(v2, (("    -> %s %.0fms"):format(n.name, n.deltaMs or 0)))
                end
            end

            if j.requests then
                for m, i5 in j.requests do
                    table.insert(v2, (("    -> [req] %s %.0fms"):format(i5.name, i5.deltaMs or 0)))
                end
            end
        end

        return "\n" .. table.concat(v2, "\n")
    end

    return ""
end

return function(a1, a2, a3, a4, a5)
    -- Line: 57
    -- upvalues: FFlagDebugTimeToInteractiveTracker (val), HttpService (val), formatMilestones (val)
    -- types: a1: string, a2: string, a3: number?, a5: table?
    local v1

    if not FFlagDebugTimeToInteractiveTracker then
        return
    end

    local v2 = ("[TimeToInteractiveTracker][%s]"):format(a1)

    if a4 == nil then
        v1 = ""
    elseif type(a4) == "table" then
        local success, err = pcall(function() -- Line: 18; upvalues: HttpService (upval), a4 (val)
            return HttpService:JSONEncode(a4)
        end)
        v1 = if not success then tostring(a4) else err
    else
        v1 = tostring(a4)
    end

    local v3 = {v2, a2}

    if a3 ~= nil then
        table.insert(v3, (("%.0fms"):format(a3)))
    end

    if v1 ~= "" then
        table.insert(v3, v1)
    end

    local v4 = formatMilestones(a5)

    if v4 ~= "" then
        table.insert(v3, v4)
    end

    print(table.unpack(v3))
end