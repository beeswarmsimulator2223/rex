-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.PromptsServerDrivenUi.PromptsServerDrivenUi.Impressions.SduiPromptImpressionsHandler
-- Decompile time: 3.30 ms

local Parent = script:FindFirstAncestor("PromptsServerDrivenUi").Parent
local SduiErrorType = require(Parent.SduiCoreSystem).SduiErrors.SduiErrorType
local ServerTriggeredModalImpressions = require(Parent.ServerTriggeredModalImpressions)
local postPromptImpression = ServerTriggeredModalImpressions.postPromptImpression
local sendModalImpressionEvent = ServerTriggeredModalImpressions.sendModalImpressionEvent
local u16 = {}

return function(a1, a2, a3, a4, a5)
    -- Line: 16
    -- upvalues: u16 (val), SduiErrorType (val), postPromptImpression (val), sendModalImpressionEvent (val)
    -- types: a2: table, a3: table, a5: number?
    local v1 = a3 or u16

    if #a2 ~= 0 and #v1 ~= 0 then
        local v2 = nil
        local v3 = nil

        for i, j in a2, v2, v3 do
            local u24 = v1[j]

            if not u24 then
                u24 = u16
            end

            if typeof(u24.promptType) ~= "string" then
                a1.dependencies.logger.reportError(
                    SduiErrorType.FailedToLogPromptImpressions,
                    {
                        name = "SduiPromptImpressionsHandler",
                        message = ("Missing promptType at index %*"):format(j),
                    },
                    a1.appPage
                )
            elseif typeof(u24.promptId) == "string" then
                (postPromptImpression(a1.dependencies.networking, u24.promptType, u24.promptId)):catch(function()
                    -- Line: 53
                    -- upvalues: a1 (val), SduiErrorType (upval), u24 (val)
                    a1.dependencies.logger.reportError(
                        SduiErrorType.FailedToLogPromptImpressions,
                        {
                            name = "SduiPromptImpressionsHandler",
                            message = ("Failed to POST prompt impression for %*"):format(u24.promptType),
                        },
                        a1.appPage
                    )
                end)

                sendModalImpressionEvent(u24.promptId, u24.promptType)
            else
                a1.dependencies.logger.reportError(
                    SduiErrorType.FailedToLogPromptImpressions,
                    {
                        name = "SduiPromptImpressionsHandler",
                        message = ("Missing promptId at index %*"):format(j),
                    },
                    a1.appPage
                )
            end
        end

        return
    end

    a1.dependencies.logger.reportError(
        SduiErrorType.FailedToLogPromptImpressions,
        {
            name = "SduiPromptImpressionsHandler",
            message = ("No entries to log: impressionIndexes=%*, itemAnalyticsDatas=%*"):format(#a2, #v1),
        },
        a1.appPage
    )
end