-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.GenericAbuseReporting.GenericAbuseReporting.BeduiV2.Components.Nodes.InExpChatSelectionNode
-- Decompile time: 40.54 ms

local GenericAbuseReporting = script:FindFirstAncestor("GenericAbuseReporting")
local Parent = GenericAbuseReporting.Parent
local Dash = require(Parent.Dash)
local FocusNavigationUtils = require(Parent.FocusNavigationUtils)
local Foundation = require(Parent.Foundation)
local React = require(Parent.React)
local FFlagAbuseReportImproveErrorEvents = require(GenericAbuseReporting.Flags.FFlagAbuseReportImproveErrorEvents)
local Button = Foundation.Button
local ButtonVariant = Foundation.Enums.ButtonVariant
local FocusNavigableSurfaceIdentifierEnum = FocusNavigationUtils.FocusNavigableSurfaceIdentifierEnum
local DialogSize = Foundation.Enums.DialogSize
local FillBehavior = Foundation.Enums.FillBehavior
local Icon = Foundation.Icon
local IconName = Foundation.Enums.IconName
local IconVariant = Foundation.Enums.IconVariant
local List = Foundation.List
local ListItemInputType = Foundation.Enums.ListItemInputType
local Radius = Foundation.Enums.Radius
local Sheet = Foundation.Sheet
local Skeleton = Foundation.Skeleton
local Text = Foundation.Text
local useTokens = Foundation.Hooks.useTokens
local View = Foundation.View
local useInExpCustomSubmit = require(GenericAbuseReporting.BeduiV2.Hooks.useInExpCustomSubmit)
local useInExpFocusNavigationRefs = require(GenericAbuseReporting.BeduiV2.Hooks.FocusNavigation.useInExpFocusNavigationRefs)
local AbuseReportAnalyticsContext = require(GenericAbuseReporting.BeduiV2.Analytics.AbuseReportAnalyticsContext)

require(GenericAbuseReporting.BeduiV2.Hooks.AbuseSheetFlow.AbuseSheetFlowTypes)

local analyticsService = require(GenericAbuseReporting.BeduiV2.Analytics.analyticsService)
local Footer = require(GenericAbuseReporting.BeduiV2.Components.Footer)
local InExpDropdownWithPopover = require(GenericAbuseReporting.BeduiV2.Components.InExpDropdownWithPopover)
local LayoutSlots = require(GenericAbuseReporting.BeduiV2.Components.LayoutSlots)
local scrollToItem = require(GenericAbuseReporting.BeduiV2.Utils.scrollToItem)
local TextWithTranslation = require(GenericAbuseReporting.BeduiV2.Utils.Translate.TextWithTranslation)

require(GenericAbuseReporting.BeduiV2.Utils.Translate.translate)

local useArTranslation = require(GenericAbuseReporting.BeduiV2.Utils.Translate.arTranslation).useArTranslation
local useGroupedListLoader = require(GenericAbuseReporting.BeduiV2.Loaders.useLoader).useGroupedListLoader
local formatErrorDetailForAnalytics = analyticsService.formatErrorDetailForAnalytics
local TelemetryEventType = analyticsService.TelemetryEventType
local useAbuseReportAnalytics = AbuseReportAnalyticsContext.useAbuseReportAnalytics
local useLayoutSlots = LayoutSlots.useLayoutSlots
local u127 = game:DefineFastFlag("FixChatSelectorDropdownPadding", false)

