-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.SocialServerDrivenUi.SocialServerDrivenUi.Impressions.SduiPlayerTileImpressionsHandler
-- Decompile time: 4.94 ms

local v1
local TelemetryService = game:GetService("TelemetryService")
local LocalizationService = game:GetService("LocalizationService")
local Parent = (script:FindFirstAncestor("SocialServerDrivenUi")).Parent
local SduiErrors = (require(Parent.SduiCoreSystem)).SduiErrors
local u25 = game:DefineFastInt("SduiPlayerTileImpressionsThrottlingHundredthsPercent", 10000)

return function(a1, a2, a3, a4, a5)
    -- Line: 18
    -- upvalues: SduiErrors (val), TelemetryService (val), u25 (val), LocalizationService (val)
    -- types: a2: table, a3: table, a5: number?
    if not a4 then
        a1.dependencies.logger.reportError(
            SduiErrors.SduiErrorType.FailedToLogPlayerTileImpressions,
            {name = "SduiPlayerTileImpressionsHandler", message = "Missing collectionAnalyticsData"},
            a1.appPage
        )
        return
    end

    if #a2 ~= 0 and #a3 ~= 0 then
        local playerId, v1, v2
        local v3 = {}
        local v4 = {}
        local v5 = {}
        local v6 = {}
        local itemsPerRow = a4.itemsPerRow
        local v7 = nil
        local v8 = nil
        local v9, v10 = a4, a3

        for i, j in a2, v7, v8 do
            v1 = v10[j]
            playerId = if not v1 then nil else v1.playerId

            if playerId ~= nil then
                table.insert(v3, j)
                table.insert(v4, playerId)
                table.insert(v5, v1.playerName or v1.name or v1.username or "")

                if typeof(v11) == "number" and typeof(itemsPerRow) == "number" and itemsPerRow > 0 then
                    v2 = math.ceil(j / itemsPerRow)
                    table.insert(v6, v11 + v2 - 1)
                end
            end
        end

        if #v4 == 0 then
            return
        end

        local userSearchSessionId = v9.userSearchSessionId
        local v12 = {
            eventContext = v9.eventContext or "playerSearch",
            standardizedFields = {
                Enum.TelemetryStandardizedField.AddSessionInfo,
                Enum.TelemetryStandardizedField.AddOsInfo,
            },
        }
        v1 = {
            tilePos = table.concat(v3, ","),
            playerId = table.concat(v4, ","),
            playerName = table.concat(v5, ","),
            userSearchSessionId = if userSearchSessionId == nil then nil else tostring(userSearchSessionId),
            sortId = if v9.collectionId == nil then nil else tostring(v9.collectionId),
            sortPosition = v9.collectionPosition,
        }
        local pageContext = v9.pageContext or v13.appPage
        v1.pageContext = pageContext
        v1.rowInSort = if not (#v6 > 0) then nil else table.concat(v6, ",")
        v1.locale = LocalizationService.RobloxLocaleId
        v12.customFields = v1

        TelemetryService:LogEvent(
            {
                eventName = "playerTileImpressions",
                description = "Fired when player tiles are visible in an SDUI collection",
                backends = {"EventIngest"},
                throttlingPercentage = u25,
                lastUpdated = {26, 7, 17},
            },
            v12
        )
    end
end