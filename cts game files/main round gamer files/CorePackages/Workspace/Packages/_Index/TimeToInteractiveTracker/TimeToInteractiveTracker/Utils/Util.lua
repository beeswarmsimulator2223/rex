-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.TimeToInteractiveTracker.TimeToInteractiveTracker.Utils.Util
-- Decompile time: 9.20 ms

local HttpService = game:GetService("HttpService")
local TimeToInteractiveTracker = script:FindFirstAncestor("TimeToInteractiveTracker")

require(TimeToInteractiveTracker.Stores.types)
require(TimeToInteractiveTracker.Milestones.types)

local FFlagTTITrackerMemoryTracking = require(script.Parent.FFlagTTITrackerMemoryTracking)
local constants = require(TimeToInteractiveTracker.Milestones.constants)
local u69 = {}
local u70 = {}
local v1 = nil
local v2 = nil

for i, j in constants, v1, v2 do
    if type(j) ~= "string" then
        u69[j.Name] = true

        for k, n in j.Subphase do
            u70[n] = true
        end
    else
        u69[j] = true
    end
end

local function sanitizeIdSegment(a1) -- Line: 35; types: a1: string
    return (a1:gsub("[^%w_%-]", "_")):sub(1, 40)
end

return {
    findLastMilestoneIndex = function(a1, a2) -- Line: 55; types: a1: table
        for i = #a1, 1, -1 do
            if a1[i].name == a2 then
                return i
            end
        end

        return nil
    end,
    deepCloneMilestones = function(a1) -- Line: 64; types: a1: table
        local v1, v2
        local v3 = table.clone(a1)
        local v4 = nil
        local v5 = nil

        for i, j in v3, v4, v5 do
            v1 = table.clone(j)

            if v1.subphases then
                v2 = table.clone(v1.subphases)

                for k, n in v2 do
                    v2[k] = (table.clone(n))
                end

                v1.subphases = v2
            end

            if v1.requests then
                v2 = table.clone(v1.requests)

                for m, i5 in v2 do
                    v2[m] = (table.clone(i5))
                end

                v1.requests = v2
            end

            v3[i] = v1
        end

        return v3
    end,
    encodeMilestonesJSON = function(a1) -- Line: 87; upvalues: HttpService (val); types: a1: table
        local success, err = pcall(function() -- Line: 88; upvalues: HttpService (upval), a1 (val)
            return HttpService:JSONEncode(a1)
        end)

        if success then
            return err
        end

        return nil
    end,
    milestonesToProto = function(a1) -- Line: 103; types: a1: table
        local v1, v2
        local v3 = {}
        local v4 = nil
        local v5 = nil

        for i, j in a1, v4, v5 do
            v1 = {
                name = j.name,
                timestamp_seconds = j.timestamp,
                delta_ms = j.deltaMs,
                total_memory_mb = j.totalMemoryMB,
                lua_heap_mb = j.luaHeapMB,
            }

            if j.id then
                v1.id = j.id
            end

            if j.subphases then
                v2 = {}

                for k, n in j.subphases do
                    table.insert(
                        v2,
                        {
                            name = n.name,
                            timestamp_seconds = n.timestamp,
                            delta_ms = n.deltaMs or 0,
                        }
                    )
                end

                v1.subphases = v2
            end

            if j.requests then
                v2 = {}

                for m, i5 in j.requests do
                    table.insert(
                        v2,
                        {
                            name = i5.name,
                            timestamp_seconds = i5.timestamp,
                            delta_ms = i5.deltaMs or 0,
                        }
                    )
                end

                v1.requests = v2
            end

            table.insert(v3, v1)
        end

        return v3
    end,
    generateMilestoneStats = function(a1, a2) -- Line: 172; upvalues: FFlagTTITrackerMemoryTracking (val); types: a1: string, a2: table
        local name, v1, v2, v3
        local v4 = {}
        local v5 = nil
        local v6 = nil

        for i, j in a2, v5, v6 do
            name = if not j.id then j.name else j.name .. "__" .. j.id
            v3 = v1 .. "_" .. name
            v2 = {eventName = v3, deltaMs = j.deltaMs}

            if FFlagTTITrackerMemoryTracking then
                v2.totalMemoryMB = j.totalMemoryMB
                v2.luaHeapMB = j.luaHeapMB
            end

            table.insert(v4, v2)

            if j.subphases then
                for k, n in j.subphases do
                    table.insert(
                        v4,
                        {
                            eventName = v3 .. "_sp_" .. n.name,
                            deltaMs = n.deltaMs or 0,
                        }
                    )
                end
            end

            if j.requests then
                for m, i5 in j.requests do
                    table.insert(
                        v4,
                        {
                            eventName = v3 .. "_rq_" .. i5.name,
                            deltaMs = i5.deltaMs or 0,
                        }
                    )
                end
            end
        end

        return v4
    end,
    milestonesToPointsFields = function(a1) -- Line: 240; upvalues: u69 (val), FFlagTTITrackerMemoryTracking (val), u70 (val); types: a1: table
        local v1, v2, v3, v4
        local v5 = {}
        local v6 = nil
        local v7 = nil

        for i, j in a1, v6, v7 do
            if u69[j.name] then
                v2 = if j.id == nil or j.id == "" then
                    ""
                else
                    "__" .. (j.id:gsub("[^%w_%-]", "_")):sub(1, 40)
                v3 = "ms_" .. j.name .. v2
                v5[v3] = j.deltaMs

                if FFlagTTITrackerMemoryTracking then
                    if j.totalMemoryMB then
                        v4 = v3 .. "_total_memory_mb"
                        v5[v4] = j.totalMemoryMB
                    end

                    if j.luaHeapMB then
                        v4 = v3 .. "_lua_heap_mb"
                        v5[v4] = j.luaHeapMB
                    end
                end

                if j.subphases then
                    for k, n in j.subphases do
                        if u70[n.name] then
                            v1 = v3 .. "_sp_" .. n.name
                            v5[v1] = n.deltaMs or 0
                        end
                    end
                end
            end
        end

        return v5
    end,
}