local function useScrollToSelected(a1, a2)
    -- Line: 50
    -- upvalues: React (val), scrollToItem (val)
    -- types: a1: string?, a2: table
    local v1 = {a1}
    React.useEffect(
        function() -- Line: 53; upvalues: a1 (val), a2 (val), scrollToItem (upval)
            if not a1 then
                return
            end

            local u4 = a2.current[a1]

            if not u4 then
                return
            end

            local v1 = u4:FindFirstAncestorWhichIsA("ScrollingFrame")

            if not v1 then
                return
            end

            local u9 = false
            local u10 = {current = v1.Parent}
            local u12 = {current = u4}

            local function performScroll() -- Line: 75; upvalues: u9 (ref), scrollToItem (upval), u10 (val), u12 (val)
                if u9 then
                    return
                end

                scrollToItem(u10, u12)
            end

            if not (0 < u4.AbsoluteSize.Y) then
                local u21 = nil
                u21 = (u4:GetPropertyChangedSignal("AbsoluteSize")):Connect(function()
                    -- Line: 87
                    -- upvalues: u4 (val), u21 (ref), u9 (ref), scrollToItem (upval), u10 (val), u12 (val)
                    if 0 < u4.AbsoluteSize.Y then
                        u21:Disconnect()

                        if u9 then
                            return
                        end

                        scrollToItem(u10, u12)
                    end
                end)

                task.delay(
                    2,
                    function() -- Line: 94; upvalues: u21 (ref)
                        if u21.Connected then
                            u21:Disconnect()
                        end
                    end
                )
            elseif not u9 then
                scrollToItem(u10, u12)
            end

            return function() -- Line: 101; upvalues: u9 (ref)
                u9 = true
            end
        end,
        v1
    )
end

local REPORT_MESSAGE_NOT_SHOWN_ITEM_ID = useInExpCustomSubmit.REPORT_MESSAGE_NOT_SHOWN_ITEM_ID

local function LoadingContent()
    -- Line: 141
    -- upvalues: useTokens (val), React (val), Sheet (val), View (val), Dash (val), Skeleton (val), Radius (val)
    local u1 = useTokens()
    return React.createElement(
        Sheet.Content,
        nil,
        {
            SkeletonContainer = React.createElement(
                View,
                {tag = "col gap-medium size-full-0 auto-y"},
                Dash.map(
                    table.create(5, true),
                    function(a1, a2)
                        -- Line: 148
                        -- upvalues: React (upval), Skeleton (upval), Radius (upval), u1 (val)
                        -- types: a1: boolean, a2: number
                        return React.createElement(
                            Skeleton,
                            {
                                key = tostring(a2),
                                radius = Radius.Medium,
                                Size = UDim2.new(1, 0, 0, u1.Size.Size_800),
                            }
                        )
                    end
                )
            ),
        }
    )
end

local function ErrorContent(a1)
    -- Line: 159
    -- upvalues: useArTranslation (val), React (val), Sheet (val), View (val), Text (val), Button (val)
    -- upvalues: ButtonVariant (val), FillBehavior (val)
    -- types: a1: table
    local translateIntoString = useArTranslation().translateIntoString
    local createElement = React.createElement
    local Content = Sheet.Content
    local v1 = {}
    local createElement_2 = React.createElement
    local v2 = {
        ErrorText = React.createElement(
            Text,
            {
                RichText = true,
                tag = "auto-xy text-body-medium text-wrap text-align-x-left",
                Text = translateIntoString(a1.errorText),
            }
        ),
    }
    local createElement_4 = React.createElement
    local v3 = {
        text = translateIntoString(a1.retryButtonText),
        variant = ButtonVariant.Standard,
        fillBehavior = FillBehavior.Fit,
    }
    local retry = a1.retry
        or function() -- Line: 179
        end
    v3.onActivated = retry
    v2.RetryButton = createElement_4(Button, v3)
    v1.ErrorContainer = createElement_2(
        View,
        {tag = "align-x-center align-y-center gap-medium size-full"},
        v2
    )

    return createElement(Content, nil, v1)
end

