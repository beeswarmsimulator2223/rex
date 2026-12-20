-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.SduiSharedContent.SduiSharedContent.Components.buildSduiFeedChildren
-- Decompile time: 16.45 ms

local Parent = script:FindFirstAncestor("SduiSharedContent").Parent
local React = require(Parent.React)
local Cryo = require(Parent.Cryo)
local DiscoveryTypes = require(Parent.DiscoveryTypes)
local getSduiComponentWrapper = (require(Parent.SduiCoreSystem)).getSduiComponentWrapper
local SduiFeedItem = require(Parent.SduiSharedUtilities).SduiFeedItem
local getSpacingAfterFeedItem = require(Parent.SduiSharedUtilities).getSpacingAfterFeedItem
local SduiVerticalFeedRules = require(Parent.SduiSharedUtilities).SduiVerticalFeedRules
local SharedFlags = require(Parent.SharedFlags)
local FFlagSduiCollectionGridRevealRows = SharedFlags.FFlagSduiCollectionGridRevealRows
local FFlagAppPageShellScrollToTopFocus = SharedFlags.FFlagAppPageShellScrollToTopFocus
local FFlagSduiIndividualFeedItemSpacing = SharedFlags.FFlagSduiIndividualFeedItemSpacing
local FFlagSduiSamePoolFeedItemSpacing = SharedFlags.FFlagSduiSamePoolFeedItemSpacing
local SORT_INDEX_SELECTION_ORDER_MULTIPLIER = DiscoveryTypes.Constants.SORT_INDEX_SELECTION_ORDER_MULTIPLIER
local u40 = {}

return function(a1)
    -- Line: 56
    -- upvalues: FFlagSduiIndividualFeedItemSpacing (val), SduiVerticalFeedRules (val), getSduiComponentWrapper (val)
    -- upvalues: Cryo (val), u40 (val), FFlagSduiCollectionGridRevealRows (val), FFlagAppPageShellScrollToTopFocus (val)
    -- upvalues: SORT_INDEX_SELECTION_ORDER_MULTIPLIER (val), React (val), getSpacingAfterFeedItem (val)
    -- upvalues: FFlagSduiSamePoolFeedItemSpacing (val), SduiFeedItem (val)
    -- types: a1: table
    local None, createElement_3, extraLocalProps_2, samePoolFeedItemGap, startRowGetter, v1, v2, v3, v4, v5, v6, v7,
        v8, v9, v10, v11, v12, v13, v14, v15, v16
    local v17 = {}
    local sduiContext = a1.sduiContext
    local extraLocalProps = a1.extraLocalProps and a1.extraLocalProps.startRow
    local v18 = if typeof(extraLocalProps) ~= "number" then 1 else extraLocalProps
    local maxConfigs = a1.maxConfigs
    local gapBetweenFeedItems = if not FFlagSduiIndividualFeedItemSpacing then
        nil
    else
        a1.gapBetweenFeedItems
    local gapAfterFirstFeedItem = if not FFlagSduiIndividualFeedItemSpacing then
        nil
    else
        a1.gapAfterFirstFeedItem
    local v19 = nil
    local v20 = nil

    for i, j in a1.configs, v19, v20 do
        if maxConfigs ~= nil and maxConfigs < i then
            break
        end

        v2 = SduiVerticalFeedRules.getChildComponentType(j, sduiContext)

        if v2 then
            v3 = SduiVerticalFeedRules.getChildKey(v1.componentType, i, v2)
            v4 = getSduiComponentWrapper(j)
            v5 = SduiVerticalFeedRules.getChildLocalAnalyticsData(i, v2)
            extraLocalProps_2 = v1.extraLocalProps
            startRowGetter = j.startRowGetter
            v6 = if startRowGetter == nil then nil else {startRow = startRowGetter}
            None = if startRowGetter == nil then v18 + i - 1 else Cryo.None
            v7 = Cryo.Dictionary.join(
                Cryo.Dictionary.join(
                    v1.extraLocalProps or u40,
                    {
                        startRow = None,
                        setDisplayedRowCount = if not FFlagSduiCollectionGridRevealRows then nil else j.setDisplayedRowCount,
                    }
                ),
                {index = i}
            )

            if FFlagAppPageShellScrollToTopFocus and v1.selectionOrderBase ~= nil then
                v7 = Cryo.Dictionary.join(
                    v7,
                    {
                        selectionOrderBase = v1.selectionOrderBase + i * SORT_INDEX_SELECTION_ORDER_MULTIPLIER,
                    }
                )
            end

            v8 = React.createElement(
                v4,
                {
                    debugName = SduiVerticalFeedRules.getChildDebugName(v3, v1.impressionsTag),
                    componentConfig = j,
                    sduiContext = sduiContext,
                    localAnalyticsData = v5,
                    extraLocalProps = v7,
                    extraLocalPropSignals = v6,
                }
            )
            v9 = SduiVerticalFeedRules.getChildLayoutOrder(j, i)
            v10 = SduiVerticalFeedRules.getChildZIndex(j, i)
            v11 = if not v1.negateImpressionIndex then i else -i
            v12 = nil

            if FFlagSduiIndividualFeedItemSpacing then
                v12 = v9 * 2
                samePoolFeedItemGap = if not FFlagSduiSamePoolFeedItemSpacing then
                    nil
                else
                    v1.samePoolFeedItemGap
                v16 = if not FFlagSduiSamePoolFeedItemSpacing then nil else v1.configs[i + 1]
                v13 = getSpacingAfterFeedItem(gapBetweenFeedItems, i, gapAfterFirstFeedItem, samePoolFeedItemGap, v16)

                if v13 ~= nil and v13 > 0 then
                    v14 = ("%*_GapAfter"):format(v3)
                    v17[v14] = (React.createElement(
                        "Frame",
                        {
                            BackgroundTransparency = 1,
                            BorderSizePixel = 0,
                            Size = UDim2.new(1, 0, 0, v13),
                            LayoutOrder = v12 + 1,
                        }
                    ))
                end
            end

            createElement_3 = React.createElement
            v15 = {
                layoutOrder = if not FFlagSduiIndividualFeedItemSpacing then v9 else v12,
                zIndex = v10,
                index = v11,
                impressionsTag = v1.impressionsTag,
                selectionBehaviorLeft = v1.selectionBehaviorLeft,
                selectionBehaviorRight = v1.selectionBehaviorRight,
            }
            v15.defaultFocusRef = if not FFlagAppPageShellScrollToTopFocus then
                nil
            else
                if i ~= 1 then nil else v1.defaultFocusRef
            v17[v3] = (createElement_3(
                SduiFeedItem,
                v15,
                {Item = v8}
            ))
        else
            SduiVerticalFeedRules.reportChildWithoutComponentType(sduiContext, v1.componentType, v1.debugName, i, j)
        end
    end

    return v17
end