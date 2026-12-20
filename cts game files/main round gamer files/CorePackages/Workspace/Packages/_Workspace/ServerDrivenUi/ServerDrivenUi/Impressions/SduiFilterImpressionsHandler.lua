-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.ServerDrivenUi.ServerDrivenUi.Impressions.SduiFilterImpressionsHandler
-- Decompile time: 6.52 ms

local Parent = script:FindFirstAncestor("ServerDrivenUi").Parent
local filterImpressionsEvent = require(Parent.GameFilters).filterImpressionsEvent
local SduiErrors = require(Parent.SduiCoreSystem).SduiErrors

return function(a1, a2, a3, a4, a5)
    -- Line: 13
    -- upvalues: SduiErrors (val), filterImpressionsEvent (val)
    -- types: a2: table, a3: table, a5: number?
    if not a4 then
        a1.dependencies.logger.reportError(
            SduiErrors.SduiErrorType.FailedToLogFilterImpressions,
            {name = "SduiFilterImpressionsHandler", message = "Missing collectionAnalyticsData"},
            a1.appPage
        )
        return
    end

    if #a2 ~= 0 and #a3 ~= 0 then
        local v1
        local v2 = {}
        local v3 = {}
        local v4 = {}
        local v5 = {}
        local v6 = nil
        local v7 = nil
        local v8, v9, v10 = a1, a4, a3

        for i, j in a2, v6, v7 do
            v1 = v10[j]

            if not v1 then
                v8.dependencies.logger.reportError(
                    SduiErrors.SduiErrorType.FailedToLogFilterImpressions,
                    {
                        name = "SduiFilterImpressionsHandler",
                        message = ("Missing itemData at index %*"):format(j),
                    },
                    v8.appPage
                )
            else
                table.insert(v2, j)
                table.insert(v3, v1.filterId or v1.id)
                table.insert(v4, v1.selectedOptionId or "")
                table.insert(v5, v1.selectedOptionContextTag or "0")
            end
        end

        if #v3 == 0 then
            return
        end

        filterImpressionsEvent(
            v8.dependencies.eventIngest,
            v8.appPage,
            {
                absPositions = table.concat(v2, ","),
                filterIds = table.concat(v3, ","),
                selectedOptionIds = table.concat(v4, ","),
                selectedOptionContextTags = table.concat(v5, ","),
                gameSetTypeId = tostring(v9.collectionId),
                gameSetTargetId = v9.gameSetTargetId,
                sortPos = v9.collectionPosition,
            }
        )
    end
end