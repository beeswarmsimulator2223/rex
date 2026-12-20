-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.ServerTriggeredModals.ServerTriggeredModals.PromptsContainer
-- Decompile time: 1.41 ms

local ServerTriggeredModals = script:FindFirstAncestor("ServerTriggeredModals")
local Parent = ServerTriggeredModals.Parent
local React = require(Parent.React)
local SduiFeatureEntryPoint = (require(Parent.SduiSharedUtilities)).SduiFeatureEntryPoint
local Logger = require(ServerTriggeredModals.Logger)
local reportPromptImpression = require(ServerTriggeredModals.reportPromptImpression)
local sendModalImpressionEvent = require(Parent.ServerTriggeredModalImpressions).sendModalImpressionEvent
local FFlagPromptsActionEventLogging = require(ServerTriggeredModals.Flags.FFlagPromptsActionEventLogging)

return React.memo(function(a1)
    -- Line: 44
    -- upvalues: React (val), reportPromptImpression (val), Logger (val), sendModalImpressionEvent (val)
    -- upvalues: SduiFeatureEntryPoint (val), FFlagPromptsActionEventLogging (val)
    -- types: a1: table
    local modalId = a1.modalId
    local modalType = a1.modalType
    local v1 = {modalId, modalType}

    React.useEffect(
        function()
            -- Line: 48
            -- upvalues: modalId (val), modalType (val), reportPromptImpression (upval), Logger (upval)
            -- upvalues: sendModalImpressionEvent (upval)
            if modalId and modalType then
                (reportPromptImpression(modalType, modalId)):catch(function() -- Line: 50; upvalues: Logger (upval)
                    Logger:warning("Failed to report prompt impression")
                end)

                sendModalImpressionEvent(modalId, modalType)
            end
        end,
        v1
    )

    return React.createElement(
        SduiFeatureEntryPoint,
        {
            shouldDisplayLoading = false,
            shouldDisplayError = false,
            configKey = a1.configKey,
            identifier = a1.modalId,
            appPage = a1.appPage,
            additionalAnalyticsData = if not FFlagPromptsActionEventLogging then nil else {promptInstanceId = modalId or nil},
        }
    )
end)