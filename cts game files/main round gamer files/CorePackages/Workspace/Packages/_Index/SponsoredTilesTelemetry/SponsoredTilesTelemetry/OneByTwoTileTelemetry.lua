-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.SponsoredTilesTelemetry.SponsoredTilesTelemetry.OneByTwoTileTelemetry
-- Decompile time: 5.03 ms

local TelemetryService = game:GetService("TelemetryService")
local Parent = (script:FindFirstAncestor("SponsoredTilesTelemetry")).Parent
local FFlagLuaAppEnableOneByTwoTileFunnelTelemetry = require(Parent.SharedFlags).FFlagLuaAppEnableOneByTwoTileFunnelTelemetry
local u19 = if not FFlagLuaAppEnableOneByTwoTileFunnelTelemetry then
    nil
else
    {
        Enum.TelemetryStandardizedField.AddOsInfo,
        Enum.TelemetryStandardizedField.AddSessionInfo,
    }
local u22 = if not FFlagLuaAppEnableOneByTwoTileFunnelTelemetry then nil else {}
local u23 = {
    eventName = "OneByTwoTileActivated",
    description = "Counter for OneByTwoTileActivated events.",
    backends = {"RobloxTelemetryCounter"},
    lastUpdated = {26, 8, 5},
}
local u30 = {
    eventName = "OneByTwoTileCtaActivated",
    description = "Counter for OneByTwoTileCtaActivated events.",
    backends = {"RobloxTelemetryCounter"},
    lastUpdated = {26, 8, 5},
}
local u37 = {
    eventName = "OneByTwoTileGameJoinInitiated",
    description = "Counter for OneByTwoTileGameJoinInitiated events.",
    backends = {"RobloxTelemetryCounter"},
    lastUpdated = {26, 8, 5},
}
local u44 = {
    eventName = "OneByTwoTileVideoLoaded",
    description = "Fired when OneByTwoTile VideoDisplay LoadAsync succeeds.",
    backends = {"EventIngest", "Points"},
}
u44.throttlingPercentage = game:DefineFastInt("LuaAppOneByTwoTileVideoLoadedTelemetryThrottleHundredthsPercent", 0)
u44.lastUpdated = {26, 8, 26}

local function makeFunnelConfig(a1, a2) -- Line: 73; types: a1: string, a2: string
    return {
        throttlingPercentage = 10000,
        links = "https://roblox.atlassian.net/browse/ADS-11511",
        eventName = a1,
        backends = {"EventIngest", "Points"},
        lastUpdated = {26, 9, 21},
        description = a2,
    }
end

local u64 = if not FFlagLuaAppEnableOneByTwoTileFunnelTelemetry then
    nil
else
    makeFunnelConfig("OneByTwoTileResponseReceived", "Fired when an omni-recommendations response contains a OneByTwoTile.")
local u71 = if not FFlagLuaAppEnableOneByTwoTileFunnelTelemetry then
    nil
else
    makeFunnelConfig("OneByTwoTilePlaced", "Fired when a OneByTwoTile is placed into a grid.")
local u78 = if not FFlagLuaAppEnableOneByTwoTileFunnelTelemetry then
    nil
else
    makeFunnelConfig("OneByTwoTileSkipped", "Fired when a OneByTwoTile cannot be placed into any grid.")
local u85 = if not FFlagLuaAppEnableOneByTwoTileFunnelTelemetry then
    nil
else
    makeFunnelConfig("OneByTwoTileRendered", "Fired when a OneByTwoTile component mounts.")

local function logFunnelEvent(a1, a2)
    -- Line: 103
    -- upvalues: u22 (val), TelemetryService (val), u19 (val)
    -- types: a2: table
    local v1 = ("%*:%*"):format(a1.eventName, a2.oneByTwoTileFlowId)

    if u22[v1] then
        return
    end

    u22[v1] = true
    TelemetryService:LogEvent(
        a1,
        {standardizedFields = u19, customFields = a2}
    )
end

return {
    CtaType = {GameJoin = "GameJoin", Clickout = "Clickout"},
    logOneByTwoTileActivated = function() -- Line: 119; upvalues: TelemetryService (val), u23 (val)
        TelemetryService:LogCounter(
            u23,
            {},
            1
        )
    end,
    logOneByTwoTileCtaActivated = function(a1) -- Line: 123; upvalues: TelemetryService (val), u30 (val); types: a1: string
        TelemetryService:LogCounter(
            u30,
            {customFields = {CtaType = a1}},
            1
        )
    end,
    logOneByTwoTileGameJoinInitiated = function() -- Line: 127; upvalues: TelemetryService (val), u37 (val)
        TelemetryService:LogCounter(
            u37,
            {},
            1
        )
    end,
    logOneByTwoTileVideoLoaded = function(a1, a2, a3)
        -- Line: 131
        -- upvalues: TelemetryService (val), u44 (val)
        -- types: a1: number, a2: number, a3: string?
        TelemetryService:LogEvent(
            u44,
            {
                standardizedFields = {
                    Enum.TelemetryStandardizedField.AddOsInfo,
                    Enum.TelemetryStandardizedField.AddSessionInfo,
                },
                customFields = {videoLengthSec = a1, loadDurationSec = a2, nativeAdData = a3},
            }
        )
    end,
    logOneByTwoTileResponseReceived = function(a1) -- Line: 149; upvalues: u64 (val), u22 (val), TelemetryService (val), u19 (val); types: a1: table
        local v1 = ("%*:%*"):format(u64.eventName, a1.oneByTwoTileFlowId)

        if u22[v1] then
            return
        end

        u22[v1] = true
        TelemetryService:LogEvent(
            u64,
            {standardizedFields = u19, customFields = a1}
        )
    end,
    logOneByTwoTilePlaced = function(a1) -- Line: 153; upvalues: u71 (val), u22 (val), TelemetryService (val), u19 (val); types: a1: table
        local v1 = ("%*:%*"):format(u71.eventName, a1.oneByTwoTileFlowId)

        if u22[v1] then
            return
        end

        u22[v1] = true
        TelemetryService:LogEvent(
            u71,
            {standardizedFields = u19, customFields = a1}
        )
    end,
    logOneByTwoTileSkipped = function(a1) -- Line: 157; upvalues: u78 (val), u22 (val), TelemetryService (val), u19 (val); types: a1: table
        local v1 = ("%*:%*"):format(u78.eventName, a1.oneByTwoTileFlowId)

        if u22[v1] then
            return
        end

        u22[v1] = true
        TelemetryService:LogEvent(
            u78,
            {standardizedFields = u19, customFields = a1}
        )
    end,
    logOneByTwoTileRendered = function(a1) -- Line: 161; upvalues: u85 (val), u22 (val), TelemetryService (val), u19 (val); types: a1: table
        local v1 = ("%*:%*"):format(u85.eventName, a1.oneByTwoTileFlowId)

        if u22[v1] then
            return
        end

        u22[v1] = true
        TelemetryService:LogEvent(
            u85,
            {standardizedFields = u19, customFields = a1}
        )
    end,
}