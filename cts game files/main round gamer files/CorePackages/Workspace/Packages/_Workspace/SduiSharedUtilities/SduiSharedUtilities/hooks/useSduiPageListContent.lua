-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.SduiSharedUtilities.SduiSharedUtilities.hooks.useSduiPageListContent
-- Decompile time: 19.78 ms

local SduiSharedUtilities = script:FindFirstAncestor("SduiSharedUtilities")
local Parent = SduiSharedUtilities.Parent
local React = require(Parent.React)
local Foundation = require(Parent.Foundation)
local Signals = require(Parent.Signals)
local SignalsReact = require(Parent.SignalsReact)

require(Parent.AppPageShell)
require(Parent.AppCommonLib)

local SduiCoreSystem = require(Parent.SduiCoreSystem)
local AppNavBar = require(Parent.AppNavBar)
local SduiErrors = SduiCoreSystem.SduiErrors
local addSduiErrorContextFields = SduiCoreSystem.addSduiErrorContextFields
local SharedFlags = require(Parent.SharedFlags)
local FFlagSduiIndividualFeedItemSpacing = SharedFlags.FFlagSduiIndividualFeedItemSpacing
local FFlagSduiErrorPaths = SharedFlags.FFlagSduiErrorPaths
local SduiFeedImpressionsDetector = require(SduiSharedUtilities.SduiFeedImpressionsDetector)

require(SduiSharedUtilities.SduiIntegrationTypes)

local SduiListContentAdapter = require(SduiSharedUtilities.SduiListContentAdapter)
local SduiListFeedContextProvider = require(SduiSharedUtilities.SduiListFeedContextProvider)
local SduiListRow = require(SduiSharedUtilities.SduiListRow)
local SduiListVideoAutoplay = require(SduiSharedUtilities.SduiListVideoAutoplay)
local getSpacingAfterFeedItem = require(SduiSharedUtilities.getSpacingAfterFeedItem)
local SduiPoolLayoutStoreWiring = require(SduiSharedUtilities.SduiPoolLayoutStoreWiring)
local SduiVerticalFeedRules = require(SduiSharedUtilities.SduiVerticalFeedRules)
local u64 = {}

local function createRenderEntry(a1)
    -- Line: 64
    -- upvalues: React (val), SduiListRow (val), SduiVerticalFeedRules (val)
    -- types: a1: table
    return function(a1_2, a2, a3)
        -- Line: 65
        -- upvalues: React (upval), SduiListRow (upval), a1 (val), SduiVerticalFeedRules (upval)
        -- types: a2: number
        return React.createElement(
            SduiListRow,
            {
                config = a1_2,
                index = a2,
                componentType = a3,
                sduiContext = a1.sduiContext,
                debugName = SduiVerticalFeedRules.getChildDebugName(SduiVerticalFeedRules.getChildKey(a1.feedComponentType, a2, a3), a1.impressionsTag),
                impressionsTag = a1.impressionsTag,
                selectionBehaviorLeft = a1.selectionBehaviorLeft,
                selectionBehaviorRight = a1.selectionBehaviorRight,
                refreshSignal = a1.refreshSignal,
                defaultFocusRef = a1.defaultFocusRef,
            }
        )
    end
end

local function renderBottomPadding(a1) -- Line: 88; upvalues: React (val); types: a1: number
    return function() -- Line: 89; upvalues: React (upval), a1 (val)
        return React.createElement(
            "Frame",
            {BackgroundTransparency = 1, BorderSizePixel = 0, Size = UDim2.new(1, 0, 0, a1)}
        )
    end
end

