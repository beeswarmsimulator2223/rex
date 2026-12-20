-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.UnifiedLogging.UnifiedLogging.itemImpressionsEvent
-- Decompile time: 11.01 ms

local HttpService = game:GetService("HttpService")
local TelemetryService = game:GetService("TelemetryService")
local UnifiedLogging = script:FindFirstAncestor("UnifiedLogging")
local Parent = UnifiedLogging.Parent
local Cryo = require(Parent.Cryo)
local getPlatformTarget = require(Parent.Analytics).getPlatformTarget
local t = require(Parent.t)
local DiscoveryEventErrorLogger = require(Parent.DiscoveryUtils).DiscoveryEventErrorLogger
local ContentType = require(UnifiedLogging.ContentType)
local FFlagLuaAppLoosenCollectionIdTypeInterface = require(Parent.SharedFlags).FFlagLuaAppLoosenCollectionIdTypeInterface
local FFlagProfilePlatformEnableImpressions = require(Parent.SharedFlags).FFlagProfilePlatformEnableImpressions
local FFlagItemImpressionsAddGameMetadata = require(Parent.SharedFlags).FFlagItemImpressionsAddGameMetadata
local FFlagEnableTopSongsSort = require(Parent.SharedFlags).FFlagEnableTopSongsSort
local FFlagLuaAppMigrateItemEventsTelemetryService = require(Parent.SharedFlags).FFlagLuaAppMigrateItemEventsTelemetryService
local FFlagLuaAppItemEventsTelemetryServiceShadowTraffic = require(Parent.SharedFlags).FFlagLuaAppItemEventsTelemetryServiceShadowTraffic
local FFlagLuaAppItemImpressionsInteractionUuid = require(script.Parent.FFlagLuaAppItemImpressionsInteractionUuid)
local v1 = game:DefineFastInt("LuaAppItemImpressionsEventThrottlingHundredthsPercent", 10000)
local v2 = game:DefineFastInt("LuaAppItemImpressionsShadowThrottlingHundredthsPercent", 10000)
local u82 = nil

if FFlagLuaAppMigrateItemEventsTelemetryService then
    u82 = {
        eventName = "itemImpressions",
        description = "Fires when items become visible to the user, primarily through SDUI",
        backends = {"EventIngest"},
        throttlingPercentage = v1,
        lastUpdated = {26, 2, 4},
    }
end

local u93 = nil

if FFlagLuaAppItemEventsTelemetryServiceShadowTraffic then
    u93 = {
        eventName = "itemImpressionsShadow",
        description = "Shadow traffic for itemImpressions event recovery percentage",
        backends = {"EventIngest"},
        throttlingPercentage = v2,
        lastUpdated = {26, 3, 4},
    }
end

local v3 = nil
local union = t.union
local interface = t.interface
local v4 = {}
local number = if not FFlagLuaAppLoosenCollectionIdTypeInterface then
    t.number
else
    t.union(t.string, t.number)
v4.collectionId = number
v4.collectionIdStr = t.optional(t.string)
local v5 = union(
    interface(v4),
    t.interface({
        collectionId = t.optional(if not FFlagLuaAppLoosenCollectionIdTypeInterface then t.number else t.union(t.string, t.number)),
        collectionIdStr = t.string,
    })
)
local v6 = {
    collectionPosition = t.number,
    totalNumberOfItems = t.number,
    contentType = t.string,
    interactionUuid = if not FFlagLuaAppItemImpressionsInteractionUuid then nil else t.optional(t.string),
    itemIds = t.string,
    itemPositions = t.string,
    rowNumbers = t.optional(t.string),
    feedRowNumbers = t.optional(t.string),
    positionsInRow = t.optional(t.string),
    positionsInTopic = t.optional(t.string),
}
local u174 = t.intersection(v5, t.interface(v6))
local v7 = t.intersection(
    v5,
    t.interface(
        Cryo.Dictionary.join(
            v6,
            {
                sourceCarousel = t.string,
                friendStatuses = t.string,
                presences = t.string,
                presenceUniverseIds = t.string,
            }
        )
    )
)

if FFlagItemImpressionsAddGameMetadata then
    v3 = t.intersection(
        v5,
        t.interface(
            Cryo.Dictionary.join(
                v6,
                {universeId_arr = t.string, placeId_arr = t.string}
            )
        )
    )
end

local u213 = {[ContentType.User] = v7}
local v8 = if not FFlagItemImpressionsAddGameMetadata then
    if not FFlagProfilePlatformEnableImpressions then nil else u174
else
    if not FFlagProfilePlatformEnableImpressions then
        if not FFlagProfilePlatformEnableImpressions then nil else u174
    else
        v3
u213[ContentType.Game] = v8
v8 = if not FFlagEnableTopSongsSort then nil else u174
u213[ContentType.Song] = v8
u213[ContentType.Badge] = u174

return function(a1, a2, a3, a4)
    -- Line: 120
    -- upvalues: FFlagLuaAppItemImpressionsInteractionUuid (val), HttpService (val), u213 (val), u174 (ref)
    -- upvalues: DiscoveryEventErrorLogger (val), FFlagLuaAppMigrateItemEventsTelemetryService (val)
    -- upvalues: TelemetryService (val), u82 (ref), getPlatformTarget (val)
    -- upvalues: FFlagLuaAppItemEventsTelemetryServiceShadowTraffic (val), u93 (ref)
    -- types: a2: string, a3: string, a4: table
    local v1, v2, v3, v4, v5

    if FFlagLuaAppItemImpressionsInteractionUuid and not a4.interactionUuid then
        a4.interactionUuid = HttpService:GenerateGUID(false)
    end

    local v6 = u213[a3] or u174

    if v6 then
        v3, v4 = v6(a4)

        if not v3 then
            DiscoveryEventErrorLogger.reportError("ItemImpressionsEventInvalidInterface", v4)
        end
    end

    if not FFlagLuaAppMigrateItemEventsTelemetryService then
        a1:sendEventDeferred(a2, "itemImpressions", a4)

        v2, v1 = a4, a2
    else
        local v7
        v4 = nil
        v5 = nil
        v1, v2 = a2, a4

        for i, j in a4, v4, v5 do
            if type(j) == "boolean" then
                v7 = if j ~= true then if j ~= false then nil else "false" else "true"
                v2[i] = v7
            end
        end

        TelemetryService:LogEvent(
            u82,
            {
                eventContext = v1,
                standardizedFields = {
                    Enum.TelemetryStandardizedField.AddSessionInfo,
                    Enum.TelemetryStandardizedField.AddOsInfo,
                },
                customFields = v2,
                legacyOverrideTargetForEventIngest = getPlatformTarget(),
            }
        )
    end

    if FFlagLuaAppItemEventsTelemetryServiceShadowTraffic then
        local v8
        v3 = table.clone(v2)
        v5 = nil
        local v9 = nil

        for k, n in v3, v5, v9 do
            if type(n) == "boolean" then
                v8 = if n ~= true then if n ~= false then nil else "false" else "true"
                v3[k] = v8
            end
        end

        TelemetryService:LogEvent(
            u93,
            {
                eventContext = v1,
                standardizedFields = {
                    Enum.TelemetryStandardizedField.AddSessionInfo,
                    Enum.TelemetryStandardizedField.AddOsInfo,
                },
                customFields = v3,
                legacyOverrideTargetForEventIngest = getPlatformTarget(),
            }
        )
    end
end