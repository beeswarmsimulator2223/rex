-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.SocialServerDrivenUi.SocialServerDrivenUi.Actions.TelemetryHandlers.SduiPlayerTileClickTelemetryHandler
-- Decompile time: 5.29 ms

local HttpService = game:GetService("HttpService")
local TelemetryService = game:GetService("TelemetryService")
local LocalizationService = game:GetService("LocalizationService")
local Parent = script:FindFirstAncestor("SocialServerDrivenUi").Parent
local getActionTelemetryFieldValue = (require(Parent.SduiCoreSystem)).getActionTelemetryFieldValue
local calculateRowPositionFields = require(Parent.UnifiedLogging).calculateRowPositionFields
local u34 = game:DefineFastInt("SduiPlayerTileClickThrottlingHundredthsPercent", 10000)

return function(a1, a2, a3)
    -- Line: 22
    -- upvalues: getActionTelemetryFieldValue (val), calculateRowPositionFields (val), TelemetryService (val), u34 (val)
    -- upvalues: HttpService (val), LocalizationService (val)
    local v1 = getActionTelemetryFieldValue(a1, a2, "profileType")

    if v1 ~= nil and v1 ~= "User" then
        return
    end

    local v2 = getActionTelemetryFieldValue(a1, a2, "playerId")

    if v2 == nil then
        return
    end

    local v3 = getActionTelemetryFieldValue(a1, a2, "tilePos")
        or getActionTelemetryFieldValue(a1, a2, "itemPosition")
    local v4 = getActionTelemetryFieldValue(a1, a2, "userSearchSessionId")
    local v5 = if v4 == nil then nil else tostring(v4)
    local v6 = getActionTelemetryFieldValue(a1, a2, "collectionId")
    local v7 = getActionTelemetryFieldValue(a1, a2, "collectionPosition")
    local v8 = if not a2 then
        nil
    else
        if not a2.getCollectionData then nil else a2.getCollectionData()
    local v9 = calculateRowPositionFields(v3, if not v8 then nil else v8.itemsPerRow, if not v8 then nil else v8.startRowNumber)
    local rowOnPage = getActionTelemetryFieldValue(a1, a2, "feedRowNumber")
        or (if v9.rowOnPage == -1 then nil else v9.rowOnPage)
    local positionInRow = getActionTelemetryFieldValue(a1, a2, "positionInRow")
        or (if v9.positionInRow == -1 then nil else v9.positionInRow)
    local rowInSort = getActionTelemetryFieldValue(a1, a2, "rowInSort")
        or (if v9.rowInSort == -1 then nil else v9.rowInSort)
    local v10 = {
        eventContext = getActionTelemetryFieldValue(a1, a2, "eventContext") or "playerSearch",
        standardizedFields = {
            Enum.TelemetryStandardizedField.AddSessionInfo,
            Enum.TelemetryStandardizedField.AddOsInfo,
        },
    }
    local v11 = {
        actionType = "OpenProfile",
        playerId = v2,
        tilePos = v3,
        contentType = getActionTelemetryFieldValue(a1, a2, "contentType") or "User",
    }
    local appPage = getActionTelemetryFieldValue(a1, a2, "pageContext") or a3.appPage
    v11.pageContext = appPage
    v11.interactionUuid = HttpService:GenerateGUID(false)
    v11.locale = LocalizationService.RobloxLocaleId
    v11.userSearchSessionId = v5
    v11.feedRowNumber = rowOnPage
    v11.positionInRow = positionInRow
    v11.rowInSort = rowInSort
    v11.sortId = if v6 == nil then nil else tostring(v6)
    v11.sortPosition = v7
    v10.customFields = v11

    TelemetryService:LogEvent(
        {
            eventName = "playerTileClick",
            description = "Fired when a player tile is clicked in an SDUI collection",
            backends = {"EventIngest"},
            throttlingPercentage = u34,
            lastUpdated = {26, 7, 17},
        },
        v10
    )
end