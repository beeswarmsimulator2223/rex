-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.GenericAbuseReporting.GenericAbuseReporting.BeduiV2.Hooks.AbuseSheetFlow.ContentNode
-- Decompile time: 13.01 ms

local GenericAbuseReporting = script:FindFirstAncestor("GenericAbuseReporting")
local Parent = GenericAbuseReporting.Parent
local Dash = require(Parent.Dash)
local React = require(Parent.React)
local AbuseReportAnalyticsContext = require(GenericAbuseReporting.BeduiV2.Analytics.AbuseReportAnalyticsContext)
local analyticsService = require(GenericAbuseReporting.BeduiV2.Analytics.analyticsService)

require(script.Parent.AbuseSheetFlowTypes)

local CommentNode = require(GenericAbuseReporting.BeduiV2.Components.Nodes.CommentNode)
local ConfirmationNode = require(GenericAbuseReporting.BeduiV2.Components.Nodes.ConfirmationNode)
local ListNodeV2 = require(GenericAbuseReporting.BeduiV2.Components.Nodes.ListNodeV2)
local ParagraphNode = require(GenericAbuseReporting.BeduiV2.Components.Nodes.ParagraphNode)
local ReviewNode = require(GenericAbuseReporting.BeduiV2.Components.Nodes.ReviewNode)
local TabListNode = require(GenericAbuseReporting.BeduiV2.Components.Nodes.TabListNode)
local TelemetryEventType = analyticsService.TelemetryEventType
local useAbuseReportAnalytics = AbuseReportAnalyticsContext.useAbuseReportAnalytics
local FFlagSupportSubmissionOnAllReportNodes = require(Parent.SharedFlags).FFlagSupportSubmissionOnAllReportNodes
local FFlagAbuseReportInExpPlayerListV3 = require(Parent.SharedFlags).FFlagAbuseReportInExpPlayerListV3
local FFlagAbuseReportImproveErrorEvents = require(GenericAbuseReporting.Flags.FFlagAbuseReportImproveErrorEvents)
local FFlagAbuseReportListTabsV6 = require(GenericAbuseReporting.Flags.FFlagAbuseReportListTabsV6)

