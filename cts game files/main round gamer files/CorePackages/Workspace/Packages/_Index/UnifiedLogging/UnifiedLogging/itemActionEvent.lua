-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.UnifiedLogging.UnifiedLogging.itemActionEvent
-- Decompile time: 8.79 ms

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
local FFlagLuaAppUnifiedLoggingDialogContentType = require(script.Parent.FFlagLuaAppUnifiedLoggingDialogContentType)
local FFlagLuaAppMigrateItemEventsTelemetryService = require(Parent.SharedFlags).FFlagLuaAppMigrateItemEventsTelemetryService
local FFlagLuaAppItemEventsTelemetryServiceShadowTraffic = require(Parent.SharedFlags).FFlagLuaAppItemEventsTelemetryServiceShadowTraffic
local v1 = game:DefineFastInt("LuaAppItemActionEventThrottlingHundredthsPercent", 10000)
local v2 = game:DefineFastInt("LuaAppItemActionShadowThrottlingHundredthsPercent", 10000)
local u70 = nil

if FFlagLuaAppMigrateItemEventsTelemetryService then
    u70 = {
        eventName = "itemAction",
        description = "Fires for default user actions, primarily through SDUI",
        backends = {"EventIngest"},
        throttlingPercentage = v1,
        lastUpdated = {26, 2, 4},
    }
end

local u81 = nil

if FFlagLuaAppItemEventsTelemetryServiceShadowTraffic then
    u81 = {
        eventName = "itemActionShadow",
        description = "Shadow traffic for itemAction event recovery percentage",
        backends = {"EventIngest"},
        throttlingPercentage = v2,
        lastUpdated = {26, 3, 4},
    }
end

local union = t.union
local interface = t.interface
local v3 = {}
local number = if not FFlagLuaAppLoosenCollectionIdTypeInterface then
    t.number
else
    t.union(t.string, t.number)
v3.collectionId = number
v3.collectionIdStr = t.optional(t.string)
local v4 = union(
    interface(v3),
    t.interface({
        collectionId = t.optional(if not FFlagLuaAppLoosenCollectionIdTypeInterface then t.number else t.union(t.string, t.number)),
        collectionIdStr = t.string,
    })
)
local v5 = {
    collectionPosition = t.number,
    totalNumberOfItems = t.number,
    contentType = t.string,
    itemId = t.optional(t.string),
    itemPosition = t.optional(t.number),
    positionInRow = t.optional(t.number),
    rowNumber = t.optional(t.number),
    feedRowNumber = t.optional(t.number),
    positionInTopic = t.optional(t.number),
    actionType = t.string,
    interactionUuid = t.optional(t.string),
}
local u157 = t.intersection(v4, t.interface(v5))
local v6 = t.intersection(
    v4,
    t.interface(
        Cryo.Dictionary.join(
            v5,
            {
                itemId = t.string,
                itemPosition = t.number,
                sourceCarousel = t.string,
                friendStatus = t.string,
                presence = t.string,
                presenceUniverseId = t.string,
            }
        )
    )
)
v3 = if not FFlagLuaAppUnifiedLoggingDialogContentType then
    nil
else
    t.interface({
        contentType = t.string,
        actionType = t.string,
        interactionUuid = t.optional(t.string),
    })
local u192 = {[ContentType.User] = v6}

if FFlagLuaAppUnifiedLoggingDialogContentType then
    u192[ContentType.Dialog] = v3
end

return function(a1, a2, a3, a4)
    -- Line: 115
    -- upvalues: u192 (val), u157 (ref), DiscoveryEventErrorLogger (val), HttpService (val)
    -- upvalues: FFlagLuaAppMigrateItemEventsTelemetryService (val), TelemetryService (val), u70 (ref)
    -- upvalues: getPlatformTarget (val), FFlagLuaAppItemEventsTelemetryServiceShadowTraffic (val), u81 (ref)
    -- types: a2: string, a3: string, a4: table
    local v1, v2, v3, v4, v5
    local v6 = u192[a3] or u157

    if v6 then
        v3, v4 = v6(a4)

        if not v3 then
            DiscoveryEventErrorLogger.reportError("ItemActionEventInvalidInterface", v4)
        end
    end

    if not a4.interactionUuid then
        a4.interactionUuid = HttpService:GenerateGUID(false)
    end

    if not FFlagLuaAppMigrateItemEventsTelemetryService then
        a1:sendEventDeferred(a2, "itemAction", a4)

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
            u70,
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
            u81,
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