return React.memo(function(a1)
    -- Line: 189
    -- upvalues: React (val), useArTranslation (val), useAbuseReportAnalytics (val), useLayoutSlots (val)
    -- upvalues: useGroupedListLoader (val), scrollToItem (val), TelemetryEventType (val)
    -- upvalues: FFlagAbuseReportImproveErrorEvents (val), formatErrorDetailForAnalytics (val), Dash (val)
    -- upvalues: REPORT_MESSAGE_NOT_SHOWN_ITEM_ID (val), useInExpFocusNavigationRefs (val)
    -- upvalues: FocusNavigableSurfaceIdentifierEnum (val), LoadingContent (val), ErrorContent (val), Sheet (val)
    -- upvalues: View (val), TextWithTranslation (val), Text (val), u127 (val), InExpDropdownWithPopover (val)
    -- upvalues: List (val), Icon (val), IconName (val), IconVariant (val), ListItemInputType (val), Footer (val)
    -- upvalues: DialogSize (val), Button (val), ButtonVariant (val), FillBehavior (val)
    -- types: a1: table
    local id, v1, v2
    local u5, u6 = React.useState(a1.initialValue or nil)
    local u10 = React.useRef(nil)
    local u14, u15 = React.useState(nil)
    local v3, u20 = React.useState(true)
    local translateIntoString = useArTranslation().translateIntoString
    local u27 = React.useRef({})
    local u31 = React.useRef(false)
    local sendEvent = useAbuseReportAnalytics().sendEvent
    local u38 = React.useRef(false)
    local u42 = React.useRef(false)
    local u46 = React.useRef(nil)
    local u50 = React.useRef(false)
    local u54 = React.useRef(false)
    local Layout = useLayoutSlots().Layout
    local u60 = useGroupedListLoader(a1.items)
    local data = u60.data

    if not data then
        data = {}
    end

    local v4 = {u5}
    React.useEffect(
        function() -- Line: 53; upvalues: u5 (val), u27 (val), scrollToItem (upval)
            if not u5 then
                return
            end

            local u4 = u27.current[u5]

            if not u4 then
                return
            end

            local v1 = u4:FindFirstAncestorWhichIsA("ScrollingFrame")

            if not v1 then
                return
            end

            local u9 = false
            local u10 = {current = v1.Parent}
            local u12 = {current = u4}

            local function performScroll() -- Line: 75; upvalues: u9 (ref), scrollToItem (upval), u10 (val), u12 (val)
                if u9 then
                    return
                end

                scrollToItem(u10, u12)
            end

            if not (0 < u4.AbsoluteSize.Y) then
                local u21 = nil
                u21 = (u4:GetPropertyChangedSignal("AbsoluteSize")):Connect(function()
                    -- Line: 87
                    -- upvalues: u4 (val), u21 (ref), u9 (ref), scrollToItem (upval), u10 (val), u12 (val)
                    if 0 < u4.AbsoluteSize.Y then
                        u21:Disconnect()

                        if u9 then
                            return
                        end

                        scrollToItem(u10, u12)
                    end
                end)

                task.delay(
                    2,
                    function() -- Line: 94; upvalues: u21 (ref)
                        if u21.Connected then
                            u21:Disconnect()
                        end
                    end
                )
            elseif not u9 then
                scrollToItem(u10, u12)
            end

            return function() -- Line: 101; upvalues: u9 (ref)
                u9 = true
            end
        end,
        v4
    )

    local useEffect_2 = React.useEffect
    v4 = {u60.loading}

    useEffect_2(
        function() -- Line: 213; upvalues: u46 (val), u38 (val), u42 (val)
            local current = u46.current

            if not current then
                return
            end

            local ScrollingFrame = current:FindFirstChildWhichIsA("ScrollingFrame", true)

            if not ScrollingFrame then
                return
            end

            local function checkScrollbar() -- Line: 224; upvalues: u38 (upval), ScrollingFrame (val)
                u38.current = ScrollingFrame.AbsoluteWindowSize.Y
                    < ScrollingFrame.AbsoluteCanvasSize.Y
            end

            u38.current = ScrollingFrame.AbsoluteWindowSize.Y
                < ScrollingFrame.AbsoluteCanvasSize.Y
            local u27 = (ScrollingFrame:GetPropertyChangedSignal("AbsoluteCanvasSize")):Connect(checkScrollbar)
            local u35 = (ScrollingFrame:GetPropertyChangedSignal("AbsoluteWindowSize")):Connect(checkScrollbar)
            local u44 = (ScrollingFrame:GetPropertyChangedSignal("CanvasPosition")):Connect(function()
                -- Line: 228
                -- upvalues: ScrollingFrame (val), u42 (upval)
                if 0 < ScrollingFrame.CanvasPosition.Y then
                    u42.current = true
                end
            end)

            return function() -- Line: 241; upvalues: u27 (val), u35 (val), u44 (val)
                u27:Disconnect()
                u35:Disconnect()
                u44:Disconnect()
            end
        end,
        v4
    )

    local useEffect_3 = React.useEffect
    v4 = {u60.error, sendEvent}

    useEffect_3(
        function()
            -- Line: 248
            -- upvalues: u60 (val), u50 (val), sendEvent (val), TelemetryEventType (upval)
            -- upvalues: FFlagAbuseReportImproveErrorEvents (upval), formatErrorDetailForAnalytics (upval)
            if u60.error and not u50.current then
                u50.current = true
                sendEvent({
                    sub_event_type = TelemetryEventType.Error,
                    error_detail = if not FFlagAbuseReportImproveErrorEvents then
                        {error_message = "inExpChatSelection: load failed: " .. u60.error}
                    else
                        formatErrorDetailForAnalytics("inExpChatSelection: load failed", u60.error),
                })
            end
        end,
        v4
    )

    local v5 = #data > 1
    local v6 = {u14, u5, data}
    local u106 = React.useMemo(
        function() -- Line: 261; upvalues: u14 (val), u5 (val), data (val)
            if u14 then
                return u14
            end

            if u5 then
                for i, v in ipairs(data) do
                    for i2, i3 in ipairs(v.items) do
                        if i3.id == u5 then
                            return v.id
                        end
                    end
                end
            end

            return data[1] and data[1].id or nil
        end,
        v6
    )
    local useMemo_2 = React.useMemo
    local v7 = {data, u106, a1.reportMessageNotShownText}
    local u116 = useMemo_2(
        function()
            -- Line: 277
            -- upvalues: data (val), Dash (upval), u106 (val), a1 (val), REPORT_MESSAGE_NOT_SHOWN_ITEM_ID (upval)
            if #data == 0 then
                return {}
            end

            local v1 = Dash.find(
                data,
                function(a1) -- Line: 281; upvalues: u106 (upval)
                    return a1.id == u106
                end
            )
            local v2 = if not a1.reportMessageNotShownText
                or a1.reportMessageNotShownText == "" then
                {}
            else
                {{id = REPORT_MESSAGE_NOT_SHOWN_ITEM_ID, label = a1.reportMessageNotShownText}}
            local _ipairs = ipairs

            for i, v in _ipairs(
                v1 and v1.items or {}
            ) do
                table.insert(v2, v)
            end

            return v2
        end,
        v7
    )

    if not u116[#u116] then
        id = nil
    else
        id = u116[#u116].id

        if not id then
            id = nil
        end
    end

    local v8 = {id, u5}
    React.useEffect(
        function() -- Line: 302; upvalues: u5 (val), id (val), u27 (val), scrollToItem (upval), u46 (val)
            if u5 or not id then
                return
            end

            local u5_2 = u27.current[id]

            if not u5_2 then
                return
            end

            local u6 = false

            local function performScroll()
                -- Line: 317
                -- upvalues: u6 (ref), scrollToItem (upval), u46 (upval), u5_2 (val)
                if u6 then
                    return
                end

                scrollToItem(
                    u46,
                    {current = u5_2}
                )
            end

            if not (0 < u5_2.AbsoluteSize.Y) then
                local u15 = nil
                u15 = (u5_2:GetPropertyChangedSignal("AbsoluteSize")):Connect(function()
                    -- Line: 328
                    -- upvalues: u5_2 (val), u15 (ref), u6 (ref), scrollToItem (upval), u46 (upval)
                    if 0 < u5_2.AbsoluteSize.Y then
                        u15:Disconnect()

                        if u6 then
                            return
                        end

                        scrollToItem(
                            u46,
                            {current = u5_2}
                        )
                    end
                end)

                task.delay(
                    2,
                    function() -- Line: 336; upvalues: u15 (ref)
                        if u15.Connected then
                            u15:Disconnect()
                        end
                    end
                )
            elseif not u6 then
                scrollToItem(
                    u46,
                    {current = u5_2}
                )
            end

            return function() -- Line: 343; upvalues: u6 (ref)
                u6 = true
            end
        end,
        v8
    )

    local useEffect_5 = React.useEffect
    v8 = {u60.loading, u60.error, u116, sendEvent}

    useEffect_5(
        function()
            -- Line: 348
            -- upvalues: u60 (val), u116 (val), u54 (val), sendEvent (val), TelemetryEventType (upval)
            if not u60.loading and not u60.error and #u116 == 0 and not u54.current then
                u54.current = true
                sendEvent({sub_event_type = TelemetryEventType.EmptyState})
            end
        end,
        v8
    )

    local u172 = React.useCallback(
        function() -- Line: 362; upvalues: u31 (val), u20 (val)
            u31.current = true
            u20(false)
        end,
        {}
    )
    local v9 = React.useCallback(
        function() -- Line: 367; upvalues: u20 (val)
            u20(false)
        end,
        {}
    )
    v8, v1 = React.useState(false)
    local v10 = useInExpFocusNavigationRefs(FocusNavigableSurfaceIdentifierEnum.CentralOverlay, v9, not v8)
    local v11 = {data}
    local v12 = React.useMemo(
        function() -- Line: 382; upvalues: Dash (upval), data (val)
            return Dash.map(
                data,
                function(a1) -- Line: 383; types: a1: table
                    return {id = a1.id, text = a1.label}
                end
            )
        end,
        v11
    )
    local v13 = {u172}
    local v14 = React.useCallback(
        function()
            -- Line: 388
            -- upvalues: u6 (val), REPORT_MESSAGE_NOT_SHOWN_ITEM_ID (upval), u10 (val), a1 (val), u172 (val)
            u6(REPORT_MESSAGE_NOT_SHOWN_ITEM_ID)

            u10.current = {id = REPORT_MESSAGE_NOT_SHOWN_ITEM_ID, label = a1.reportMessageNotShownText}
            u172()
        end,
        v13
    )

    if u60.loading then
        v11 = React.createElement(LoadingContent)
    elseif u60.error then
        v11 = React.createElement(
            ErrorContent,
            {
                retry = u60.retry,
                errorText = a1.errorText,
                retryButtonText = a1.retryButtonText,
            }
        )
    elseif #u116 ~= 0 then
        local createElement_6 = React.createElement
        local Content_2 = Sheet.Content
        v2 = {
            ChannelDropdown = if not u127 then
                if not v5 then
                    nil
                else
                    React.createElement(
                        InExpDropdownWithPopover,
                        {
                            LayoutOrder = 1,
                            value = u106,
                            items = v12,
                            onOpenChange = v1,
                            onItemChanged = function(a1)
                                -- Line: 461
                                -- upvalues: u106 (val), u6 (val), u15 (val), sendEvent (val)
                                -- upvalues: TelemetryEventType (upval), data (val)
                                local v1 = tostring(a1)
                                u6(nil)
                                u15(v1)

                                sendEvent({
                                    sub_event_type = TelemetryEventType.TextChannelSwitch,
                                    text_channel_switch_detail = {
                                        previous_channel_name = u106 or "",
                                        new_channel_name = v1,
                                        channel_count = #data,
                                    },
                                })
                            end,
                        }
                    )
            else
                if v5 then
                    React.createElement(
                        View,
                        {tag = "auto-xy padding-x-xlarge padding-top-xsmall", LayoutOrder = 1},
                        React.createElement(
                            InExpDropdownWithPopover,
                            {
                                LayoutOrder = 1,
                                value = u106,
                                items = v12,
                                onOpenChange = v1,
                                onItemChanged = function(a1)
                                    -- Line: 440
                                    -- upvalues: u106 (val), u6 (val), u15 (val), sendEvent (val)
                                    -- upvalues: TelemetryEventType (upval), data (val)
                                    local v1 = tostring(a1)
                                    u6(nil)
                                    u15(v1)

                                    sendEvent({
                                        sub_event_type = TelemetryEventType.TextChannelSwitch,
                                        text_channel_switch_detail = {
                                            previous_channel_name = u106 or "",
                                            new_channel_name = v1,
                                            channel_count = #data,
                                        },
                                    })
                                end,
                            }
                        )
                    )
                else
                    if not v5 then
                        nil
                    else
                        React.createElement(
                            InExpDropdownWithPopover,
                            {
                                LayoutOrder = 1,
                                value = u106,
                                items = v12,
                                onOpenChange = v1,
                                onItemChanged = function(a1)
                                    -- Line: 461
                                    -- upvalues: u106 (val), u6 (val), u15 (val), sendEvent (val)
                                    -- upvalues: TelemetryEventType (upval), data (val)
                                    local v1 = tostring(a1)
                                    u6(nil)
                                    u15(v1)

                                    sendEvent({
                                        sub_event_type = TelemetryEventType.TextChannelSwitch,
                                        text_channel_switch_detail = {
                                            previous_channel_name = u106 or "",
                                            new_channel_name = v1,
                                            channel_count = #data,
                                        },
                                    })
                                end,
                            }
                        ),
            ItemList = React.createElement(
                List.Root,
                {
                    LayoutOrder = 2,
                    hasDivider = {hasDivider = true, isInset = false},
                    isContained = {isContained = false, hasMargin = true},
                },
                {
                    Dash.map(
                        u116,
                        function(a1, a2)
                            -- Line: 488
                            -- upvalues: React (upval), Icon (upval), IconName (upval), IconVariant (upval)
                            -- upvalues: List (upval), translateIntoString (val), u6 (val), u10 (val), sendEvent (val)
                            -- upvalues: TelemetryEventType (upval), u116 (val), u38 (val), u42 (val)
                            -- upvalues: ListItemInputType (upval), u5 (val), u27 (val)
                            -- types: a2: number
                            local v1 = nil

                            if a1.meta and a1.meta.presetId and a1.meta.presetId ~= "" then
                                v1 = React.createElement(
                                    Icon,
                                    {
                                        name = IconName.LightningBolt,
                                        variant = IconVariant.Filled,
                                    }
                                )
                            end

                            return React.createElement(
                                List.Item,
                                {
                                    description = translateIntoString(a1.label),
                                    trailing = v1,
                                    onActivated = {
                                        onActivated = function()
                                            -- Line: 501
                                            -- upvalues: u6 (upval), a1 (val), u10 (upval), sendEvent (upval)
                                            -- upvalues: TelemetryEventType (upval), a2 (val), u116 (upval), u38 (upval)
                                            -- upvalues: u42 (upval)
                                            u6(a1.id)

                                            u10.current = a1
                                            sendEvent({
                                                sub_event_type = TelemetryEventType.SelectItem,
                                                select_item_detail = {
                                                    selected_index = a2,
                                                    selected_id = a1.id,
                                                    list_length = #u116,
                                                    has_scroll = u38.current,
                                                    did_scroll = u42.current,
                                                },
                                            })
                                        end,
                                        inputType = ListItemInputType.Radio,
                                        isChecked = u5 == a1.id,
                                    },
                                    LayoutOrder = a2,
                                    ref = function(a1_2) -- Line: 519; upvalues: u27 (upval), a1 (val)
                                        u27.current[a1.id] = a1_2
                                    end,
                                    key = a1.id,
                                }
                            )
                        end
                    ),
                }
            ),
        }
        local footerItems = a1.footerItems
            and React.createElement(
                Footer,
                {
                    additionalTag = "padding-top-medium",
                    layoutOrder = 3,
                    footerItems = a1.footerItems,
                }
            )
        v2.Footer = footerItems
        v11 = createElement_6(
            Content_2,
            {isContentFullBleed = true, ref = u46},
            v2
        )
    else
        v11 = React.createElement(
            Sheet.Content,
            nil,
            {
                Empty = React.createElement(
                    View,
                    {tag = "col align-x-center align-y-center gap-medium size-full"},
                    {
                        Empty = React.createElement(
                            TextWithTranslation,
                            {tag = "auto-xy", LayoutOrder = 1, input = a1.emptyText}
                        ),
                        ReportAMessageNotShown = React.createElement(
                            Text,
                            {
                                RichText = true,
                                tag = "auto-xy padding-small text-wrap text-align-x-center radius-medium",
                                LayoutOrder = 2,
                                Text = ("<u>%*</u>"):format((translateIntoString(a1.reportMessageNotShownText))),
                                onActivated = v14,
                            }
                        ),
                    }
                ),
            }
        )
    end

    local createElement_12 = React.createElement
    local Fragment = React.Fragment
    v2 = {}
    v2.Content = React.createElement(
        Layout,
        {}
    )
    local createElement_13 = React.createElement
    local Root_2 = Sheet.Root
    local v15 = {
        centerSheetHeight = 1,
        preferCenterSheet = true,
        ref = v10,
        isOpen = v3,
        size = DialogSize.Medium,
    }
    v15.snapPoints = {0.9}

    function v15.onClose() -- Line: 544; upvalues: u31 (val), a1 (val), u5 (val), u10 (val)
        if not u31.current then
            if a1.goBack then
                a1.goBack()
            end

            return
        end

        u31.current = false

        if not a1.onNext then
            return
        end

        a1.onNext(u5, u10.current)
    end

    local v16 = {
        SheetHeader = React.createElement(
            Sheet.Header,
            nil,
            {
                Title = React.createElement(
                    Text,
                    {
                        tag = "align-x-left auto-xy text-title-large text-truncate-end content-emphasis",
                        Text = translateIntoString(a1.title),
                    }
                ),
            }
        ),
        SheetContent = v11,
    }
    v16.SheetActions = if u60.loading or u60.error or u5 == nil then
        nil
    else
        if u5 ~= REPORT_MESSAGE_NOT_SHOWN_ITEM_ID then
            React.createElement(
                Sheet.Actions,
                nil,
                {
                    Button = React.createElement(
                        Button,
                        {
                            variant = ButtonVariant.Emphasis,
                            text = translateIntoString(a1.nextButtonText),
                            isLoading = a1.isSubmitting,
                            isDisabled = a1.isSubmitting,
                            fillBehavior = FillBehavior.Fill,
                            onActivated = u172,
                        }
                    ),
                }
            )
        else
            if not (#u116 > 0) then
                nil
            else
                React.createElement(
                    Sheet.Actions,
                    nil,
                    {
                        Button = React.createElement(
                            Button,
                            {
                                variant = ButtonVariant.Emphasis,
                                text = translateIntoString(a1.nextButtonText),
                                isLoading = a1.isSubmitting,
                                isDisabled = a1.isSubmitting,
                                fillBehavior = FillBehavior.Fill,
                                onActivated = u172,
                            }
                        ),
                    }
                )
    v2.ChatSelectionSheet = createElement_13(Root_2, v15, v16)

    return createElement_12(Fragment, nil, v2)
end)