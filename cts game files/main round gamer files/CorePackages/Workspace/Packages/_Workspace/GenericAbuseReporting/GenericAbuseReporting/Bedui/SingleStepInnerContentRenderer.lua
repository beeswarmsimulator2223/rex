-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.GenericAbuseReporting.GenericAbuseReporting.Bedui.SingleStepInnerContentRenderer
-- Decompile time: 7.29 ms

local GenericAbuseReporting = script:FindFirstAncestor("GenericAbuseReporting")
local Parent = GenericAbuseReporting.Parent
local Foundation = require(Parent.Foundation)
local React = require(Parent.React)
local View = Foundation.View
local AbuseReportBeduiTypes = require(GenericAbuseReporting.Bedui.Provider.AbuseReportBeduiTypes)
local BeduiAnalytics = require(GenericAbuseReporting.Bedui.Utils.BeduiAnalytics)
local ComponentType = AbuseReportBeduiTypes.ComponentType
local Dropdown = require(GenericAbuseReporting.Bedui.Components.Dropdown)
local FreeComment = require(GenericAbuseReporting.Bedui.Components.FreeComment)
local Paragraph = require(GenericAbuseReporting.Bedui.Components.Paragraph)
local Selector = require(GenericAbuseReporting.Bedui.Components.Selector)
local sendAnalyticsEvent = BeduiAnalytics.sendAnalyticsEvent
local TelemetryEventType = BeduiAnalytics.TelemetryEventType
local useAnalyticsContext = require(GenericAbuseReporting.Bedui.Provider.useAnalyticsContext)
local WebViewLink = require(GenericAbuseReporting.Bedui.Components.WebViewLink)
local FFlagAddThumbnailSelectorReport = (require(Parent.SharedFlags)).FFlagAddThumbnailSelectorReport

return React.memo(function(a1)
    -- Line: 30
    -- upvalues: useAnalyticsContext (val), React (val), ComponentType (val), Dropdown (val), FreeComment (val)
    -- upvalues: Paragraph (val), WebViewLink (val), FFlagAddThumbnailSelectorReport (val), Selector (val)
    -- upvalues: sendAnalyticsEvent (val), TelemetryEventType (val), View (val)
    -- types: a1: table
    local u2 = useAnalyticsContext()
    return React.createElement(
        View,
        {tag = "size-full-0 auto-y col gap-xxlarge"},
        (React.useMemo(
            function()
                -- Line: 33
                -- upvalues: a1 (val), ComponentType (upval), React (upval), Dropdown (upval), FreeComment (upval)
                -- upvalues: Paragraph (upval), WebViewLink (upval), FFlagAddThumbnailSelectorReport (upval)
                -- upvalues: Selector (upval), u2 (val), sendAnalyticsEvent (upval), TelemetryEventType (upval)
                local createElement, createElement_2, createElement_5, v1, v2, v3

                if a1.contentConfig == nil then
                    return {}
                end

                local v4 = {}

                if a1.contentConfig.type ~= "configurableComponentList" then
                    return {}
                end

                for i, v in ipairs(a1.contentConfig.configurableComponentList.components) do
                    if v.componentType == ComponentType.Dropdown then
                        v2 = ("%*%*"):format(v.componentType, i)
                        createElement = React.createElement
                        v3 = {component = v}
                        v1 = false

                        if v.formDataKey ~= nil then
                            v1 = table.find(a1.formDataKeysWithError, v.formDataKey) ~= nil
                        end

                        v3.isErrorState = v1
                        v3.layoutOrder = i
                        v4[v2] = (createElement(Dropdown, v3))
                    elseif v.componentType == ComponentType.FreeComment then
                        v2 = ("%*%*"):format(v.componentType, i)
                        createElement_2 = React.createElement
                        v3 = {component = v}
                        v1 = false

                        if v.formDataKey ~= nil then
                            v1 = table.find(a1.formDataKeysWithError, v.formDataKey) ~= nil
                        end

                        v3.isErrorState = v1
                        v3.layoutOrder = i
                        v4[v2] = (createElement_2(FreeComment, v3))
                    elseif v.componentType == ComponentType.Paragraph then
                        v2 = ("%*%*"):format(v.componentType, i)
                        v4[v2] = (React.createElement(
                            Paragraph,
                            {component = v, layoutOrder = i}
                        ))
                    elseif v.componentType == ComponentType.WebViewLink then
                        v2 = ("%*%*"):format(v.componentType, i)
                        v4[v2] = (React.createElement(
                            WebViewLink,
                            {component = v, layoutOrder = i}
                        ))
                    elseif not FFlagAddThumbnailSelectorReport
                        or v.componentType ~= ComponentType.Selector then
                        sendAnalyticsEvent({
                            eventType = TelemetryEventType.Error,
                            context = u2,
                            meta = {
                                error = ("SingleStepInnerContentRenderer - Unsupported component type: %*"):format(v.componentType),
                            },
                        })
                    else
                        v2 = ("%*%*"):format(v.componentType, i)
                        createElement_5 = React.createElement
                        v3 = {abuseVector = u2.abuseVector, component = v}
                        v1 = false

                        if v.formDataKey ~= nil then
                            v1 = table.find(a1.formDataKeysWithError, v.formDataKey) ~= nil
                        end

                        v3.isErrorState = v1
                        v3.layoutOrder = i
                        v4[v2] = (createElement_5(Selector, v3))
                    end
                end

                return v4
            end,
            {a1.contentConfig, a1.formDataKeysWithError, sendAnalyticsEvent, u2}
        ))
    )
end)