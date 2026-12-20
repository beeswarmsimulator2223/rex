-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.ServerDrivenUi.ServerDrivenUi.Impressions.SduiSocialLinksImpressionsHandler
-- Decompile time: 2.65 ms

local Parent = script:FindFirstAncestor("ServerDrivenUi").Parent
local sendSocialLinksImpressionsEvent = require(Parent.DiscoveryAnalytics).Events.sendSocialLinksImpressionsEvent
local SduiErrors = require(Parent.SduiCoreSystem).SduiErrors
local u15 = {}

return function(a1, a2, a3, a4, a5)
    -- Line: 15
    -- upvalues: SduiErrors (val), u15 (val), sendSocialLinksImpressionsEvent (val)
    -- types: a2: table, a3: table, a5: number?
    if not a4 then
        a1.dependencies.logger.reportError(
            SduiErrors.SduiErrorType.FailedToLogSocialLinksImpressions,
            {name = "SduiSocialLinksImpressionsHandler", message = "Missing collectionAnalyticsData"},
            a1.appPage
        )
        return
    end

    if #a2 ~= 0 then
        local v1 = a3 or u15

        if #v1 ~= 0 then
            local v2
            local v3 = {}
            v1 = {}
            local v4 = {}

            for i, j in a2 do
                v2 = a3[j]

                if v2 then
                    table.insert(v3, j)
                    table.insert(v1, v2.socialLinkUrl or "")
                    table.insert(v4, v2.socialLinkType or "")
                end
            end

            if #v3 == 0 then
                a1.dependencies.logger.reportError(
                    SduiErrors.SduiErrorType.FailedToLogSocialLinksImpressions,
                    {
                        name = "SduiSocialLinksImpressionsHandler",
                        message = "No valid items found for impression indexes",
                    },
                    a1.appPage
                )
                return
            end

            sendSocialLinksImpressionsEvent({
                item_positions = table.concat(v3, ","),
                social_link_urls = table.concat(v1, ","),
                social_link_types = table.concat(v4, ","),
                social_link_display_type = a4.socialLinkDisplayType,
                assignment_id = tonumber(a4.assignmentId),
                assignment_type = a4.assignmentType,
                page = a1.appPage,
            })

            return
        end
    end

    a1.dependencies.logger.reportError(
        SduiErrors.SduiErrorType.FailedToLogSocialLinksImpressions,
        {
            name = "SduiSocialLinksImpressionsHandler",
            message = ("No entries to log: impressionIndexes=%*, itemAnalyticsDatas=%*"):format(#a2, #(a3 or u15)),
        },
        a1.appPage
    )
end