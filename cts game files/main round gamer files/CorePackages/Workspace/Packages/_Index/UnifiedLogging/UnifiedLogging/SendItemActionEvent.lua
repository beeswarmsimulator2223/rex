-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.UnifiedLogging.UnifiedLogging.SendItemActionEvent
-- Decompile time: 5.28 ms

local AppStorageService = game:GetService("AppStorageService")
local UnifiedLogging = script:FindFirstAncestor("UnifiedLogging")
local Parent = UnifiedLogging.Parent
local Cryo = require(Parent.Cryo)
local DiscoveryEventErrorLogger = require(Parent.DiscoveryUtils).DiscoveryEventErrorLogger
local ContentType = require(UnifiedLogging.ContentType)
local itemActionEvent = require(UnifiedLogging.itemActionEvent)
local userEntryUtils = require(UnifiedLogging.userEntryUtils)

require(UnifiedLogging.SduiAnalyticsTypes)

local calculateRowPositionFields = require(UnifiedLogging.calculateRowPositionFields)
local FFlagEnableTopSongsSort = (require(Parent.SharedFlags)).FFlagEnableTopSongsSort

local function u37(a1, a2, a3, a4, a5, a6, a7, a8, a9, a10, a11, a12)
    -- Line: 19
    -- upvalues: DiscoveryEventErrorLogger (val)
    -- types: a2: number, a3: number, a4: string, a5: number, a7: number, a8: string, a9: string?, a10: string?
    -- types: a11: number?, a12: number?
    if a1 then
        return {
            collectionComponentType = a9,
            itemComponentType = a10,
            collectionId = a6,
            collectionPosition = a5,
            totalNumberOfItems = a7,
            contentType = a4,
            itemId = a1.id,
            itemPosition = a2,
            positionInRow = a11,
            rowNumber = a3,
            feedRowNumber = a12,
            positionInTopic = a2,
            actionType = a8,
        }
    end

    DiscoveryEventErrorLogger.reportError(
        "SendItemActionEventNilEntry",
        ("Entry at index %* was nil when sending item action event for collection %*"):format(a2, a6),
        {entryIndex = a2, collectionId = a6}
    )

    return {}
end

local function v1(a1, a2) -- Line: 62; upvalues: userEntryUtils (val); types: a2: string
    local v1 = userEntryUtils.extractFieldsFromUserEntry(a1)
    return {
        sourceCarousel = a2,
        presence = v1.presence,
        friendStatus = v1.friendStatus,
        presenceUniverseId = v1.presenceUniverseId,
    }
end

return {
    sendFromItemCollection = if not FFlagEnableTopSongsSort then
        nil
    else
        function(a1, a2, a3, a4, a5, a6, a7, a8, a9, a10, a11)
            -- Line: 186
            -- upvalues: DiscoveryEventErrorLogger (val), u37 (val), itemActionEvent (val)
            -- types: a4: number, a5: number, a7: number, a8: string, a9: number, a10: string, a11: string
            if a1 and a2 then
                itemActionEvent(a1, a6, a10, (u37(a3, a5, a4, a10, a7, a8, a9, a11)))
                return
            end

            DiscoveryEventErrorLogger.reportError(
                "SendItemActionEventNilServiceItemCollection",
                "Event Ingest or App Analytics was nil when trying to send an itemActionEvent for collection",
                {eventIngest = a1, appAnalytics = a2}
            )
        end,
    sendFromFriendsCarousel = function(a1, a2, a3, a4, a5, a6, a7, a8, a9, a10)
        -- Line: 73
        -- upvalues: DiscoveryEventErrorLogger (val), ContentType (val), u37 (val), userEntryUtils (val), Cryo (val)
        -- upvalues: itemActionEvent (val)
        -- types: a4: number, a6: number, a8: number, a9: string, a10: string
        if a1 and a2 then
            local User = ContentType.User
            local v1 = u37(a3, a4, 1, User, a6, a7, a8, a10)
            local v2 = userEntryUtils.extractFieldsFromUserEntry(a3)
            v2 = Cryo.Dictionary.union(
                v1,
                {
                    sourceCarousel = a9,
                    presence = v2.presence,
                    friendStatus = v2.friendStatus,
                    presenceUniverseId = v2.presenceUniverseId,
                }
            )

            itemActionEvent(a1, a5, User, v2)

            return
        end

        DiscoveryEventErrorLogger.reportError(
            "SendItemActionEventNilService",
            ("Event Ingest or App Analytics was nil when trying to send an itemActionEvent for collection %*"):format(a7),
            {eventIngest = a1, appAnalytics = a2, sortId = a7}
        )
    end,
    sendFromServerDrivenUi = function(a1, a2, a3, a4, a5, a6, a7, a8, a9, a10, a11, a12, a13, a14)
        -- Line: 119
        -- upvalues: DiscoveryEventErrorLogger (val), calculateRowPositionFields (val), u37 (val), Cryo (val)
        -- upvalues: AppStorageService (val), itemActionEvent (val)
        -- types: a3: number, a5: string, a7: string, a8: number, a9: number, a10: number, a11: number?, a12: string
        -- types: a13: table?, a14: number?
        if not a1 then
            DiscoveryEventErrorLogger.reportError(
                "SendItemActionEventFromSduiNilService",
                ("Event Ingest was nil when trying to send an itemActionEvent for collection %*"):format(a6),
                {eventIngest = a1, collectionId = a6}
            )
            return
        end

        local v1 = calculateRowPositionFields(a3, a8, a14)
        local v2 = Cryo.Dictionary.join(
            a4,
            a2,
            a13 or {},
            (u37(a2, a3, v1.rowInSort, a7, a9, a6, a10, a12, a4.collectionComponentType, a2.itemComponentType, v1.positionInRow, v1.rowOnPage))
        )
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

        itemActionEvent(a1, a5, a7, v2)
    end,
}