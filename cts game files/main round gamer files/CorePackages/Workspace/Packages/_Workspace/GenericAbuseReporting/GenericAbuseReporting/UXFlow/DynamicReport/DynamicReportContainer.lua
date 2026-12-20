-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.GenericAbuseReporting.GenericAbuseReporting.UXFlow.DynamicReport.DynamicReportContainer
-- Decompile time: 5.84 ms

local GenericAbuseReporting = script:FindFirstAncestor("GenericAbuseReporting")
local Parent = GenericAbuseReporting.Parent
local React = require(Parent.React)
local LayerCollectorProvider = require(Parent.UIBlox).Core.Layout.LayerCollector.LayerCollectorProvider
local AbuseReportAnalyticsProvider = require(GenericAbuseReporting.Bedui.Provider.AbuseReportAnalyticsProvider)
local AbuseReportBeduiProvider = require(GenericAbuseReporting.Bedui.Provider.AbuseReportBeduiProvider)
local AbuseReportFormDataProvider = require(GenericAbuseReporting.Bedui.Provider.AbuseReportFormDataProvider)

require(GenericAbuseReporting.Bedui.Provider.AbuseReportBeduiTypes)
require(GenericAbuseReporting.BeduiV2.Hooks.AbuseSheetFlow.AbuseSheetFlowTypes)

local AbuseVector = require(GenericAbuseReporting.Enums.AbuseVector)
local DynamicReport = require(GenericAbuseReporting.UXFlow.DynamicReport.DynamicReport)
local DynamicReportV2Container = require(GenericAbuseReporting.UXFlow.DynamicReportV2.DynamicReportV2Container)
local SharedFlags = require(Parent.SharedFlags)
local FFlagAddThumbnailSelectorReport = SharedFlags.FFlagAddThumbnailSelectorReport
local FFlagEnableMomentsCommentReporting = SharedFlags.FFlagEnableMomentsCommentReporting
local FFlagEnableGroupAnnouncementReporting = SharedFlags.FFlagEnableGroupAnnouncementReporting
local FFlagAbuseReportAttributes = SharedFlags.FFlagAbuseReportAttributes

local function DynamicReportV2Adapter(a1) -- Line: 52; upvalues: React (val), DynamicReportV2Container (val)
    local targetId = a1.targetId
    local v1 = {targetId}
    local v2 = React.useMemo(
        function() -- Line: 54; upvalues: targetId (val)
            if targetId == nil then
                return nil
            end

            assert(type(targetId) == "string", "DynamicReportV2 requires a string targetId")

            return {targetId = targetId}
        end,
        v1
    )
    local createElement = React.createElement
    local v3 = {
        abuseVector = a1.abuseVector,
        attributes = if targetId == nil then a1.attributes else v2,
    }
    local analyticsTargetId = if targetId == nil then a1.analyticsTargetId else targetId
    v3.analyticsTargetId = analyticsTargetId
    v3.onClose = a1.onClose
    v3.onSubmit = a1.onSubmit
    v3.onCustomSubmit = a1.onCustomSubmit
    v3.clientActionHandlers = a1.clientActionHandlers
    v3.custom = a1.custom

    return createElement(DynamicReportV2Container, v3)
end

return React.memo(function(a1)
    -- Line: 76
    -- upvalues: FFlagAbuseReportAttributes (val), AbuseVector (val), FFlagEnableMomentsCommentReporting (val)
    -- upvalues: FFlagEnableGroupAnnouncementReporting (val), React (val), DynamicReportV2Adapter (val)
    -- upvalues: DynamicReportV2Container (val), LayerCollectorProvider (val), AbuseReportBeduiProvider (val)
    -- upvalues: AbuseReportFormDataProvider (val), FFlagAddThumbnailSelectorReport (val)
    -- upvalues: AbuseReportAnalyticsProvider (val), DynamicReport (val)
    if FFlagAbuseReportAttributes and a1.targetId ~= nil then
        if a1.attributes ~= nil or a1.analyticsTargetId ~= nil then
            error("targetId is mutually exclusive with attributes and analyticsTargetId")
        end
    end

    if a1.abuseVector ~= AbuseVector.UserProfile
        and a1.abuseVector ~= AbuseVector.MomentsFeed then
        if FFlagEnableMomentsCommentReporting and a1.abuseVector == AbuseVector.MomentComment then
            if FFlagAbuseReportAttributes then
                return React.createElement(DynamicReportV2Adapter, a1)
            end

            return React.createElement(
                DynamicReportV2Container,
                {
                    abuseVector = a1.abuseVector,
                    targetId = a1.targetId,
                    onClose = a1.onClose,
                    onSubmit = a1.onSubmit,
                    onCustomSubmit = a1.onCustomSubmit,
                    clientActionHandlers = a1.clientActionHandlers,
                    custom = a1.custom,
                }
            )
        end

        if a1.abuseVector ~= AbuseVector.GameTile then
            if FFlagEnableGroupAnnouncementReporting
                and a1.abuseVector == AbuseVector.GroupAnnouncement then
                if FFlagAbuseReportAttributes then
                    return React.createElement(DynamicReportV2Adapter, a1)
                end

                return React.createElement(
                    DynamicReportV2Container,
                    {
                        abuseVector = a1.abuseVector,
                        targetId = a1.targetId,
                        onClose = a1.onClose,
                        onSubmit = a1.onSubmit,
                        onCustomSubmit = a1.onCustomSubmit,
                        clientActionHandlers = a1.clientActionHandlers,
                        custom = a1.custom,
                    }
                )
            end

            if FFlagAbuseReportAttributes then
                assert(a1.targetId ~= nil, "attributes are only supported by the Dynamic Report V2 flow")
            end

            return React.createElement(
                LayerCollectorProvider,
                {},
                {
                    AbuseReportBeduiProvider = React.createElement(
                        AbuseReportBeduiProvider,
                        {abuseVector = a1.abuseVector},
                        {
                            AbuseReportFormDataProvider = React.createElement(
                                AbuseReportFormDataProvider,
                                {
                                    custom = if not FFlagAddThumbnailSelectorReport then nil else a1.custom,
                                },
                                {
                                    AbuseReportAnalyticsProvider = React.createElement(
                                        AbuseReportAnalyticsProvider,
                                        {abuseVector = a1.abuseVector},
                                        {
                                            DynamicReport = React.createElement(
                                                DynamicReport,
                                                {
                                                    abuseVector = a1.abuseVector,
                                                    targetId = a1.targetId,
                                                    onClose = a1.onClose,
                                                    onSubmit = a1.onSubmit,
                                                    custom = a1.custom,
                                                }
                                            ),
                                        }
                                    ),
                                }
                            ),
                        }
                    ),
                }
            )
        end
    end

    if FFlagAbuseReportAttributes then
        return React.createElement(DynamicReportV2Adapter, a1)
    end

    return React.createElement(
        DynamicReportV2Container,
        {
            abuseVector = a1.abuseVector,
            targetId = a1.targetId,
            onClose = a1.onClose,
            onSubmit = a1.onSubmit,
            onCustomSubmit = a1.onCustomSubmit,
            clientActionHandlers = a1.clientActionHandlers,
            custom = a1.custom,
        }
    )
end)