-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.ServerDrivenUi.ServerDrivenUi.Content.Collections.useOptionSelectorRow
-- Decompile time: 22.46 ms

local ServerDrivenUi = script:FindFirstAncestor("ServerDrivenUi")
local Parent = ServerDrivenUi.Parent
local React = require(Parent.React)
local Cryo = require(Parent.Cryo)
local SduiCoreSystem = require(Parent.SduiCoreSystem)
local SduiComponentType = SduiCoreSystem.SduiComponentType
local SduiErrorType = SduiCoreSystem.SduiErrors.SduiErrorType
local SduiVariableItemWidthCarousel = require(ServerDrivenUi.Content.Collections.SduiVariableItemWidthCarousel)
local FFlagSduiOptionSelectorFeed = require(Parent.SharedFlags).FFlagSduiOptionSelectorFeed
local FFlagSduiOptionSelectorRowSkipLoadingImpressions = require(Parent.SharedFlags).FFlagSduiOptionSelectorRowSkipLoadingImpressions
local FFlagSduiOptionImpressionsEventName = require(Parent.SharedFlags).FFlagSduiOptionImpressionsEventName
local FFlagSduiOptionSelectorHeaderComponent = require(Parent.SharedFlags).FFlagSduiOptionSelectorHeaderComponent
local FFlagSduiSearchGuidedPills = require(Parent.SharedFlags).FFlagSduiSearchGuidedPills
local FFlagSduiChartsSortDetailGenreFilter = require(Parent.SharedFlags).FFlagSduiChartsSortDetailGenreFilter
local FFlagSduiOptionSelectorAnchorTag = require(Parent.SharedFlags).FFlagSduiOptionSelectorAnchorTag
local FFlagSduiOptionSelectorSkipSelectedRefresh = (require(Parent.SharedFlags)).FFlagSduiOptionSelectorSkipSelectedRefresh

