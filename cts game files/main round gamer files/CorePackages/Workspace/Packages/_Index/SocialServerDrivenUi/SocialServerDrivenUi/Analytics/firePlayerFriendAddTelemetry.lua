-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.SocialServerDrivenUi.SocialServerDrivenUi.Analytics.firePlayerFriendAddTelemetry
-- Decompile time: 4.12 ms

local HttpService = game:GetService("HttpService")
local TelemetryService = game:GetService("TelemetryService")
local LocalizationService = game:GetService("LocalizationService")
local Parent = (script:FindFirstAncestor("SocialServerDrivenUi")).Parent
local getActionTelemetryFieldValue = (require(Parent.SduiCoreSystem)).getActionTelemetryFieldValue
local u30 = game:DefineFastInt("SduiPlayerFriendAddThrottlingHundredthsPercent", 10000)

return function(a1, a2, a3)
    -- Line: 20
    -- upvalues: getActionTelemetryFieldValue (val), TelemetryService (val), u30 (val), HttpService (val)
    -- upvalues: LocalizationService (val)
    -- types: a1: string
    local v1 = getActionTelemetryFieldValue(nil, a2, "tilePos")
        or getActionTelemetryFieldValue(nil, a2, "itemPosition")
    local appPage = getActionTelemetryFieldValue(nil, a2, "pageContext")
        or (if not a3 then nil else a3.appPage)
    local v2 = getActionTelemetryFieldValue(nil, a2, "contentType") or "User"
    local v3 = getActionTelemetryFieldValue(nil, a2, "userSearchSessionId")
    local v4 = if v3 == nil then nil else tostring(v3)
    local v5 = getActionTelemetryFieldValue(nil, a2, "collectionId")
    local v6 = getActionTelemetryFieldValue(nil, a2, "collectionPosition")
    local v7 = if not a2 then
        nil
    else
        if not a2.getCollectionData then nil else a2.getCollectionData()
    local itemsPerRow = if not v7 then nil else v7.itemsPerRow
    local startRowNumber = if not v7 then nil else v7.startRowNumber
    local v8 = nil
    local v9 = nil
    local v10 = nil

    if typeof(v1) == "number"
        and v1 > 0
        and typeof(itemsPerRow) == "number"
        and itemsPerRow > 0 then
        v10 = math.ceil(v1 / itemsPerRow)
        v9 = (v1 - 1) % itemsPerRow + 1

        if typeof(startRowNumber) == "number" then
            v8 = startRowNumber + v10 - 1
        end
    end

    local v11 = getActionTelemetryFieldValue(nil, a2, "feedRowNumber") or v8
    local v12 = getActionTelemetryFieldValue(nil, a2, "positionInRow") or v9
    local v13 = getActionTelemetryFieldValue(nil, a2, "rowInSort") or v10

    TelemetryService:LogEvent(
        {
            eventName = "playerFriendAdd",
            description = "Fired when a player tile friend request is sent in an SDUI collection",
            backends = {"EventIngest"},
            throttlingPercentage = u30,
            lastUpdated = {26, 7, 17},
        },
        {
            eventContext = getActionTelemetryFieldValue(nil, a2, "eventContext") or "playerSearch",
            standardizedFields = {
                Enum.TelemetryStandardizedField.AddSessionInfo,
                Enum.TelemetryStandardizedField.AddOsInfo,
            },
            customFields = {
                actionType = "RequestFriendship",
                playerId = a1,
                contentType = v2,
                interactionUuid = HttpService:GenerateGUID(false),
                tilePos = v1,
                pageContext = appPage,
                userSearchSessionId = v4,
                feedRowNumber = v11,
                positionInRow = v12,
                rowInSort = v13,
                sortId = if v5 == nil then nil else tostring(v5),
                sortPosition = v6,
                locale = LocalizationService.RobloxLocaleId,
            },
        }
    )
end