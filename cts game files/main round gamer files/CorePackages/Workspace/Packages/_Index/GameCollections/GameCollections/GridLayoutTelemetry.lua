-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.GameCollections.GameCollections.GridLayoutTelemetry
-- Decompile time: 1.12 ms

local GameCollections = script:FindFirstAncestor("GameCollections")
local TelemetryService = game:GetService("TelemetryService")
local Parent = GameCollections.Parent

require(Parent.DiscoveryTypes)

local u14 = {
    Enum.TelemetryStandardizedField.AddOsInfo,
    Enum.TelemetryStandardizedField.AddSessionInfo,
}
local u17 = {
    eventName = "TileSkipped",
    description = "This is fired when a tile render gets skipped.",
    backends = {"EventIngest", "Points"},
}
u17.throttlingPercentage = game:DefineFastInt("TileSkippedTelemetryThrottleHundredthsPercent", 0)
u17.lastUpdated = {26, 1, 16}
local u31 = {
    eventName = "TilePlaced",
    description = "This is fired when a tile position has been determined.",
    backends = {"EventIngest", "Points"},
}
u31.throttlingPercentage = game:DefineFastInt("TilePlacedTelemetryThrottleHundredthsPercent", 0)
u31.lastUpdated = {26, 1, 16}

return {
    logTileSkipped = function(a1, a2, a3, a4, a5, a6, a7, a8, a9)
        -- Line: 35
        -- upvalues: TelemetryService (val), u17 (val), u14 (val)
        -- types: a1: string?, a2: string?, a4: string, a5: number, a6: number, a7: number, a8: number?, a9: string?
        TelemetryService:LogEvent(
            u17,
            {
                standardizedFields = u14,
                customFields = {
                    adId = a1,
                    universeId = a2,
                    tileType = a3,
                    pageContext = a4,
                    numColumns = a5,
                    numRows = a6,
                    originalFeedIndex = a7,
                    sortIndex = a8,
                    topicId = a9,
                },
            }
        )
    end,
    logTilePlaced = function(a1, a2, a3, a4, a5, a6, a7, a8, a9, a10, a11)
        -- Line: 64
        -- upvalues: TelemetryService (val), u31 (val), u14 (val)
        -- types: a1: string?, a2: string?, a4: string, a5: number, a6: number, a7: number, a8: number, a9: number?
        -- types: a10: string?, a11: number?
        TelemetryService:LogEvent(
            u31,
            {
                standardizedFields = u14,
                customFields = {
                    adId = a1,
                    universeId = a2,
                    tileType = a3,
                    pageContext = a4,
                    numColumns = a5,
                    numRows = a6,
                    originalFeedIndex = a7,
                    finalFeedIndex = a8,
                    sortIndex = a9,
                    topicId = a10,
                    totalFilledColumns = a11,
                },
            }
        )
    end,
}