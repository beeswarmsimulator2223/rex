-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.GenericAbuseReporting.GenericAbuseReporting.BeduiV2.Components.Nodes.ListNodeV2
-- Decompile time: 28.12 ms

local GenericAbuseReporting = script:FindFirstAncestor("GenericAbuseReporting")
local Parent = GenericAbuseReporting.Parent
local Dash = require(Parent.Dash)
local FocusBehaviors = require(Parent.FocusBehaviors)
local Foundation = require(Parent.Foundation)
local React = require(Parent.React)
local ReactFocusNavigation = require(Parent.ReactFocusNavigation)
local Button = Foundation.Button
local ButtonVariant = Foundation.Enums.ButtonVariant
local Empty = Foundation.Empty
local FillBehavior = Foundation.Enums.FillBehavior
local IconName = Foundation.Enums.IconName
local List = Foundation.List
local ListItemInputType = Foundation.Enums.ListItemInputType
local Skeleton = Foundation.Skeleton
local Radius = Foundation.Enums.Radius
local useTokens = Foundation.Hooks.useTokens
local View = Foundation.View
local AbuseReportAnalyticsContext = require(GenericAbuseReporting.BeduiV2.Analytics.AbuseReportAnalyticsContext)

require(GenericAbuseReporting.BeduiV2.Hooks.AbuseSheetFlow.AbuseSheetFlowTypes)

local analyticsService = require(GenericAbuseReporting.BeduiV2.Analytics.analyticsService)
local Eyebrow = require(GenericAbuseReporting.BeduiV2.Components.Eyebrow)
local Footer = require(GenericAbuseReporting.BeduiV2.Components.Footer)
local LayoutSlots = require(GenericAbuseReporting.BeduiV2.Components.LayoutSlots)
local scrollToItem = require(GenericAbuseReporting.BeduiV2.Utils.scrollToItem)
local TextWithTranslation = require(GenericAbuseReporting.BeduiV2.Utils.Translate.TextWithTranslation)

require(GenericAbuseReporting.BeduiV2.Utils.Translate.translate)

local useArTranslation = require(GenericAbuseReporting.BeduiV2.Utils.Translate.arTranslation).useArTranslation
local useListLoader = require(GenericAbuseReporting.BeduiV2.Loaders.useLoader).useListLoader
local formatErrorDetailForAnalytics = analyticsService.formatErrorDetailForAnalytics
local TelemetryEventType = analyticsService.TelemetryEventType
local useAbuseReportAnalytics = AbuseReportAnalyticsContext.useAbuseReportAnalytics
local useLayoutSlots = LayoutSlots.useLayoutSlots
local FFlagAbuseReportInExpPlayerListV3 = require(Parent.SharedFlags).FFlagAbuseReportInExpPlayerListV3
local FFlagAbuseReportListNodeFullBleed = require(GenericAbuseReporting.Flags.FFlagAbuseReportListNodeFullBleed)
local FFlagAbuseReportImproveErrorEvents = require(GenericAbuseReporting.Flags.FFlagAbuseReportImproveErrorEvents)
local u115 = {
    radio = ListItemInputType.Radio,
    toggle = ListItemInputType.Toggle,
    checkbox = ListItemInputType.Checkbox,
}

