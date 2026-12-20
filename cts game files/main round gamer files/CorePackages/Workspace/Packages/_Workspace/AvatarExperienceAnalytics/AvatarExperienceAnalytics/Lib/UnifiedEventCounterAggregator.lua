-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AvatarExperienceAnalytics.AvatarExperienceAnalytics.Lib.UnifiedEventCounterAggregator
-- Decompile time: 18.17 ms

local scheduleFlush
local Parent = script:FindFirstAncestor("AvatarExperienceAnalytics").Parent
local UnifiedEventLogEnums = require(script.Parent.Parent.UnifiedEventLogEnums)

require(script.Parent.Parent.Generated.UnifiedEventTypes)

local MarketplaceUnifiedAction = UnifiedEventLogEnums.MarketplaceUnifiedAction
local MarketplaceUnifiedActionNumbers = UnifiedEventLogEnums.MarketplaceUnifiedActionNumbers
local sendAXCounterV2 = require(script.Parent.Parent.sendAXCounterV2)
local UnifiedEventEnums = require(Parent.UnifiedEventEnums)
local isRunningInStudio = require(Parent.AppCommonLib).isRunningInStudio
local AvatarExperienceFlags = require(Parent.AvatarExperienceFlags)
local FIntAXUnifiedEventCounterFlushSeconds = AvatarExperienceFlags.FIntAXUnifiedEventCounterFlushSeconds
local FIntAXUnifiedEventCounterImpressionFlushSeconds = AvatarExperienceFlags.FIntAXUnifiedEventCounterImpressionFlushSeconds
local FIntAXUnifiedEventCounterMaxKeys = AvatarExperienceFlags.FIntAXUnifiedEventCounterMaxKeys
local FIntAXUnifiedEventCounterIdleSeconds = AvatarExperienceFlags.FIntAXUnifiedEventCounterIdleSeconds
local FFlagAXUnifiedEventCounterDebugLogs = AvatarExperienceFlags.FFlagAXUnifiedEventCounterDebugLogs
local FFlagAXUnifiedEventStrictPayloads = AvatarExperienceFlags.FFlagAXUnifiedEventStrictPayloads
local u43 = {
    [MarketplaceUnifiedAction.PURCHASE_ATTEMPT] = true,
    [MarketplaceUnifiedAction.PURCHASE_SUCCESS] = true,
}
local u48 = {
    [MarketplaceUnifiedAction.ITEM_IMPRESSION] = true,
    [MarketplaceUnifiedAction.WIDGET_IMPRESSION] = true,
    [MarketplaceUnifiedAction.UI_ELEMENT_IMPRESSION] = true,
    [MarketplaceUnifiedAction.WIDGET_LOADED] = true,
}
local v1 = {}

local function newWindow(a1, a2, a3) -- Line: 94; types: a1: string, a2: number, a3: boolean
    return {
        keyCount = 0,
        recordCount = 0,
        armedAtCount = 0,
        waitedSeconds = 0,
        label = a1,
        maxSeconds = a2,
        buckets = {},
        tracksPhase = a3,
    }
end

local u63 = newWindow("short", FIntAXUnifiedEventCounterFlushSeconds, false)
local u68 = newWindow("long", FIntAXUnifiedEventCounterImpressionFlushSeconds, true)
local u69 = nil
local u70 = {}

local function invertEnum(a1) -- Line: 121; types: a1: table
    local v1
    local v2 = {}

    for i, j in a1 do
        v1 = tostring(j)
        v2[v1] = (tostring(i))
    end

    return v2
end

local u77 = invertEnum(if not FFlagAXUnifiedEventStrictPayloads then MarketplaceUnifiedAction else MarketplaceUnifiedActionNumbers)
local u82 = invertEnum(UnifiedEventEnums.MarketplaceUnifiedSurfaceNumbers)

local function toDimensionString(a1) -- Line: 137; types: a1: string?
    if a1 ~= nil and a1 ~= "" then
        return (tostring(a1))
    end

    return "Unknown"
end

local function toElementNameDimension(a1) -- Line: 148; types: a1: string?
    local v1
    local v2 = if a1 == nil then "Unknown" else if a1 ~= "" then tostring(a1) else "Unknown"

    while true do
        v1 = string.gsub(v2, "[_:%-]%d+$", "")

        if v1 == v2 or v1 == "" then
            break
        end

        v2 = v1
    end

    return v2
end

