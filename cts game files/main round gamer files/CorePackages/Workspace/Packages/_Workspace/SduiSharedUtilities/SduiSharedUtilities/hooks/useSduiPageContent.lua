-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.SduiSharedUtilities.SduiSharedUtilities.hooks.useSduiPageContent
-- Decompile time: 6.29 ms

local SduiSharedUtilities = script:FindFirstAncestor("SduiSharedUtilities")
local Parent = SduiSharedUtilities.Parent
local React = require(Parent.React)
local AppPageShell = require(Parent.AppPageShell)

require(Parent.AppCommonLib)

local SduiCoreSystem = require(Parent.SduiCoreSystem)
local PageContentMode = AppPageShell.PageContentMode
local PageContext = AppPageShell.PageContext
local getSduiComponentWrapper = SduiCoreSystem.getSduiComponentWrapper
local FFlagAppPageShellScrollToTopFocus = require(Parent.SharedFlags).FFlagAppPageShellScrollToTopFocus
local FFlagSduiPageCanvasCollectionLayout = require(Parent.SharedFlags).FFlagSduiPageCanvasCollectionLayout
local useComponentConfig = require(SduiSharedUtilities.hooks.useComponentConfig)
local useComponentLifecycleTiming = require(SduiSharedUtilities.hooks.useComponentLifecycleTiming)
local useMissingRootWarning = require(SduiSharedUtilities.hooks.useMissingRootWarning)
local FFlagDataHydrationAccountReset = require(Parent.SharedFlags).FFlagDataHydrationAccountReset
local FFlagSduiPageListContent = require(Parent.SharedFlags).FFlagSduiPageListContent

require(SduiSharedUtilities.SduiLoadTimer)

local function SduiPageWholeContent(a1)
    -- Line: 36
    -- upvalues: React (val), PageContext (val), FFlagAppPageShellScrollToTopFocus (val)
    -- upvalues: FFlagSduiPageCanvasCollectionLayout (val), getSduiComponentWrapper (val)
    -- types: a1: table
    local u4 = React.useContext(PageContext)
    local verticalScrollingFrameRef = u4.verticalScrollingFrameRef
    local useMemo = React.useMemo
    local v1 = {}
    local refreshSignal = a1.refreshSignal
    local defaultFocusRef = if not FFlagAppPageShellScrollToTopFocus then nil else a1.defaultFocusRef
    v1[1] = u4
    v1[2] = refreshSignal
    v1[3] = defaultFocusRef
    v1[4] = verticalScrollingFrameRef

    return React.createElement(
        getSduiComponentWrapper(a1.config),
        {
            debugName = ("%*-content"):format(a1.debugName),
            componentConfig = a1.config,
            sduiContext = a1.sduiContext,
            localAnalyticsData = a1.localAnalyticsData,
            extraLocalProps = useMemo(
                function()
                    -- Line: 41
                    -- upvalues: verticalScrollingFrameRef (val), u4 (val), a1 (val)
                    -- upvalues: FFlagAppPageShellScrollToTopFocus (upval), FFlagSduiPageCanvasCollectionLayout (upval)
                    return {
                        scrollToSelectionAnimationManagedByParent = true,
                        scrollingFrameRef = verticalScrollingFrameRef,
                        verticalScrollingFrameRef = verticalScrollingFrameRef,
                        scrollViewPositionChangedSignal = u4.scrollViewPositionChangedSignal,
                        refreshSignal = a1.refreshSignal,
                        defaultFocusRef = if not FFlagAppPageShellScrollToTopFocus then nil else a1.defaultFocusRef,
                        disableCollectionLayoutStoreProvider = if not FFlagSduiPageCanvasCollectionLayout then nil else true,
                    }
                end,
                v1
            ),
        }
    )
end

local function buildWholePageContent(a1, a2)
    -- Line: 83
    -- upvalues: React (val), SduiPageWholeContent (val), FFlagAppPageShellScrollToTopFocus (val)
    -- types: a2: table
    return {
        React.createElement(
            SduiPageWholeContent,
            {
                config = a1,
                sduiContext = a2.sduiContext,
                localAnalyticsData = a2.localAnalyticsData,
                debugName = a2.debugName,
                refreshSignal = a2.refreshSignal,
                defaultFocusRef = if not FFlagAppPageShellScrollToTopFocus then nil else a2.defaultFocusRef,
            }
        ),
    }
end

return function(a1)
    -- Line: 96
    -- upvalues: useComponentConfig (val), FFlagDataHydrationAccountReset (val), useMissingRootWarning (val)
    -- upvalues: useComponentLifecycleTiming (val), PageContentMode (val), React (val), buildWholePageContent (val)
    -- upvalues: FFlagSduiPageListContent (val)
    -- types: a1: table
    local u4 = useComponentConfig(a1.configKey, a1.contentIdentifier)

    if FFlagDataHydrationAccountReset then
        useMissingRootWarning(a1.configKey, u4)
    end

    useComponentLifecycleTiming(a1.pageTimer, u4 ~= nil)

    local contentMode = a1.contentMode

    if not contentMode then
        contentMode = PageContentMode.Scroll
    end

    local v1 = {u4, a1, contentMode}
    local v2 = React.useMemo(
        function()
            -- Line: 106
            -- upvalues: u4 (val), contentMode (val), PageContentMode (upval), buildWholePageContent (upval), a1 (val)
            if u4 == nil then
                return nil
            end

            if contentMode == PageContentMode.Scroll then
                return (buildWholePageContent(u4, a1))
            end

            return (buildWholePageContent(u4, a1))
        end,
        v1
    )
    local v3 = {}
    local Scroll = if not FFlagSduiPageListContent then contentMode else PageContentMode.Scroll
    v3.contentMode = Scroll
    v3.content = {contentSlot = v2}

    return v3
end