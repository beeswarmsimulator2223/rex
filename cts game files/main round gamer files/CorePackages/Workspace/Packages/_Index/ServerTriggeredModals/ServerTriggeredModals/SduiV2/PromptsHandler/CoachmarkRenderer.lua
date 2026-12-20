-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.ServerTriggeredModals.ServerTriggeredModals.SduiV2.PromptsHandler.CoachmarkRenderer
-- Decompile time: 7.62 ms

local ServerTriggeredModals = script:FindFirstAncestor("ServerTriggeredModals")
local Parent = ServerTriggeredModals.Parent
local React = require(Parent.React)
local SduiSharedUtilities = require(Parent.SduiSharedUtilities)
local SharedFlags = require(Parent.SharedFlags)
local SduiFeatureEntryPoint = SduiSharedUtilities.SduiFeatureEntryPoint
local Logger = require(ServerTriggeredModals.Logger)
local reportPromptImpression = require(ServerTriggeredModals.reportPromptImpression)
local sendModalImpressionEvent = require(Parent.ServerTriggeredModalImpressions).sendModalImpressionEvent
local PromptStyle = require(ServerTriggeredModals.SduiV2.PromptStyle)
local usePromptEntries = require(ServerTriggeredModals.SduiV2.usePromptEntries)
local useModalSignalStore = require(ServerTriggeredModals.SignalStores.useModalSignalStore)
local FFlagPromptsActionEventLogging = require(ServerTriggeredModals.Flags.FFlagPromptsActionEventLogging)
local FFlagPromptsCoachmarkImpressionOnShow = SharedFlags.FFlagPromptsCoachmarkImpressionOnShow

return React.memo(function(a1)
    -- Line: 41
    -- upvalues: useModalSignalStore (val), React (val), usePromptEntries (val), PromptStyle (val)
    -- upvalues: FFlagPromptsCoachmarkImpressionOnShow (val), reportPromptImpression (val), Logger (val)
    -- upvalues: sendModalImpressionEvent (val), SduiFeatureEntryPoint (val), FFlagPromptsActionEventLogging (val)
    -- types: a1: table
    local createElement, identifier, v1, v2, v3
    local surfaceConfig = a1.surfaceConfig
    local hasShownKey = a1.hasShownKey
    local u4 = useModalSignalStore()
    local u8, u9 = React.useState(false)
    local v4 = {u8, hasShownKey, u4}

    React.useEffect(
        function() -- Line: 47; upvalues: u8 (val), u4 (val), hasShownKey (val), u9 (val)
            if not u8 and u4.tryClaimPrimaryHandler(hasShownKey) then
                u9(true)
            end

            return function() -- Line: 51; upvalues: u8 (upval), u4 (upval), hasShownKey (upval)
                if u8 then
                    u4.releasePrimaryHandler(hasShownKey)
                end
            end
        end,
        v4
    )

    local u22 = usePromptEntries(surfaceConfig.configKey, PromptStyle.Coachmark)

    if not FFlagPromptsCoachmarkImpressionOnShow then
        v3 = {u8, u22}
        local u30 = React.useMemo(
            function() -- Line: 61; upvalues: u8 (val), u22 (val)
                if not u8 then
                    return ""
                end

                local v1 = {}

                for i, j in u22 do
                    if j.identifier and j.title and j.config then
                        table.insert(v1, (("%*:%*"):format(j.identifier, j.title)))
                    end
                end

                return table.concat(v1, "|")
            end,
            v3
        )
        v1 = {u30}

        React.useEffect(
            function()
                -- Line: 76
                -- upvalues: u30 (val), u22 (val), reportPromptImpression (upval), Logger (upval)
                -- upvalues: sendModalImpressionEvent (upval)
                if u30 == "" then
                    return
                end

                for i, j in u22 do
                    if j.identifier and j.title and j.config then
                        (reportPromptImpression(j.title, j.identifier)):catch(function()
                            -- Line: 82
                            -- upvalues: Logger (upval)
                            Logger:warning("Failed to report coachmark prompt impression")
                        end)

                        sendModalImpressionEvent(j.identifier, j.title)
                    end
                end
            end,
            v1
        )
    end

    if not u8 then
        return nil
    end

    local v5 = {}
    v3 = nil
    v1 = nil

    for i, j in u22, v3, v1 do
        if j.config ~= nil and j.identifier ~= nil and j.title ~= nil then
            identifier = j.identifier
            createElement = React.createElement
            v2 = {
                shouldDisplayLoading = false,
                shouldDisplayError = false,
                configKey = surfaceConfig.configKey,
                identifier = j.identifier,
                appPage = surfaceConfig.appPage,
            }
            v2.additionalAnalyticsData = if not FFlagPromptsActionEventLogging then
                nil
            else
                {promptInstanceId = if not j.identifier then nil else j.identifier}
            v2.extraLocalProps = if not FFlagPromptsCoachmarkImpressionOnShow then
                nil
            else
                {
                    onShown = function()
                        -- Line: 113
                        -- upvalues: reportPromptImpression (upval), j (val), Logger (upval)
                        -- upvalues: sendModalImpressionEvent (upval)
                        (reportPromptImpression(j.title, j.identifier)):catch(function()
                            -- Line: 114
                            -- upvalues: Logger (upval)
                            Logger:warning("Failed to report coachmark prompt impression")
                        end)

                        sendModalImpressionEvent(j.identifier, j.title)
                    end,
                }
            v5[identifier] = (createElement(SduiFeatureEntryPoint, v2))
        end
    end

    return React.createElement(React.Fragment, nil, v5)
end)