-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.SduiSharedUtilities.SduiSharedUtilities.SduiListRow
-- Decompile time: 4.49 ms

local SduiSharedUtilities = script:FindFirstAncestor("SduiSharedUtilities")
local Parent = SduiSharedUtilities.Parent
local React = require(Parent.React)
local AppPageShell = require(Parent.AppPageShell)

require(Parent.AppCommonLib)

local SduiCoreSystem = require(Parent.SduiCoreSystem)
local Constants = require(Parent.DiscoveryTypes).Constants
local PageContext = AppPageShell.PageContext
local getSduiComponentWrapper = SduiCoreSystem.getSduiComponentWrapper
local SharedFlags = require(Parent.SharedFlags)
local FFlagSduiCollectionGridRevealRows = SharedFlags.FFlagSduiCollectionGridRevealRows
local FFlagAppPageShellScrollToTopFocus = SharedFlags.FFlagAppPageShellScrollToTopFocus
local FFlagLuaAppSduiHomeFriendCarousel = SharedFlags.FFlagLuaAppSduiHomeFriendCarousel
local SduiFeedItem = require(SduiSharedUtilities.SduiFeedItem)
local SduiVerticalFeedRules = require(SduiSharedUtilities.SduiVerticalFeedRules)

return React.memo(function(a1)
    -- Line: 46
    -- upvalues: React (val), PageContext (val), SduiVerticalFeedRules (val), FFlagSduiCollectionGridRevealRows (val)
    -- upvalues: FFlagAppPageShellScrollToTopFocus (val), Constants (val), FFlagLuaAppSduiHomeFriendCarousel (val)
    -- upvalues: SduiFeedItem (val), getSduiComponentWrapper (val)
    -- types: a1: table
    local u4 = React.useContext(PageContext)
    local config = a1.config
    local index = a1.index
    local refreshSignal = a1.refreshSignal
    local componentType = a1.componentType
    local v1 = {index, componentType}
    local v2 = React.useMemo(
        function() -- Line: 53; upvalues: SduiVerticalFeedRules (upval), index (val), componentType (val)
            return SduiVerticalFeedRules.getChildLocalAnalyticsData(index, componentType)
        end,
        v1
    )
    local startRowGetter = config.startRowGetter
    local v3 = {startRowGetter}
    v1 = React.useMemo(
        function() -- Line: 59; upvalues: startRowGetter (val)
            if startRowGetter ~= nil then
                return {startRow = startRowGetter}
            end

            return nil
        end,
        v3
    )
    local v4 = {config, index, startRowGetter, u4, refreshSignal}
    local v5 = React.useMemo(
        function()
            -- Line: 63
            -- upvalues: startRowGetter (val), index (val), FFlagSduiCollectionGridRevealRows (upval), config (val)
            -- upvalues: FFlagAppPageShellScrollToTopFocus (upval), Constants (upval), u4 (val)
            -- upvalues: FFlagLuaAppSduiHomeFriendCarousel (upval), refreshSignal (val)
            return {
                startRow = if startRowGetter == nil then index else nil,
                setDisplayedRowCount = if not FFlagSduiCollectionGridRevealRows then nil else config.setDisplayedRowCount,
                index = index,
                selectionOrderBase = if not FFlagAppPageShellScrollToTopFocus then
                    nil
                else
                    Constants.SORT_SELECTION_ORDER_BASE
                        + index * Constants.SORT_INDEX_SELECTION_ORDER_MULTIPLIER,
                verticalScrollingFrameRef = u4.verticalScrollingFrameRef,
                scrollViewPositionChangedSignal = u4.scrollViewPositionChangedSignal,
                refreshSignal = if not FFlagLuaAppSduiHomeFriendCarousel then nil else refreshSignal,
            }
        end,
        v4
    )
    local createElement = React.createElement
    local v6 = {
        layoutOrder = index,
        zIndex = SduiVerticalFeedRules.getChildZIndex(config, index),
        index = index,
        impressionsTag = a1.impressionsTag,
        selectionBehaviorLeft = a1.selectionBehaviorLeft,
        selectionBehaviorRight = a1.selectionBehaviorRight,
    }
    v6.defaultFocusRef = if not FFlagAppPageShellScrollToTopFocus then
        nil
    else
        if index ~= 1 then nil else a1.defaultFocusRef

    return createElement(
        SduiFeedItem,
        v6,
        {
            Wrapper = React.createElement(
                getSduiComponentWrapper(config),
                {
                    debugName = a1.debugName,
                    componentConfig = config,
                    sduiContext = a1.sduiContext,
                    localAnalyticsData = v2,
                    extraLocalProps = v5,
                    extraLocalPropSignals = v1,
                }
            ),
        }
    )
end)