-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.SduiSharedContent.SduiSharedContent.Components.sendSduiFeedItemImpressions
-- Decompile time: 2.65 ms

local Parent = script:FindFirstAncestor("SduiSharedContent").Parent
local SduiCoreSystem = require(Parent.SduiCoreSystem)
local findAnalyticsField = SduiCoreSystem.findAnalyticsField
local SduiBuilder = SduiCoreSystem.SduiBuilder
local SduiErrorType = SduiCoreSystem.SduiErrors.SduiErrorType
local sendSduiFeedImpressions = (require(Parent.UnifiedLogging)).sendSduiFeedImpressions

return function(a1, a2, a3, a4)
    -- Line: 21
    -- upvalues: SduiErrorType (val), findAnalyticsField (val), SduiBuilder (val), sendSduiFeedImpressions (val)
    -- types: a2: table?, a3: table, a4: string
    local v1, v2
    local v3 = {}
    local v4 = {}
    local v5 = {}
    local v6 = nil
    local v7 = nil
    local v8, v9, v10 = a4, a2, a1

    for i, j in a3, v6, v7 do
        if not (j <= 0) then
            v1 = v9 and v9[j]

            if v1 ~= nil then
                v2 = findAnalyticsField("collectionId", v1.analyticsData)
                table.insert(v3, j)
                table.insert(v4, if v2 == nil then "" else tostring(v2))
                table.insert(v5, (tostring(findAnalyticsField("componentType", v1.analyticsData) or SduiBuilder.getComponentType(v1, v10) or "unknown")))
            else
                v10.dependencies.logger.reportError(
                    SduiErrorType.FailedToLogFeedImpressions,
                    {
                        name = "sendSduiFeedItemImpressions",
                        message = ("feed item index %* detected with no matching componentConfig"):format(j),
                    },
                    v10.appPage
                )
            end
        end
    end

    if #v3 > 0 then
        sendSduiFeedImpressions(v3, v4, v5, v8)
    end
end