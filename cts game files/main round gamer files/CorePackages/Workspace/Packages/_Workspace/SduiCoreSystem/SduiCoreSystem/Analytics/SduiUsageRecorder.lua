-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.SduiCoreSystem.SduiCoreSystem.Analytics.SduiUsageRecorder
-- Decompile time: 23.73 ms

local SduiCoreSystem = script:FindFirstAncestor("SduiCoreSystem")
local SduiUsageAnalytics = require(SduiCoreSystem.Analytics.SduiUsageAnalytics)
local v1 = game:DefineFastInt("DiscoverySduiTypeUsageHundredthsPercent", 0)
local v2 = game:DefineFastInt("DiscoverySduiParamUsageHundredthsPercent", 0)
local u25 = math.random(10000) <= v1
local u31 = math.random(10000) <= v2
local u32 = {}
local u33 = {}

local function getOrCreateAccumulator(a1, a2) -- Line: 66; upvalues: u32 (ref); types: a1: string, a2: string
    local v1 = u32[a1]

    if not v1 then
        u32[a1] = {}
    end

    local v2 = v1[a2]

    if v2 then
        return v2
    end

    local v3 = {
        hasRecorded = false,
        types = {},
        props = {},
        actionTypes = {},
        actionParams = {},
    }
    v1[a2] = v3

    return v3
end

local function getOrCreateGlobalSeen(a1, a2) -- Line: 87; upvalues: u33 (ref); types: a1: string, a2: string
    local v1 = u33[a1]

    if not v1 then
        u33[a1] = {}
    end

    local v2 = v1[a2]

    if v2 then
        return v2
    end

    local v3 = {types = {}, props = {}, actionTypes = {}, actionParams = {}}
    v1[a2] = v3

    return v3
end

local function deltaAndCommit(a1, a2) -- Line: 108; types: a1: table, a2: table
    local v1 = {}

    for i, j in a1 do
        if not a2[i] then
            v1[i] = true
            a2[i] = true
        end
    end

    return v1
end

local function flushPageVersion(a1, a2)
    -- Line: 165
    -- upvalues: u32 (ref), getOrCreateGlobalSeen (val), deltaAndCommit (val), SduiUsageAnalytics (val)
    -- types: a1: string, a2: string
    local v1 = u32[a1]
    local v2 = v1 and v1[a2]

    if v2 and v2.hasRecorded then
        local v3 = getOrCreateGlobalSeen(a1, a2)
        local v4 = deltaAndCommit(v2.types, v3.types)
        local v5 = deltaAndCommit(v2.props, v3.props)
        local v6 = deltaAndCommit(v2.actionTypes, v3.actionTypes)
        local v7 = deltaAndCommit(v2.actionParams, v3.actionParams)
        v1[a2] = nil

        if next(v1) == nil then
            u32[a1] = nil
        end

        if next(v4) ~= nil or next(v6) ~= nil then
            SduiUsageAnalytics.sendTypeUsageEvent({page = a1, version = a2, componentTypes = v4, actionTypes = v6})
        end

        if next(v5) ~= nil or next(v7) ~= nil then
            SduiUsageAnalytics.sendParamUsageEvent({page = a1, version = a2, props = v5, actionParams = v7})
        end
    end
end

local function flushAll() -- Line: 204; upvalues: u32 (ref), flushPageVersion (val)
    local v1 = {}
    local v2 = nil
    local v3 = nil

    for i, j in u32, v2, v3 do
        for k, n in j do
            table.insert(
                v1,
                {page = i, version = k}
            )
        end
    end

    for m, i5 in v1 do
        flushPageVersion(i5.page, i5.version)
    end
end

local u48 = 1
local u49 = false

return {
    recordComponentType = function(a1, a2, a3)
        -- Line: 119
        -- upvalues: u25 (ref), getOrCreateAccumulator (val)
        -- types: a1: string, a2: string, a3: string?
        if u25 and a3 then
            local v1 = getOrCreateAccumulator(a1, a2)

            if not v1.types[a3] then
                v1.types[a3] = true
                v1.hasRecorded = true
            end
        end
    end,
    recordProp = function(a1, a2, a3, a4)
        -- Line: 130
        -- upvalues: u31 (ref), getOrCreateAccumulator (val)
        -- types: a1: string, a2: string, a3: string?, a4: string?
        if u31 and a3 and a4 then
            local v1 = getOrCreateAccumulator(a1, a2)
            local v2 = ("%*.%*"):format(a3, a4)

            if not v1.props[v2] then
                v1.props[v2] = true
                v1.hasRecorded = true
            end
        end
    end,
    recordActionType = function(a1, a2, a3)
        -- Line: 142
        -- upvalues: u25 (ref), getOrCreateAccumulator (val)
        -- types: a1: string, a2: string, a3: string?
        if u25 and a3 then
            local v1 = getOrCreateAccumulator(a1, a2)

            if not v1.actionTypes[a3] then
                v1.actionTypes[a3] = true
                v1.hasRecorded = true
            end
        end
    end,
    recordActionParam = function(a1, a2, a3, a4)
        -- Line: 153
        -- upvalues: u31 (ref), getOrCreateAccumulator (val)
        -- types: a1: string, a2: string, a3: string?, a4: string?
        if u31 and a3 and a4 then
            local v1 = getOrCreateAccumulator(a1, a2)
            local v2 = ("%*.%*"):format(a3, a4)

            if not v1.actionParams[v2] then
                v1.actionParams[v2] = true
                v1.hasRecorded = true
            end
        end
    end,
    scheduleFlush = function() -- Line: 221; upvalues: u49 (ref), u48 (ref), flushAll (val)
        if u49 then
            return
        end

        u49 = true
        task.delay(
            u48,
            function() -- Line: 226; upvalues: u49 (upval), flushAll (upval)
                u49 = false
                flushAll()
            end
        )
    end,
    isTypeSamplingEnabled = function() -- Line: 232; upvalues: u25 (ref)
        return u25
    end,
    isParamSamplingEnabled = function() -- Line: 236; upvalues: u31 (ref)
        return u31
    end,
    _flushAllForTesting = flushAll,
    _resetAllForTesting = function() -- Line: 240; upvalues: u32 (ref), u33 (ref), u49 (ref)
        u32 = {}
        u33 = {}
        u49 = false
    end,
    _setSamplingForTesting = function(a1, a2) -- Line: 246; upvalues: u25 (ref), u31 (ref); types: a1: boolean, a2: boolean
        u25 = a1
        u31 = a2
    end,
    _setFlushDelayForTesting = function(a1) -- Line: 251; upvalues: u48 (ref); types: a1: number
        u48 = a1
    end,
}