return React.memo(function(a1)
    -- Line: 46
    -- upvalues: useAbuseReportAnalytics (val), React (val), ListNodeV2 (val), Dash (val)
    -- upvalues: FFlagAbuseReportListTabsV6 (val), TabListNode (val), CommentNode (val), ConfirmationNode (val)
    -- upvalues: FFlagSupportSubmissionOnAllReportNodes (val), ParagraphNode (val), ReviewNode (val)
    -- upvalues: GenericAbuseReporting (val), FFlagAbuseReportInExpPlayerListV3 (val), TelemetryEventType (val)
    -- upvalues: FFlagAbuseReportImproveErrorEvents (val)
    -- types: a1: table
    local v1, v2, v3
    local sendEvent = useAbuseReportAnalytics().sendEvent

    if a1.node.type == "list" then
        v1 = if not a1.store then nil else a1.store[a1.node.storeAs]
        return React.createElement(
            ListNodeV2,
            Dash.join(
                a1.node,
                {
                    initialValue = if type(v1) ~= "table" then nil else v1.id,
                    isSubmitting = a1.isSubmitting,
                    onNext = function(a1_2, a2) -- Line: 57; upvalues: a1 (val); types: a1_2: string
                        if a1.onNext then
                            a1.onNext({
                                store = if not a1.node.storeAs then
                                    {}
                                else
                                    {[a1.node.storeAs] = a2},
                            })
                        end
                    end,
                }
            )
        )
    end

    if FFlagAbuseReportListTabsV6 and a1.node.type == "tabList" then
        v1 = if not a1.store then nil else a1.store[a1.node.storeAs]
        return React.createElement(
            TabListNode,
            Dash.join(
                a1.node,
                {
                    initialValue = if type(v1) ~= "table" then nil else v1.id,
                    isSubmitting = a1.isSubmitting,
                    onNext = function(a1_2, a2) -- Line: 76; upvalues: a1 (val); types: a1_2: string
                        if a1.onNext then
                            a1.onNext({
                                store = if not a1.node.storeAs then
                                    {}
                                else
                                    {[a1.node.storeAs] = a2},
                            })
                        end
                    end,
                }
            )
        )
    end

    if a1.node.type == "comment" then
        return React.createElement(
            CommentNode,
            Dash.join(
                a1.node,
                {
                    initialValue = if not a1.store then nil else a1.store[a1.node.storeAs],
                    isSubmitting = a1.isSubmitting,
                    onNext = function(a1_2) -- Line: 94; upvalues: a1 (val); types: a1_2: string
                        if a1.onNext then
                            a1.onNext({
                                store = if not a1.node.storeAs then
                                    {}
                                else
                                    {[a1.node.storeAs] = a1_2},
                            })
                        end
                    end,
                }
            )
        )
    end

    if a1.node.type == "confirmation" then
        local createElement_4 = React.createElement
        local join_4 = Dash.join
        local node_4 = a1.node
        v3 = {
            isSubmitting = if not FFlagSupportSubmissionOnAllReportNodes then nil else a1.isSubmitting,
        }
        v3.onNext = a1.onNext
            and function() -- Line: 108; upvalues: a1 (val)
                a1.onNext({})
            end
            or nil

        return createElement_4(ConfirmationNode, join_4(node_4, v3))
    end

    if a1.node.type == "paragraph" then
        local createElement_5 = React.createElement
        local join_5 = Dash.join
        local node_5 = a1.node
        v3 = {
            isSubmitting = if not FFlagSupportSubmissionOnAllReportNodes then nil else a1.isSubmitting,
        }
        v3.onNext = a1.onNext
            and function() -- Line: 118; upvalues: a1 (val)
                a1.onNext({})
            end
            or nil

        return createElement_5(ParagraphNode, join_5(node_5, v3))
    end

    if a1.node.type == "review" then
        local createElement_6 = React.createElement
        local join_6 = Dash.join
        local node_6 = a1.node
        v3 = {
            isSubmitting = if not FFlagSupportSubmissionOnAllReportNodes then nil else a1.isSubmitting,
        }
        v3.onNext = a1.onNext
            and function() -- Line: 128; upvalues: a1 (val)
                a1.onNext({})
            end
            or nil

        return createElement_6(ReviewNode, join_6(node_6, v3))
    end

    if a1.node.type == "inExpChatSelection" then
        local InExpChatSelectionNode = require(GenericAbuseReporting.BeduiV2.Components.Nodes.InExpChatSelectionNode)
        v2 = if not a1.store then nil else a1.store[a1.node.storeAs]

        return React.createElement(
            InExpChatSelectionNode,
            Dash.join(
                a1.node,
                {
                    initialValue = if type(v2) ~= "table" then nil else v2.id,
                    isSubmitting = a1.isSubmitting,
                    goBack = a1.goBack,
                    onNext = function(a1_2, a2) -- Line: 143; upvalues: a1 (val); types: a1_2: string?
                        if a1.onNext then
                            a1.onNext({
                                store = if not a1.node.storeAs then
                                    {}
                                else
                                    {[a1.node.storeAs] = a2},
                            })
                        end
                    end,
                }
            )
        )
    end

    if a1.node.type == "inExpConfirmation" then
        local InExpConfirmationNode = require(GenericAbuseReporting.BeduiV2.Components.Nodes.InExpConfirmationNode)
        local createElement_8 = React.createElement
        local join_8 = Dash.join
        local node_8 = a1.node
        local v4 = {isSubmitting = a1.isSubmitting}
        v4.onNext = a1.onNext
            and function(a1_2) -- Line: 160; upvalues: a1 (val); types: a1_2: table
                local v1
                local onNext = a1.onNext
                local v2 = {}

                if not a1.node.storeAs then
                    v1 = {}
                else
                    v1 = {}
                    v1[a1.node.storeAs.didBlockUser] = a1_2.didBlockUser
                    v1[a1.node.storeAs.didMuteUser] = a1_2.didMuteUser
                end

                v2.store = v1
                onNext(v2)
            end
            or nil

        return createElement_8(InExpConfirmationNode, join_8(node_8, v4))
    end

    if a1.node.type == "inExpSceneSelection" then
        return React.createElement(
            require(GenericAbuseReporting.BeduiV2.Components.Nodes.InExpSceneSelectionNode),
            Dash.join(
                a1.node,
                {
                    onNext = if not a1.onNext then
                        nil
                    else
                        function() -- Line: 178; upvalues: a1 (val)
                            a1.onNext({})
                        end,
                    onFailure = a1.onFailure,
                    goBack = a1.goBack,
                    onExternalSubmit = a1.onExternalSubmit,
                }
            )
        )
    end

    if FFlagAbuseReportInExpPlayerListV3 and a1.node.type == "inExpUserSelection" then
        local InExpUserSelectionNode = require(GenericAbuseReporting.BeduiV2.Components.Nodes.InExpUserSelectionNode)
        v2 = if not a1.store then nil else a1.store[a1.node.storeAs]

        return React.createElement(
            InExpUserSelectionNode,
            Dash.join(
                a1.node,
                {
                    initialValue = if type(v2) ~= "table" then nil else v2.id,
                    isSubmitting = a1.isSubmitting,
                    onNext = if not a1.onNext then
                        nil
                    else
                        function(a1_2, a2) -- Line: 197; upvalues: a1 (val); types: a1_2: string?
                            if a1.onNext then
                                a1.onNext({
                                    store = if not a1.node.storeAs then
                                        {}
                                    else
                                        {[a1.node.storeAs] = a2},
                                })
                            end
                        end,
                    goBack = a1.goBack,
                }
            )
        )
    end

    sendEvent({
        sub_event_type = TelemetryEventType.Error,
        error_detail = if not FFlagAbuseReportImproveErrorEvents then
            {error_message = ("Unknown node type: %*"):format(a1.node.type)}
        else
            {
                error_message = "Unknown node type",
                error_metadata = {node_type = tostring(a1.node.type)},
            },
    })

    return React.createElement(React.Fragment)
end)