local function toEnumName(a1, a2) -- Line: 161; upvalues: FFlagAXUnifiedEventStrictPayloads (val); types: a2: table
    local v1

    if FFlagAXUnifiedEventStrictPayloads then
        if (if a1 ~= nil then tostring(a1) else "") == "" then
            return "Unknown"
        end

        return a2[v1] or v1
    end

    if a1 ~= nil and a1 ~= "" then
        v1 = tostring(a1)
        return a2[v1] or v1
    end

    return "Unknown"
end

local function debugEnabled()
    -- Line: 182
    -- upvalues: FFlagAXUnifiedEventCounterDebugLogs (val), isRunningInStudio (val)
    return FFlagAXUnifiedEventCounterDebugLogs and isRunningInStudio()
end

local function describe(a1) -- Line: 187; types: a1: table
    return string.format("action=%s surface=%s page=%s element=%s filterPass=%s conforms=%s", a1.action, a1.surface, a1.navigationPage, a1.elementName or "-", a1.filterPass or "-", a1.conforms or "-")
end

local function bucketKey(a1) -- Line: 201; types: a1: table
    return table.concat(
        {
            a1.action,
            a1.surface,
            a1.navigationPage,
            a1.elementName or "",
            a1.filterPass or "",
            a1.conforms or "",
        },
        "|"
    )
end

local function peekPhase(a1) -- Line: 213; upvalues: u70 (ref); types: a1: string
    if u70[a1] then
        return "Continued"
    end

    return "Initial"
end

local function takePhase(a1) -- Line: 219; upvalues: u70 (ref); types: a1: string
    local v1 = if not u70[a1] then "Initial" else "Continued"
    u70[a1] = true

    return v1
end

local function emit(a1, a2, a3)
    -- Line: 227
    -- upvalues: FFlagAXUnifiedEventCounterDebugLogs (val), isRunningInStudio (val), describe (val)
    -- upvalues: sendAXCounterV2 (val)
    -- types: a1: table, a2: number, a3: string?
    local v1 = {action = a1.action, surface = a1.surface, navigationPage = a1.navigationPage}

    if a1.elementName ~= nil then
        v1.elementName = a1.elementName
    end

    if a1.filterPass ~= nil then
        v1.filterPass = a1.filterPass
    end

    if a1.conforms ~= nil then
        v1.conforms = a1.conforms
    end

    if a3 ~= nil then
        v1.phase = a3
    end

    if FFlagAXUnifiedEventCounterDebugLogs and isRunningInStudio() then
        print(string.format("%s SEND increment=%d phase=%s %s", "[AXUnifiedEventCounters]", a2, a3 or "-", describe(a1)))
    end

    sendAXCounterV2("AXUnifiedEventSent", v1, a2)
end

local function flushWindow(a1)
    -- Line: 258
    -- upvalues: FFlagAXUnifiedEventCounterDebugLogs (val), isRunningInStudio (val), emit (val), u70 (ref)
    -- types: a1: table
    local count, dimensions, v1

    if a1.pendingFlush ~= nil then
        task.cancel(a1.pendingFlush)

        a1.pendingFlush = nil
    end

    local buckets = a1.buckets
    local keyCount = a1.keyCount
    a1.buckets = {}
    a1.keyCount = 0
    a1.waitedSeconds = 0

    if FFlagAXUnifiedEventCounterDebugLogs and isRunningInStudio() and keyCount > 0 then
        print(string.format("%s FLUSH %s %d key(s)", "[AXUnifiedEventCounters]", a1.label, keyCount))
    end

    local v2 = nil
    local v3 = nil

    for i, j in buckets, v2, v3 do
        dimensions = j.dimensions
        count = j.count

        if not a1.tracksPhase then
            v1 = nil
        else
            v1 = if not u70[i] then "Initial" else "Continued"
            u70[i] = true
        end

        emit(dimensions, count, v1)
    end
end

function v1.flush() -- Line: 280; upvalues: flushWindow (val), u63 (val), u68 (val)
    flushWindow(u63)
    flushWindow(u68)
end