local function ListNodeLoading(a1)
    -- Line: 80
    -- upvalues: React (val), Eyebrow (val), View (val), Skeleton (val), Radius (val)
    -- types: a1: table
    local title = a1.title
    local eyebrow = a1.eyebrow
    local tokens = a1.tokens

    return React.createElement(
        a1.layout,
        {
            body = React.createElement(
                React.Fragment,
                nil,
                {
                    Eyebrow = eyebrow and React.createElement(
                        Eyebrow,
                        {layoutOrder = 0, eyebrow = eyebrow}
                    ),
                    Title = React.createElement(
                        a1.titleSlot,
                        {layoutOrder = 1, input = title}
                    ),
                    SkeletonContainer = React.createElement(
                        View,
                        {tag = "col gap-medium size-full-0 auto-y", LayoutOrder = 2},
                        {
                            Skeleton1 = React.createElement(
                                Skeleton,
                                {
                                    radius = Radius.Medium,
                                    Size = UDim2.new(1, 0, 0, tokens.Size.Size_600),
                                }
                            ),
                            Skeleton2 = React.createElement(
                                Skeleton,
                                {
                                    radius = Radius.Medium,
                                    Size = UDim2.new(1, 0, 0, tokens.Size.Size_600),
                                }
                            ),
                            Skeleton3 = React.createElement(
                                Skeleton,
                                {
                                    radius = Radius.Medium,
                                    Size = UDim2.new(1, 0, 0, tokens.Size.Size_600),
                                }
                            ),
                            Skeleton4 = React.createElement(
                                Skeleton,
                                {
                                    radius = Radius.Medium,
                                    Size = UDim2.new(1, 0, 0, tokens.Size.Size_600),
                                }
                            ),
                            Skeleton5 = React.createElement(
                                Skeleton,
                                {
                                    radius = Radius.Medium,
                                    Size = UDim2.new(1, 0, 0, tokens.Size.Size_600),
                                }
                            ),
                        }
                    ),
                }
            ),
        }
    )
end

local function ListNodeError(a1)
    -- Line: 129
    -- upvalues: useArTranslation (val), React (val), Eyebrow (val), TextWithTranslation (val), Button (val)
    -- upvalues: ButtonVariant (val), Foundation (val)
    -- types: a1: table
    local translateIntoString = useArTranslation().translateIntoString
    local createElement = React.createElement
    local layout = a1.layout
    local v1 = {}
    local createElement_2 = React.createElement
    local Fragment = React.Fragment
    local v2 = {}
    local eyebrow = a1.eyebrow
        and React.createElement(
            Eyebrow,
            {layoutOrder = 0, eyebrow = a1.eyebrow}
        )
    v2.Eyebrow = eyebrow
    v2.Title = React.createElement(
        a1.titleSlot,
        {layoutOrder = 1, input = a1.title}
    )
    v2.ErrorText = React.createElement(
        TextWithTranslation,
        {
            tag = "size-full-0 auto-y text-body-small",
            layoutOrder = 2,
            input = translateIntoString(a1.errorText),
        }
    )
    v2.RetryButton = React.createElement(
        Button,
        {
            LayoutOrder = 3,
            text = translateIntoString(a1.retryButtonText),
            variant = ButtonVariant.Standard,
            fillBehavior = Foundation.Enums.FillBehavior.Fit,
            onActivated = a1.retry,
        }
    )
    v1.body = createElement_2(Fragment, nil, v2)

    return createElement(layout, v1)
end

