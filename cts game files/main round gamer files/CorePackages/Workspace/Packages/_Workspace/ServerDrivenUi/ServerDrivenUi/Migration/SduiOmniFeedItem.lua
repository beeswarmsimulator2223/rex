-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.ServerDrivenUi.ServerDrivenUi.Migration.SduiOmniFeedItem
-- Decompile time: 7.09 ms

local ServerDrivenUi = script:FindFirstAncestor("ServerDrivenUi")
local Parent = ServerDrivenUi.Parent
local ArgCheck = require(Parent.ArgCheck)
local React = require(Parent.React)
local OmniFeedPropsKey = (require(Parent.DiscoveryTypes)).OmniFeedPropsKey
local usePageSideMargin = require(Parent.CollectionViews).usePageSideMargin
local AppPage = require(Parent.RobloxAppEnums).AppPage
local SduiCoreSystem = require(Parent.SduiCoreSystem)
local SduiErrors = SduiCoreSystem.SduiErrors
local getSduiComponentWrapper = SduiCoreSystem.getSduiComponentWrapper
local FIntLuaAppDelayImpressionsMaxUpdates = require(Parent.SharedFlags).FIntLuaAppDelayImpressionsMaxUpdates
local FFlagLuaAppCompositionAlways = require(Parent.SharedFlags).FFlagLuaAppCompositionAlways
local u43 = (game:DefineFastInt("SduiOmniFeedItemLogDelayMs", 500)) / 1000
local useSduiItemCollectionSignal = require(ServerDrivenUi.DataStore.useSduiItemCollectionSignal)

return React.memo(function(a1)
    -- Line: 46
    -- upvalues: OmniFeedPropsKey (val), FFlagLuaAppCompositionAlways (val), ArgCheck (val), React (val)
    -- upvalues: usePageSideMargin (val), AppPage (val), useSduiItemCollectionSignal (val), u43 (val), SduiErrors (val)
    -- upvalues: getSduiComponentWrapper (val), FIntLuaAppDelayImpressionsMaxUpdates (val)
    -- types: a1: table
    local sduiConfig
    local appPage = a1[OmniFeedPropsKey].appPage
    local feedItemStartRow = a1[OmniFeedPropsKey].feedItemStartRow
    local verticalScrollingFrameRef = a1[OmniFeedPropsKey].verticalScrollingFrameRef
    local scrollViewPositionChangedSignal = a1[OmniFeedPropsKey].scrollViewPositionChangedSignal
    local sduiContext = a1[OmniFeedPropsKey].sduiContext
    local selectionOrderBase = a1[OmniFeedPropsKey].selectionOrderBase
    local appCompositionEnabled = if not FFlagLuaAppCompositionAlways then
        a1[OmniFeedPropsKey].appCompositionEnabled
    else
        true

    ArgCheck.assert(appPage ~= nil, "appPage must exist")
    ArgCheck.assert(a1.topicId ~= nil, "topicId id must exist")
    ArgCheck.assert(a1.sortIndex ~= nil, "sortIndex id must exist")

    local u57 = React.useRef(false)
    React.useEffect(
        function() -- Line: 62; upvalues: u57 (val)
            u57.current = true
            return function() -- Line: 64; upvalues: u57 (upval)
                u57.current = false
            end
        end,
        {}
    )

    local u71 = if FFlagLuaAppCompositionAlways then
        nil
    else
        usePageSideMargin(verticalScrollingFrameRef.current)
    local useMemo = React.useMemo
    local v1 = {appPage, a1.searchUuid}
    local v2 = useSduiItemCollectionSignal(
        appPage,
        a1.topicId,
        a1.sortIndex,
        (useMemo(
            function() -- Line: 72; upvalues: appPage (val), AppPage (upval), a1 (val)
                if appPage == AppPage.SearchPage and a1.searchUuid then
                    return (("%*_%*"):format(appPage, a1.searchUuid))
                end

                return nil
            end,
            v1
        ))
    )

    if not v2 then
        sduiConfig = nil
    else
        sduiConfig = v2.sduiConfig

        if not sduiConfig then
            sduiConfig = nil
        end
    end

    local useMemo_2 = React.useMemo
    local v3 = {a1.sortIndex}
    local u100 = useMemo_2(
        function() -- Line: 83; upvalues: a1 (val)
            return {collectionPosition = a1.sortIndex}
        end,
        v3
    )
    local u105 = ("SduiOmniFeedItem-%*"):format(a1.topicId)
    local u110 = React.useRef(sduiConfig)
    u110.current = sduiConfig

    if sduiConfig == nil then
        task.delay(
            u43,
            function()
                -- Line: 94
                -- upvalues: u57 (val), u110 (val), sduiContext (val), SduiErrors (upval), u105 (val), a1 (val)
                if u57.current and u110.current == nil then
                    sduiContext.dependencies.logger.reportError(
                        SduiErrors.SduiErrorType.NilComponentConfig,
                        {
                            name = u105,
                            message = ("Unable to render omni feed item for sdui. CollectionId: %*"):format(a1.topicId),
                        },
                        sduiContext.appPage
                    )
                end
            end
        )
    end

    return (React.useMemo(
        function()
            -- Line: 106
            -- upvalues: sduiConfig (val), getSduiComponentWrapper (upval), React (upval), u105 (val), sduiContext (val)
            -- upvalues: scrollViewPositionChangedSignal (val), verticalScrollingFrameRef (val), a1 (val)
            -- upvalues: appCompositionEnabled (val), u71 (val), feedItemStartRow (val)
            -- upvalues: FIntLuaAppDelayImpressionsMaxUpdates (upval), selectionOrderBase (val), u100 (val)
            if sduiConfig == nil then
                return nil
            end

            return React.createElement(
                getSduiComponentWrapper(sduiConfig),
                {
                    debugName = u105,
                    componentConfig = sduiConfig,
                    sduiContext = sduiContext,
                    extraLocalProps = {
                        scrollViewPositionChangedSignal = scrollViewPositionChangedSignal,
                        verticalScrollingFrameRef = verticalScrollingFrameRef,
                        index = a1.sortIndex,
                        collectionPosition = a1.sortIndex,
                        pageSideMargin = if not appCompositionEnabled then u71 else nil,
                        startRow = feedItemStartRow,
                        numUpdatesToDelayImpressions = FIntLuaAppDelayImpressionsMaxUpdates,
                        selectionOrderBase = selectionOrderBase,
                        appCompositionEnabled = appCompositionEnabled,
                    },
                    localAnalyticsData = u100,
                }
            )
        end,
        {
            sduiConfig,
            u105,
            u100,
            feedItemStartRow,
            u71,
            a1.topicId,
            a1.sortIndex,
            scrollViewPositionChangedSignal,
            verticalScrollingFrameRef,
            sduiContext,
            selectionOrderBase,
        }
    ))
end)