function scheduleFlush(a1)
    -- Line: 288
    -- upvalues: FIntAXUnifiedEventCounterIdleSeconds (val), FFlagAXUnifiedEventCounterDebugLogs (val)
    -- upvalues: isRunningInStudio (val), flushWindow (val), scheduleFlush (val)
    -- types: a1: table
    if a1.pendingFlush ~= nil then
        return
    end

    local u5 = math.max(FIntAXUnifiedEventCounterIdleSeconds, 1)

    if FFlagAXUnifiedEventCounterDebugLogs and isRunningInStudio() and a1.waitedSeconds == 0 then
        print(string.format("%s SCHEDULE %s idle=%ds max=%ds", "[AXUnifiedEventCounters]", a1.label, u5, a1.maxSeconds))
    end

    a1.armedAtCount = a1.recordCount
    a1.pendingFlush = task.delay(
        u5,
        function()
            -- Line: 302
            -- upvalues: a1 (val), u5 (val), FFlagAXUnifiedEventCounterDebugLogs (upval), isRunningInStudio (upval)
            -- upvalues: flushWindow (upval), scheduleFlush (upval)
            a1.pendingFlush = nil
            a1.waitedSeconds = a1.waitedSeconds + u5

            if not (a1.recordCount == a1.armedAtCount)
                and not (a1.maxSeconds <= a1.waitedSeconds) then
                scheduleFlush(a1)
                return
            end

            if FFlagAXUnifiedEventCounterDebugLogs and isRunningInStudio() then
                local v1
                print(string.format("%s CLOSE %s after %ds (%s)", "[AXUnifiedEventCounters]", a1.label, a1.waitedSeconds, if not v1 then "max" else "idle"))
            end

            flushWindow(a1)
        end
    )
end

function v1.record(a1, a2, a3)
    -- Line: 331
    -- upvalues: u69 (ref), u70 (ref), u77 (val), FFlagAXUnifiedEventStrictPayloads (val), u82 (val)
    -- upvalues: MarketplaceUnifiedAction (val), toElementNameDimension (val), u43 (val), emit (val), u48 (val)
    -- upvalues: u68 (val), u63 (val), bucketKey (val), FFlagAXUnifiedEventCounterDebugLogs (val)
    -- upvalues: isRunningInStudio (val), describe (val), FIntAXUnifiedEventCounterMaxKeys (val), flushWindow (val)
    -- upvalues: scheduleFlush (val)
    -- types: a2: boolean?, a3: boolean?
    local v1, v2, v3
    local action = a1.action

    if action == nil then
        return
    end

    local navigationOpaquePage = a1.navigationOpaquePage or a1.navigationPage

    if navigationOpaquePage ~= nil and navigationOpaquePage ~= u69 then
        u69 = navigationOpaquePage
        u70 = {}
    end

    local v4 = {}
    local v5 = u77

    if FFlagAXUnifiedEventStrictPayloads then
        v2 = if action ~= nil then tostring(action) else ""
        v1 = if v2 ~= "" then v5[v2] or v2 else "Unknown"
    elseif action == nil then
        v1 = "Unknown"
    elseif action ~= "" then
        v2 = tostring(action)
        v1 = v5[v2] or v2
    else
        v1 = "Unknown"
    end

    v4.action = v1
    local surface = a1.surface
    v2 = u82

    if FFlagAXUnifiedEventStrictPayloads then
        v3 = if surface ~= nil then tostring(surface) else ""
        v1 = if v3 ~= "" then v2[v3] or v3 else "Unknown"
    elseif surface == nil then
        v1 = "Unknown"
    elseif surface ~= "" then
        v3 = tostring(surface)
        v1 = v2[v3] or v3
    else
        v1 = "Unknown"
    end

    v4.surface = v1
    local navigationPage = a1.navigationPage
    v4.navigationPage = if navigationPage == nil then
        "Unknown"
    else
        if navigationPage ~= "" then tostring(navigationPage) else "Unknown"
    v4.elementName = if action ~= MarketplaceUnifiedAction.UI_ELEMENT_CLICK then
        nil
    else
        toElementNameDimension(a1.elementName)
    v4.filterPass = if a2 == nil then nil else tostring(a2)
    v4.conforms = if not FFlagAXUnifiedEventStrictPayloads then nil else if a3 ~= false then nil else "false"

    if u43[action] then
        emit(v4, 1)
        return
    end

    v1 = if not u48[action] then u63 else u68
    v1.recordCount = v1.recordCount + 1
    v5 = bucketKey(v4)
    v2 = v1.buckets[v5]

    if v2 ~= nil then
        v2.count = v2.count + 1
    else
        v1.buckets[v5] = {count = 1, dimensions = v4}
        v1.keyCount = v1.keyCount + 1

        if FFlagAXUnifiedEventCounterDebugLogs and isRunningInStudio() then
            print(string.format("%s OPEN %s bucket (%d open) phase=%s %s", "[AXUnifiedEventCounters]", v1.label, v1.keyCount, if not v1.tracksPhase then "-" else if not u70[v5] then "Initial" else "Continued", describe(v4)))
        end
    end

    if FIntAXUnifiedEventCounterMaxKeys <= v1.keyCount then
        flushWindow(v1)
        return
    end

    scheduleFlush(v1)
end

return v1