return React.memo(function(a1)
    -- Line: 170
    -- upvalues: useTokens (val), React (val), useArTranslation (val), useAbuseReportAnalytics (val)
    -- upvalues: useListLoader (val), useLayoutSlots (val), FFlagAbuseReportListNodeFullBleed (val)
    -- upvalues: ReactFocusNavigation (val), FocusBehaviors (val), scrollToItem (val), TelemetryEventType (val)
    -- upvalues: FFlagAbuseReportImproveErrorEvents (val), formatErrorDetailForAnalytics (val), Dash (val)
    -- upvalues: ListNodeLoading (val), ListNodeError (val), Empty (val), Eyebrow (val), View (val), List (val)
    -- upvalues: FFlagAbuseReportInExpPlayerListV3 (val), IconName (val), u115 (val), Footer (val), Button (val)
    -- upvalues: ButtonVariant (val), FillBehavior (val)
    -- types: a1: table
    local v1
    local v2 = useTokens()
    local u7, u8 = React.useState(a1.initialValue or nil)
    local useEffect = React.useEffect
    local v3 = {a1.selectionResetKey, a1.initialValue}

    useEffect(
        function() -- Line: 173; upvalues: a1 (val), u8 (val)
            if a1.selectionResetKey ~= nil then
                u8(a1.initialValue)
            end
        end,
        v3
    )

    local translateIntoString = useArTranslation().translateIntoString
    local sendEvent = useAbuseReportAnalytics().sendEvent
    local u25 = React.useRef(nil)
    local u29, u30 = React.useState(false)
    local u34, u35 = React.useState(false)
    local u39 = React.useRef(false)
    local u43 = React.useRef(false)
    local v4 = useListLoader(a1.items)
    local loading = v4.loading
    local error = v4.error
    local retry = v4.retry
    local data = v4.data
    local v5 = useLayoutSlots()
    local Layout = v5.Layout
    local ContentInset = v5.ContentInset
    local v6 = false

    if data ~= nil then
        v6 = #data > 0
    end

    local v7 = FFlagAbuseReportListNodeFullBleed and v6
    local u67 = React.useContext(ReactFocusNavigation.FocusNavigationContext)
    local u71 = React.useRef(nil)
    local v8 = {u67, data, u71}

    React.useEffect(
        function() -- Line: 201; upvalues: u25 (val), u67 (val), data (val), FocusBehaviors (upval), u71 (val)
            local current = u25.current

            if current and u67 then
                if data and #data ~= 0 then
                    local u10 = FocusBehaviors.mostRecentOrDefault(u71.current)
                    u67:registerFocusBehavior(current, u10)

                    return function() -- Line: 213; upvalues: u67 (upval), current (val), u10 (val)
                        u67:deregisterFocusBehavior(current, u10)
                    end
                end
            end
        end,
        v8
    )

    v8 = {loading}
    React.useEffect(
        function() -- Line: 219; upvalues: u25 (val), u30 (val), u35 (val)
            local current = u25.current

            if not current then
                return
            end

            local ScrollingFrame = current:FindFirstChildWhichIsA("ScrollingFrame", true)

            if not ScrollingFrame then
                return
            end

            local function checkScrollbar() -- Line: 232; upvalues: ScrollingFrame (val), u30 (upval)
                local v1 = ScrollingFrame.AbsoluteWindowSize.Y
                    < ScrollingFrame.AbsoluteCanvasSize.Y
                u30(v1)
            end

            local v1 = ScrollingFrame.AbsoluteWindowSize.Y
                < ScrollingFrame.AbsoluteCanvasSize.Y

            u30(v1)

            local u28 = (ScrollingFrame:GetPropertyChangedSignal("AbsoluteCanvasSize")):Connect(checkScrollbar)
            local u36 = (ScrollingFrame:GetPropertyChangedSignal("AbsoluteWindowSize")):Connect(checkScrollbar)
            local u45 = (ScrollingFrame:GetPropertyChangedSignal("CanvasPosition")):Connect(function()
                -- Line: 237
                -- upvalues: ScrollingFrame (val), u35 (upval)
                if 0 < ScrollingFrame.CanvasPosition.Y then
                    u35(true)
                end
            end)

            return function() -- Line: 250; upvalues: u28 (val), u36 (val), u45 (val)
                u28:Disconnect()
                u36:Disconnect()
                u45:Disconnect()
            end
        end,
        v8
    )

    local u94 = React.useRef({})
    local u98 = React.useRef(nil)
    local v9 = {u7}

    React.useEffect(
        function() -- Line: 260; upvalues: u7 (val), u98 (val), u94 (val), scrollToItem (upval), u25 (val)
            if not u7 then
                u98.current = nil
                return
            end

            u98.current = u94.current[u7]
            scrollToItem(u25, u98)
        end,
        v9
    )

    v9 = {error, sendEvent}
    React.useEffect(
        function()
            -- Line: 269
            -- upvalues: error (val), u39 (val), sendEvent (val), TelemetryEventType (upval)
            -- upvalues: FFlagAbuseReportImproveErrorEvents (upval), formatErrorDetailForAnalytics (upval)
            if error and not u39.current then
                u39.current = true
                sendEvent({
                    sub_event_type = TelemetryEventType.Error,
                    error_detail = if not FFlagAbuseReportImproveErrorEvents then
                        {error_message = "list: async load failed: " .. error}
                    else
                        formatErrorDetailForAnalytics("list: async load failed", error),
                })
            end
        end,
        v9
    )

    v9 = {loading, error, data, sendEvent}
    React.useEffect(
        function()
            -- Line: 281
            -- upvalues: loading (val), error (val), data (val), u43 (val), sendEvent (val), TelemetryEventType (upval)
            if not loading and not error then
                if data == nil then
                    if not u43.current then
                        u43.current = true
                        sendEvent({sub_event_type = TelemetryEventType.EmptyState})
                    end
                elseif #data == 0 and not u43.current then
                    u43.current = true
                    sendEvent({sub_event_type = TelemetryEventType.EmptyState})
                end
            end
        end,
        v9
    )

    local u128 = a1.variant or "radio"
    local u130 = u128 == "chevron"
    local v10 = {sendEvent, u29, u34, data}
    local u145 = React.useCallback(
        function(a1, a2)
            -- Line: 298
            -- upvalues: data (val), sendEvent (val), TelemetryEventType (upval), u29 (val), u34 (val)
            -- types: a1: number, a2: string
            if not data then
                return
            end

            sendEvent({
                sub_event_type = TelemetryEventType.SelectItem,
                select_item_detail = {
                    selected_index = a1,
                    selected_id = a2,
                    list_length = #data,
                    has_scroll = u29,
                    did_scroll = u34,
                },
            })
        end,
        v10
    )
    local v11 = {u145, data}
    local u154 = React.useCallback(
        function(a1) -- Line: 314; upvalues: data (val), u8 (val), Dash (upval), u145 (val); types: a1: string
            if not data then
                return
            end

            u8(a1)

            local u5 = 0
            Dash.forEach(
                data,
                function(a1_2, a2) -- Line: 321; upvalues: a1 (val), u5 (ref)
                    if a1_2.id ~= a1 then
                        return
                    end

                    u5 = a2
                end
            )

            u145(u5, a1)
        end,
        v11
    )
    local useCallback_3 = React.useCallback
    local v12 = {data, a1.onNext, u7}
    v10 = useCallback_3(
        function() -- Line: 330; upvalues: data (val), Dash (upval), u7 (val), a1 (val)
            if not data then
                return
            end

            local v1 = Dash.find(
                data,
                function(a1) -- Line: 335; upvalues: u7 (upval)
                    return a1.id == u7
                end
            )

            if a1.onNext then
                a1.onNext(u7, v1)
            end
        end,
        v12
    )
    local Title = v5.Title
    v12 = a1.listControls ~= nil

    if loading then
        return React.createElement(
            ListNodeLoading,
            {
                layout = Layout,
                titleSlot = Title,
                title = a1.title,
                eyebrow = a1.eyebrow,
                tokens = v2,
            }
        )
    end

    if error then
        return React.createElement(
            ListNodeError,
            {
                layout = Layout,
                titleSlot = Title,
                title = a1.title,
                eyebrow = a1.eyebrow,
                errorText = a1.errorText,
                retryButtonText = a1.retryButtonText,
                tokens = v2,
                retry = retry,
            }
        )
    end

    local createElement_3 = React.createElement
    local Fragment = React.Fragment

    if data == nil then
        v1 = {
            Empty = React.createElement(
                Empty,
                {
                    text = if not a1.emptyText then nil else translateIntoString(a1.emptyText),
                }
            ),
        }
    elseif #data ~= 0 then
        local v13
        v1 = {
            Eyebrow = if not FFlagAbuseReportListNodeFullBleed then
                React.createElement(
                    Eyebrow,
                    {layoutOrder = 0, eyebrow = a1.eyebrow}
                )
            else
                nil,
        }
        v1.Title = if not FFlagAbuseReportListNodeFullBleed then
            React.createElement(
                Title,
                {layoutOrder = 1, input = a1.title, subtitle = a1.subtitle}
            )
        else
            nil

        if not FFlagAbuseReportListNodeFullBleed then
            v13 = nil
        else
            local createElement_6 = React.createElement
            local v14 = {}
            local eyebrow = a1.eyebrow
                and React.createElement(
                    Eyebrow,
                    {layoutOrder = 0, eyebrow = a1.eyebrow}
                )
            v14.Eyebrow = eyebrow
            v14.Title = React.createElement(
                Title,
                {layoutOrder = 1, input = a1.title, subtitle = a1.subtitle}
            )
            v14.NodeHeader = if not v12 then
                nil
            else
                React.createElement(
                    View,
                    {tag = "size-full-0 auto-y", LayoutOrder = 2},
                    a1.listControls
                )
            v13 = createElement_6(
                ContentInset,
                {layoutOrder = 0},
                v14
            )
        end

        v1.Header = v13
        v1.NodeHeader = if not v12 or FFlagAbuseReportListNodeFullBleed then
            nil
        else
            React.createElement(
                View,
                {tag = "size-full-0 auto-y", LayoutOrder = 2},
                a1.listControls
            )
        v1.ItemListContainer = React.createElement(
            View,
            {tag = "size-full-0 auto-y", LayoutOrder = if not v12 then 2 else 3},
            {
                ItemList = React.createElement(
                    List.Root,
                    {
                        hasDivider = {hasDivider = true, isInset = false},
                        isContained = {isContained = false, hasMargin = true},
                    },
                    {
                        Dash.map(
                            data,
                            function(a1_2, a2)
                                -- Line: 432
                                -- upvalues: FFlagAbuseReportInExpPlayerListV3 (upval), a1 (val), React (upval)
                                -- upvalues: List (upval), IconName (upval), translateIntoString (val), u130 (val)
                                -- upvalues: u145 (val), u154 (val), u115 (upval), u128 (val), u7 (val), u94 (val)
                                -- upvalues: u71 (val)
                                -- types: a2: number
                                local v1 = if not FFlagAbuseReportInExpPlayerListV3 then
                                    nil
                                else
                                    if not a1.renderTrailingAccessory then
                                        nil
                                    else
                                        a1.renderTrailingAccessory(a1_2)
                                local createElement = React.createElement
                                local Item = List.Item
                                local v2 = {}
                                local leading_2 = if type(a1_2.leading) ~= "string" then
                                    a1_2.leading
                                else
                                    IconName[a1_2.leading]
                                v2.leading = leading_2
                                v2.title = translateIntoString(a1_2.label)
                                v2.description = if not a1_2.description then
                                    nil
                                else
                                    translateIntoString(a1_2.description)
                                v2.trailing = v1
                                v2.onActivated = {
                                    onActivated = if not u130 then
                                        function() -- Line: 452; upvalues: u154 (upval), a1_2 (val)
                                            u154(a1_2.id)
                                        end
                                    else
                                        function()
                                            -- Line: 446
                                            -- upvalues: u145 (upval), a2 (val), a1_2 (val), a1 (upval)
                                            u145(a2, a1_2.id)

                                            if a1.onNext then
                                                a1.onNext(a1_2.id, a1_2)
                                            end
                                        end,
                                    inputType = u115[u128],
                                    isChecked = u7 == a1_2.id,
                                }
                                v2.LayoutOrder = a2

                                function v2.ref(a1)
                                    -- Line: 459
                                    -- upvalues: u94 (upval), a1_2 (val), a2 (val), u71 (upval)
                                    u94.current[a1_2.id] = a1

                                    if a2 == 1 then
                                        u71.current = a1
                                    end
                                end

                                return createElement(Item, v2)
                            end
                        ),
                    }
                ),
            }
        )
        local footerItems = if not FFlagAbuseReportListNodeFullBleed then
            a1.footerItems
                and React.createElement(
                    Footer,
                    {
                        additionalTag = "padding-top-medium",
                        footerItems = a1.footerItems,
                        layoutOrder = if not v12 then 3 else 4,
                    }
                )
        else
            a1.footerItems
                and React.createElement(
                    ContentInset,
                    {layoutOrder = if not v12 then 3 else 4},
                    React.createElement(
                        Footer,
                        {additionalTag = "padding-top-medium", footerItems = a1.footerItems}
                    )
                )
        v1.Footer = footerItems
    else
        v1 = {
            Empty = React.createElement(
                Empty,
                {
                    text = if not a1.emptyText then nil else translateIntoString(a1.emptyText),
                }
            ),
        }
    end

    return React.createElement(
        Layout,
        {
            ref = u25,
            body = createElement_3(Fragment, nil, v1),
            actions = if not a1.onNext or u130 or u7 == nil then
                nil
            else
                React.createElement(
                    Button,
                    {
                        text = translateIntoString(a1.nextButtonText),
                        variant = ButtonVariant.Emphasis,
                        fillBehavior = FillBehavior.Fill,
                        isLoading = a1.isSubmitting,
                        isDisabled = a1.isSubmitting,
                        onActivated = v10,
                    }
                ),
            isContentFullBleed = v7,
        }
    )
end)