return function(a1, a2)
    -- Line: 76
    -- upvalues: React (val), FFlagSduiOptionSelectorFeed (val), SduiErrorType (val), SduiComponentType (val)
    -- upvalues: FFlagSduiOptionSelectorSkipSelectedRefresh (val), FFlagSduiChartsSortDetailGenreFilter (val)
    -- upvalues: FFlagSduiSearchGuidedPills (val), FFlagSduiOptionSelectorAnchorTag (val), Cryo (val)
    -- upvalues: SduiVariableItemWidthCarousel (val), FFlagSduiOptionImpressionsEventName (val)
    -- upvalues: FFlagSduiOptionSelectorRowSkipLoadingImpressions (val), FFlagSduiOptionSelectorHeaderComponent (val)
    -- types: a1: table, a2: table?
    local v1
    local sduiContext = a1.sduiContext
    local u6, u7 = React.useState(nil)
    local pendingOption = if not FFlagSduiOptionSelectorFeed then
        nil
    else
        if not a2 then nil else a2.pendingOption

    if not pendingOption then
        pendingOption = u6

        if not pendingOption then
            pendingOption = a1.selectedOption
        end
    end

    local u21 = React.useRef(0)
    local useEffect = React.useEffect
    local v2 = {a1.selectedOption}

    useEffect(
        function() -- Line: 88; upvalues: u7 (val)
            u7(nil)
        end,
        v2
    )

    local useCallback = React.useCallback
    v2 = {
        a1.onOptionActivated,
        sduiContext,
        if FFlagSduiOptionSelectorSkipSelectedRefresh then nil else u6,
        u21,
        if not FFlagSduiOptionSelectorSkipSelectedRefresh then nil else pendingOption,
        if not FFlagSduiOptionSelectorFeed then nil else a2,
    }
    local u83 = useCallback(
        function(a1_2)
            -- Line: 93
            -- upvalues: sduiContext (val), SduiErrorType (upval), SduiComponentType (upval)
            -- upvalues: FFlagSduiOptionSelectorSkipSelectedRefresh (upval), pendingOption (val), u6 (val)
            -- upvalues: FFlagSduiChartsSortDetailGenreFilter (upval), FFlagSduiSearchGuidedPills (upval)
            -- upvalues: FFlagSduiOptionSelectorFeed (upval), a2 (val), u7 (val), u21 (val), a1 (val)
            if typeof(a1_2) == "string" and a1_2 ~= "" then
                local v1

                if (if not FFlagSduiOptionSelectorSkipSelectedRefresh then u6 else pendingOption) == a1_2 then
                    return
                end

                local v2 = FFlagSduiChartsSortDetailGenreFilter
                    or FFlagSduiSearchGuidedPills or FFlagSduiOptionSelectorFeed and a2 ~= nil
                local current = nil

                if not v2 then
                    u7(a1_2)

                    v1 = u21
                    v1.current = v1.current + 1
                    current = u21.current
                end

                v1 = if not FFlagSduiOptionSelectorFeed or not a2 then
                    a1.onOptionActivated(
                        nil,
                        nil,
                        {selectedOption = a1_2}
                    )
                else
                    a2.activate(
                        function() -- Line: 121; upvalues: a1 (upval), a1_2 (val)
                            return a1.onOptionActivated(
                                nil,
                                nil,
                                {selectedOption = a1_2}
                            )
                        end,
                        a1_2
                    )

                if v2 then
                    if v1 == nil then
                        return
                    end

                    u7(a1_2)

                    local v3 = u21
                    v3.current = v3.current + 1
                    current = u21.current
                end

                if typeof(v1) == "table" and typeof(v1.finally) == "function" then
                    v1:finally(function() -- Line: 148; upvalues: u21 (upval), current (ref), u7 (upval)
                        if u21.current == current then
                            u7(nil)
                        end
                    end)
                    return
                end

                sduiContext.dependencies.logger.reportError(
                    SduiErrorType.InvalidActionParams,
                    {
                        message = "onOptionActivated did not return a refresh promise",
                        propName = "onOptionActivated",
                        name = SduiComponentType.OptionSelectorCollection,
                    },
                    sduiContext.appPage
                )

                u7(nil)

                return
            end

            sduiContext.dependencies.logger.reportError(
                SduiErrorType.InvalidActionParams,
                {
                    propName = "optionId",
                    name = SduiComponentType.OptionSelectorCollection,
                    message = ("Invalid or missing option id: %*"):format(a1_2),
                },
                sduiContext.appPage
            )
        end,
        v2
    )
    local useMemo = React.useMemo
    local v3 = {a1.optionItemConfigs, a1.optionsData, pendingOption, u83}
    v1, v2 = useMemo(
        function()
            -- Line: 165
            -- upvalues: a1 (val), sduiContext (val), SduiErrorType (upval), SduiComponentType (upval)
            -- upvalues: FFlagSduiOptionSelectorAnchorTag (upval), Cryo (upval), pendingOption (val), u83 (val)
            if a1.optionItemConfigs and a1.optionsData then
                local anchorTag, join, props, v1, v2, v3, v4, v5
                local v6 = {}
                local v7 = if not FFlagSduiOptionSelectorAnchorTag then nil else {}
                local v8 = nil
                local v9 = nil

                for i, j in a1.optionItemConfigs, v8, v9 do
                    v4 = a1.optionsData[i]

                    if not v4 then
                        id = nil
                    else
                        local id = v4.id
                    end

                    if FFlagSduiOptionSelectorAnchorTag and v7 then
                        anchorTag = if not v4 then nil else v4.anchorTag
                        v1 = if anchorTag == "" then nil else anchorTag
                        v7[i] = v1
                    end

                    v5 = table.clone(j)
                    join = Cryo.Dictionary.join
                    props = j.props or {}
                    v2 = {}
                    v3 = false

                    if id ~= nil then
                        v3 = id == pendingOption
                    end

                    v2.isChecked = v3

                    function v2.onActivated() -- Line: 193; upvalues: u83 (upval), id (val)
                        u83(id)
                    end

                    v5.props = join(props, v2)

                    table.insert(v6, v5)
                end

                local v10 = v6

                if FFlagSduiOptionSelectorAnchorTag then
                    return v10, v7
                end

                return v10, nil
            end

            sduiContext.dependencies.logger.reportError(
                SduiErrorType.InvalidProps,
                {
                    componentType = SduiComponentType.OptionSelectorCollection,
                    message = ("Missing %* prop"):format(if a1.optionItemConfigs then "optionsData" else "optionItemConfigs"),
                    propName = if a1.optionItemConfigs then "optionsData" else "optionItemConfigs",
                },
                sduiContext.appPage
            )

            return {}
        end,
        v3
    )
    local createElement = React.createElement
    local v4 = {
        sideMargin = 0,
        sduiContext = sduiContext,
        analyticsContext = a1.analyticsContext,
        componentConfig = a1.componentConfig,
    }
    v4.debugName = if not a1.debugName then nil else ("%*.OptionSelector"):format(a1.debugName)
    v4.index = a1.index
    v4.layoutOrder = FFlagSduiOptionSelectorFeed and a1.layoutOrder or 1
    v4.impressionEventName = if not FFlagSduiOptionImpressionsEventName then
        nil
    else
        a1.optionImpressionEventName
    v4.skipItemImpressionsLog = if not FFlagSduiOptionImpressionsEventName then
        nil
    else
        a1.skipOptionItemImpressionsLog
    v4.disableImpressionsDetector = if not FFlagSduiOptionSelectorFeed then
        nil
    else
        if not FFlagSduiOptionSelectorRowSkipLoadingImpressions then
            nil
        else
            if not a2 then nil else a2.pendingOption ~= nil
    v4.scrollViewPositionChangedSignal = a1.scrollViewPositionChangedSignal
    v4.verticalScrollingFrameRef = a1.verticalScrollingFrameRef
    v4.selectionOrderBase = a1.selectionOrderBase
    v4.startRow = a1.startRow
    v4.numUpdatesToDelayImpressions = a1.numUpdatesToDelayImpressions
    v4.appCompositionEnabled = a1.appCompositionEnabled
    v4.items = v1
    v4.itemTags = if not FFlagSduiOptionSelectorAnchorTag then nil else v2
    v4.itemHeight = a1.itemHeight
    v4.itemPadding = a1.itemPadding
    v4.scrollButtonsEnabled = a1.scrollButtonsEnabled
    v4.headerComponent = if not FFlagSduiOptionSelectorHeaderComponent then nil else a1.headerComponent
    v4.title = a1.title
    v4.subtitle = if not FFlagSduiOptionSelectorFeed then nil else a1.subtitle

    return (createElement(SduiVariableItemWidthCarousel, v4)), u6 ~= nil
end