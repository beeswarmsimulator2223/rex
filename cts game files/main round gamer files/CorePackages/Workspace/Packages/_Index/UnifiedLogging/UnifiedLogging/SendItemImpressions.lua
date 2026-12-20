-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.UnifiedLogging.UnifiedLogging.SendItemImpressions
-- Decompile time: 14.26 ms

local AppStorageService = game:GetService("AppStorageService")
local UnifiedLogging = script:FindFirstAncestor("UnifiedLogging")
local Parent = UnifiedLogging.Parent
local ArgCheck = require(Parent.ArgCheck)
local Cryo = require(Parent.Cryo)
local DiscoveryEventErrorLogger = require(Parent.DiscoveryUtils).DiscoveryEventErrorLogger
local ContentType = require(UnifiedLogging.ContentType)
local itemImpressionsEvent = require(UnifiedLogging.itemImpressionsEvent)
local sduiCustomImpressionsEvent = require(UnifiedLogging.sduiCustomImpressionsEvent)
local userEntryUtils = require(UnifiedLogging.userEntryUtils)
local buildItemMetadataFields = require(UnifiedLogging.buildItemMetadataFields)
local buildGameMetadataFields = require(UnifiedLogging.buildGameMetadataFields)

require(UnifiedLogging.SduiAnalyticsTypes)

local FFlagLuaAppDesktopFriendCarouselClicks = require(Parent.SharedFlags).FFlagLuaAppDesktopFriendCarouselClicks
local FFlagProfilePlatformEnableImpressions = require(Parent.SharedFlags).FFlagProfilePlatformEnableImpressions
local FFlagItemImpressionsAddGameMetadata = require(Parent.SharedFlags).FFlagItemImpressionsAddGameMetadata
local FFlagEnableTopSongsSort = require(Parent.SharedFlags).FFlagEnableTopSongsSort