return function(a1)
    -- Line: 111
    -- upvalues: Foundation (val), AppNavBar (val), React (val), Signals (val), SduiListContentAdapter (val)
    -- upvalues: SignalsReact (val), u64 (val), FFlagSduiErrorPaths (val), addSduiErrorContextFields (val)
    -- upvalues: SduiErrors (val), SduiVerticalFeedRules (val), FFlagSduiIndividualFeedItemSpacing (val)
    -- upvalues: getSpacingAfterFeedItem (val), SduiListRow (val), SduiFeedImpressionsDetector (val)
    -- upvalues: SduiPoolLayoutStoreWiring (val), SduiListVideoAutoplay (val), SduiListFeedContextProvider (val)
    -- types: a1: table
    local impressionsTag
    local rootConfig = a1.rootConfig
    local listContent = a1.listContent
    local sduiContext = a1.sduiContext
    local u7 = Foundation.Hooks.useTokens()
    local u10 = AppNavBar.useNavBarPlacement()
    local v1 = {rootConfig, listContent}
    local u21 = SignalsReact.useSignalState(
        (React.useMemo(
            function()
                -- Line: 118
                -- upvalues: Signals (upval), rootConfig (val), listContent (val), SduiListContentAdapter (upval)
                return Signals.createComputed(function(a1)
                    -- Line: 119
                    -- upvalues: rootConfig (upval), listContent (upval), SduiListContentAdapter (upval)
                    if rootConfig and listContent then
                        return (SduiListContentAdapter.readRootProps(a1, rootConfig, listContent))
                    end

                    return nil
                end)
            end,
            v1
        ))
    )

    if rootConfig ~= nil then
        rootConfig.analyticsContext.setLocalAnalyticsData(a1.localAnalyticsData)
    end

    local configKey = a1.configKey
    local refreshSignal = a1.refreshSignal
    local defaultFocusRef = a1.defaultFocusRef
    local videoPlaybackContext = sduiContext.videoPlaybackContext
    local viewportVideoAutoplayController = if not videoPlaybackContext then
        nil
    else
        videoPlaybackContext.viewportVideoAutoplayController
    local configs = if not u21 then u64 else u21.configs
    local lacksItemsProp = false

    if u21 ~= nil then
        lacksItemsProp = u21.lacksItemsProp
    end

    local componentType = if not rootConfig then nil else rootConfig.componentType
    local errorContext = if not rootConfig then nil else rootConfig.errorContext
    local itemsProp = if not listContent then nil else listContent.itemsProp
    local useEffect = React.useEffect
    local v2 = {lacksItemsProp, componentType, itemsProp, sduiContext.appPage}

    useEffect(
        function()
            -- Line: 146
            -- upvalues: lacksItemsProp (val), componentType (val), itemsProp (val), FFlagSduiErrorPaths (upval)
            -- upvalues: addSduiErrorContextFields (upval), errorContext (val), sduiContext (val), SduiErrors (upval)
            if lacksItemsProp and componentType ~= nil then
                local v1 = {
                    componentType = componentType,
                    name = componentType,
                    message = ("List content names %*, which %* lacks"):format(itemsProp, componentType),
                }

                if FFlagSduiErrorPaths then
                    addSduiErrorContextFields(v1, errorContext)
                end

                sduiContext.dependencies.logger.reportError(SduiErrors.SduiErrorType.FailedToBuildChildren, v1, sduiContext.appPage)
            end
        end,
        v2
    )

    if not u21 then
        impressionsTag = sduiContext.routeName

        if not impressionsTag then
            impressionsTag = sduiContext.appPage
        end
    else
        impressionsTag = u21.impressionsTag

        if not impressionsTag then
            impressionsTag = sduiContext.routeName

            if not impressionsTag then
                impressionsTag = sduiContext.appPage
            end
        end
    end

    local v3 = {
        listContent,
        rootConfig,
        u21,
        configs,
        impressionsTag,
        sduiContext,
        refreshSignal,
        defaultFocusRef,
        u7,
        u10,
    }
    local u157 = React.useMemo(
        function()
            -- Line: 168
            -- upvalues: rootConfig (val), SduiVerticalFeedRules (upval), u10 (val), u21 (val), listContent (val)
            -- upvalues: u7 (val), FFlagSduiIndividualFeedItemSpacing (upval), getSpacingAfterFeedItem (upval)
            -- upvalues: configs (val), SduiListContentAdapter (upval), sduiContext (val), impressionsTag (val)
            -- upvalues: refreshSignal (val), defaultFocusRef (val), React (upval), SduiListRow (upval)
            local gapBetween, pageBottomPadding, samePoolGap
            local componentType = if not rootConfig then "" else rootConfig.componentType
            local v1, v2 = SduiVerticalFeedRules.getSelectionBehaviors(u10, if not u21 then nil else u21.selectionBehaviorLeft, if not u21 then nil else u21.selectionBehaviorRight)
            local v3 = true

            if listContent ~= nil then
                v3 = listContent.itemGapProp == nil
            end

            if v3 then
                gapBetween = 0
            elseif not u21 then
                gapBetween = u7.Gap.Large
            else
                gapBetween = u21.gapBetween

                if not gapBetween then
                    gapBetween = u7.Gap.Large
                end
            end

            local gapAfterFirst = u21

            if gapAfterFirst then
                gapAfterFirst = u21.gapAfterFirst
            end

            if not u21 then
                samePoolGap = u7.Gap.Large
            else
                samePoolGap = u21.samePoolGap

                if not samePoolGap then
                    samePoolGap = u7.Gap.Large
                end
            end

            local v4 = if not FFlagSduiIndividualFeedItemSpacing then
                nil
            else
                if v3 then
                    nil
                else
                    function(a1)
                        -- Line: 181
                        -- upvalues: getSpacingAfterFeedItem (upval), gapBetween (val), gapAfterFirst (val)
                        -- upvalues: samePoolGap (val), configs (upval)
                        -- types: a1: number
                        return getSpacingAfterFeedItem(gapBetween, a1, gapAfterFirst, samePoolGap, configs[a1 + 1])
                            or 0
                    end
            local buildListContent = SduiListContentAdapter.buildListContent
            local v5 = {configs = configs, sduiContext = sduiContext}
            v5.itemSpacing = if not FFlagSduiIndividualFeedItemSpacing then gapBetween else 0
            v5.getEntrySpacingAfter = v4

            function v5.onEntryWithoutComponentType(a1)
                -- Line: 192
                -- upvalues: SduiVerticalFeedRules (upval), sduiContext (upval), componentType (val), configs (upval)
                -- types: a1: number
                SduiVerticalFeedRules.reportChildWithoutComponentType(sduiContext, componentType, componentType, a1, configs[a1])
            end

            local u90 = {
                sduiContext = sduiContext,
                feedComponentType = componentType,
                impressionsTag = impressionsTag,
                selectionBehaviorLeft = v1,
                selectionBehaviorRight = v2,
                refreshSignal = refreshSignal,
                defaultFocusRef = defaultFocusRef,
            }

            function v5.renderEntry(a1, a2, a3)
                -- Line: 65
                -- upvalues: React (upval), SduiListRow (upval), u90 (val), SduiVerticalFeedRules (upval)
                -- types: a2: number
                return React.createElement(
                    SduiListRow,
                    {
                        config = a1,
                        index = a2,
                        componentType = a3,
                        sduiContext = u90.sduiContext,
                        debugName = SduiVerticalFeedRules.getChildDebugName(SduiVerticalFeedRules.getChildKey(u90.feedComponentType, a2, a3), u90.impressionsTag),
                        impressionsTag = u90.impressionsTag,
                        selectionBehaviorLeft = u90.selectionBehaviorLeft,
                        selectionBehaviorRight = u90.selectionBehaviorRight,
                        refreshSignal = u90.refreshSignal,
                        defaultFocusRef = u90.defaultFocusRef,
                    }
                )
            end

            local v6 = {key = "bottomPadding"}

            if not u21 then
                pageBottomPadding = SduiVerticalFeedRules.DEFAULT_BOTTOM_PADDING
            else
                pageBottomPadding = u21.pageBottomPadding

                if not pageBottomPadding then
                    pageBottomPadding = SduiVerticalFeedRules.DEFAULT_BOTTOM_PADDING
                end
            end

            function v6.render() -- Line: 89; upvalues: React (upval), pageBottomPadding (val)
                return React.createElement(
                    "Frame",
                    {
                        BackgroundTransparency = 1,
                        BorderSizePixel = 0,
                        Size = UDim2.new(1, 0, 0, pageBottomPadding),
                    }
                )
            end

            v5.footer = v6

            return buildListContent(v5)
        end,
        v3
    )
    local v4 = {configs, impressionsTag, sduiContext, configKey, viewportVideoAutoplayController}
    local u183 = React.useMemo(
        function()
            -- Line: 232
            -- upvalues: React (upval), SduiFeedImpressionsDetector (upval), sduiContext (val), configs (val)
            -- upvalues: impressionsTag (val), SduiPoolLayoutStoreWiring (upval), configKey (val)
            -- upvalues: viewportVideoAutoplayController (val), SduiListVideoAutoplay (upval)
            return {
                feedImpressions = React.createElement(
                    SduiFeedImpressionsDetector,
                    {
                        sduiContext = sduiContext,
                        feedItems = configs,
                        impressionsTag = impressionsTag,
                    }
                ),
                poolLayoutStore = React.createElement(
                    SduiPoolLayoutStoreWiring,
                    {configKey = configKey}
                ),
                videoAutoplay = if not viewportVideoAutoplayController then
                    nil
                else
                    React.createElement(
                        SduiListVideoAutoplay,
                        {viewportVideoAutoplayController = viewportVideoAutoplayController}
                    ),
            }
        end,
        v4
    )
    local v5 = {u157, u183}
    v3 = React.useMemo(
        function() -- Line: 249; upvalues: u157 (val), u183 (val), SduiListFeedContextProvider (upval)
            return {
                contentMode = "List",
                content = {
                    items = u157.items,
                    itemSpacing = u157.itemSpacing,
                    sidecarSlot = u183,
                    wrapper = SduiListFeedContextProvider,
                },
            }
        end,
        v5
    )
    v4 = false

    if u21 ~= nil then
        v4 = u21.scrollOnlyProp ~= nil
    end

    if listContent ~= nil and not lacksItemsProp and not v4 then
        return v3
    end

    return nil
end