local function u58(a1, a2, a3, a4, a5, a6, a7, a8, a9, a10)
    -- Line: 25
    -- upvalues: ArgCheck (val), DiscoveryEventErrorLogger (val), FFlagProfilePlatformEnableImpressions (val)
    -- types: a3: string, a4: number, a5: number, a7: number?, a8: string?, a9: string?, a10: number?
    local v1, v2, v3
    local v4 = {}
    local v5 = {}
    local v6 = {}
    local v7 = {}
    local v8 = {}
    local v9 = {}
    local v10 = nil
    local v11 = nil
    local v12, v13, v14, v15, v16, v17, v18, v19, v20 = a3, a5, a6, a7, a2, a8, a9, a4, a10

    for i, j in a1, v10, v11 do
        v1 = v16 and v16[j] or nil

        if v1 == nil then
            DiscoveryEventErrorLogger.reportError(
                "SendItemImpressionsEventNilEntry",
                ("Entry at index %* was nil when sending item impressions for collection %*"):format(j, v14),
                {entryIndex = j, collectionId = v14}
            )
        else
            table.insert(v4, v1.id)
            table.insert(v5, j)
            table.insert(v7, j)

            if not v19 or not (v19 > 0) then
                ArgCheck.assert(v19 ~= 0)

                v2 = 1
                v3 = j
            else
                v2 = math.ceil(j / v19)
                v3 = j % v19

                if v3 == 0 then
                    v3 = v19
                end

                table.insert(v6, v2)
            end

            if v20 then
                table.insert(v8, v20 + v2 - 1)
                table.insert(v9, v3)
            end
        end
    end

    local v21 = #v4
    ArgCheck.assert(v21 == #v5)

    if #v6 > 0 then
        ArgCheck.assert(v21 == #v6)
    end

    if #v8 > 0 then
        ArgCheck.assert(v21 == #v8)
    end

    if #v9 > 0 then
        ArgCheck.assert(v21 == #v9)
    end

    v10 = {
        contentType = v12,
        itemIds = table.concat(v4, ","),
        itemPositions = table.concat(v5, ","),
        positionsInTopic = table.concat(v7, ","),
        collectionPosition = v13,
        collectionId = v14,
        totalNumberOfItems = if not v15 then if not v16 then 0 else #v16 else v15,
        collectionComponentType = v17,
        collectionIdStr = if not FFlagProfilePlatformEnableImpressions then nil else v18,
    }

    if #v6 > 0 then
        v10.rowNumbers = table.concat(v6, ",")
    end

    if #v8 > 0 then
        v10.feedRowNumbers = table.concat(v8, ",")
    end

    if #v9 > 0 then
        v10.positionsInRow = table.concat(v9, ",")
    end

    return v10
end

local function u59(a1, a2, a3)
    -- Line: 125
    -- upvalues: FFlagLuaAppDesktopFriendCarouselClicks (val), userEntryUtils (val)
    -- types: a3: string
    local v1, v2
    local v3 = {}
    local v4 = {}
    local v5 = {}
    local v6 = nil
    local v7 = nil
    local v8, v9 = a3, a2

    for i, j in a1, v6, v7 do
        v1 = v9 and v9[j] or nil

        if v1 ~= nil then
            if not FFlagLuaAppDesktopFriendCarouselClicks then
                table.insert(v3, v1.presence and v1.presence.userPresenceType or "")
                table.insert(v4, if not v1.isFriend then "notFriend" else "friend")
                table.insert(v5, if not v1.presence then "-1" else if not v1.presence.universeId then "-1" else if v1.presence.universeId == "" then "-1" else v1.presence.universeId)
            else
                v2 = userEntryUtils.extractFieldsFromUserEntry(v1)
                table.insert(v3, v2.presence)
                table.insert(v4, v2.friendStatus)
                table.insert(v5, v2.presenceUniverseId)
            end
        end
    end

    return {
        sourceCarousel = v8,
        presences = table.concat(v3, ","),
        friendStatuses = table.concat(v4, ","),
        presenceUniverseIds = table.concat(v5, ","),
    }
end

local v1 = if not FFlagProfilePlatformEnableImpressions then
    nil
else
    function(a1, a2, a3, a4, a5, a6, a7, a8, a9)
        -- Line: 214
        -- upvalues: DiscoveryEventErrorLogger (val), u58 (val), FFlagItemImpressionsAddGameMetadata (val)
        -- upvalues: ContentType (val), buildGameMetadataFields (val), Cryo (val), itemImpressionsEvent (val)
        -- types: a3: table, a4: table, a5: number, a6: string, a7: string, a8: number, a9: string
        if a1 and a2 then
            if a3 and #a3 ~= 0 then
                if a4 and #a4 ~= 0 then
                    local v1 = u58(a3, a4, a7, a5, a8, nil, #a4, nil, a9)

                    if not FFlagItemImpressionsAddGameMetadata then
                        itemImpressionsEvent(a1, a6, a7, v1)
                        return
                    end

                    local v2 = v1

                    if a7 == ContentType.Game then
                        v2 = Cryo.Dictionary.union(v2, (buildGameMetadataFields(a3, a4, a9)))
                    end

                    itemImpressionsEvent(a1, a6, a7, v2)

                    return
                end

                return
            end

            return
        end

        DiscoveryEventErrorLogger.reportError(
            "SendItemImpressionsFromProfile",
            ("Event Ingest or App Analytics was nil when trying to send itemImpressions for collection %* on Profile Platform"):format(a9),
            {eventIngest = a1, appAnalytics = a2, collectionIdStr = a9}
        )
    end

return {
    sendFromFriendsCarousel = function(a1, a2, a3, a4, a5, a6, a7, a8)
        -- Line: 166
        -- upvalues: FFlagLuaAppDesktopFriendCarouselClicks (val), DiscoveryEventErrorLogger (val), ContentType (val)
        -- upvalues: u58 (val), u59 (val), Cryo (val), itemImpressionsEvent (val)
        -- types: a6: number, a8: string
        if a1 and a2 then
            if a3 and #a3 ~= 0 then
                if a4 and #a4 ~= 0 then
                    local v1 = #a4
                    local User = ContentType.User

                    itemImpressionsEvent(a1, a5, User, (Cryo.Dictionary.union(u58(a3, a4, User, v1, a6, a7), (u59(a3, a4, a8)))))

                    return
                end

                return
            end

            return
        end

        if FFlagLuaAppDesktopFriendCarouselClicks then
            DiscoveryEventErrorLogger.reportError(
                "SendItemImpressionsService",
                ("Event Ingest or App Analytics was nil when trying to send itemImpressions for collection %*"):format(a7),
                {eventIngest = a1, appAnalytics = a2, sortId = a7}
            )
        end
    end,
    sendFromItemCollection = if not FFlagEnableTopSongsSort then
        nil
    else
        function(a1, a2, a3, a4, a5, a6, a7, a8, a9, a10, a11)
            -- Line: 346
            -- upvalues: DiscoveryEventErrorLogger (val), u58 (val), FFlagItemImpressionsAddGameMetadata (val)
            -- upvalues: ContentType (val), buildGameMetadataFields (val), Cryo (val), itemImpressionsEvent (val)
            -- types: a4: table, a5: number, a7: number, a8: string, a9: number, a10: number?, a11: string?
            if a1 and a2 then
                if a3 and #a3 ~= 0 then
                    if a4 and #a4 ~= 0 then
                        local v1 = u58(a3, a4, a8, a5, a7, a10, a9, nil, a11)

                        if not FFlagItemImpressionsAddGameMetadata then
                            itemImpressionsEvent(a1, a6, a8, v1)
                            return
                        end

                        if a8 == ContentType.Game then
                            v1 = Cryo.Dictionary.union(v1, (buildGameMetadataFields(a3, a4, a11)))
                        end

                        itemImpressionsEvent(a1, a6, a8, v1)

                        return
                    end

                    return
                end

                return
            end

            DiscoveryEventErrorLogger.reportError(
                "SendItemImpressionsService",
                ("Event Ingest or App Analytics was nil when trying to send itemImpressions for collection %*"):format(a10),
                {eventIngest = a1, appAnalytics = a2, sortId = a10}
            )
        end,
    sendFromProfile = if not FFlagProfilePlatformEnableImpressions then nil else v1,
    sendFromServerDrivenUi = function(a1, a2, a3, a4, a5, a6, a7, a8, a9, a10, a11)
        -- Line: 273
        -- upvalues: DiscoveryEventErrorLogger (val), u58 (val), buildItemMetadataFields (val), Cryo (val)
        -- upvalues: AppStorageService (val), sduiCustomImpressionsEvent (val), itemImpressionsEvent (val)
        -- types: a2: table, a3: table, a5: string, a7: string, a8: number, a9: number, a10: number?, a11: string?
        if not a1 then
            DiscoveryEventErrorLogger.reportError(
                "SendItemImpressionsFromSduiNilService",
                ("Event Ingest was nil when trying to send itemImpressions for collection %*"):format(a6),
                {collectionId = a6}
            )
            return
        end

        if a2 and #a2 ~= 0 then
            if a3 and #a3 ~= 0 then
                if not a4 then
                    return
                end

                local v1 = u58(a2, a3, a7, a8, a9, a6, a4.totalNumberOfItems, a4.collectionComponentType, nil, a10)
                local v2 = Cryo.Dictionary.join(a4, buildItemMetadataFields(a2, a3, a6), v1)
                local Item = AppStorageService:GetItem("MobileAdvertisingId")

                if Item and Item ~= "" then
                    v2.mobileAdvertisingId = Item
                end

                if v2.collectionId
                    and type(v2.collectionId) == "string"
                    and type((tonumber(v2.collectionId))) ~= "number" then
                    v2.collectionIdStr = v2.collectionId
                    v2.collectionId = nil
                end

                if a11 then
                    sduiCustomImpressionsEvent(a11, a5, v2)
                    return
                end

                itemImpressionsEvent(a1, a5, a7, v2)
            end
        end
    end,
}