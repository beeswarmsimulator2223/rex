-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.ProfilePlatform.ProfilePlatform.BaseComponents.CollectionGridViews.SquareCollectionGridView
-- Decompile time: 11.23 ms

local ProfilePlatform = script:FindFirstAncestor("ProfilePlatform")
local Parent = ProfilePlatform.Parent
local React = require(Parent.React)
local CollectionViews = require(Parent.CollectionViews)
local CollectionGrid = CollectionViews.CollectionGrid
local CollectionItemSize = CollectionViews.CollectionViewTypes.CollectionItemSize
local useCollectionLayoutParams = CollectionViews.useCollectionLayoutParams
local useCollectionImpressionsSignal = CollectionViews.useCollectionImpressionsSignal
local ScreenSizeImpressionsTracker = (require(Parent.Impressions)).ScreenSizeImpressionsTracker
local useProfileAnalyticsContext = require(ProfilePlatform.Contexts.useProfileAnalyticsContext)
local useDynamicSizeMargin = require(ProfilePlatform.Hooks.useDynamicSizeMargin)
local AppPage = require(Parent.RobloxAppEnums).AppPage
local ProfileCollectionGridConfig = require(script.Parent.ProfileCollectionGridConfig)
local FFlagProfilePlatformEnableImpressions = (require(Parent.SharedFlags)).FFlagProfilePlatformEnableImpressions

return function(a1)
    -- Line: 28
    -- upvalues: React (val), FFlagProfilePlatformEnableImpressions (val), useProfileAnalyticsContext (val)
    -- upvalues: useCollectionImpressionsSignal (val), ProfileCollectionGridConfig (val), useDynamicSizeMargin (val)
    -- upvalues: useCollectionLayoutParams (val), CollectionItemSize (val), CollectionGrid (val)
    -- upvalues: ScreenSizeImpressionsTracker (val), AppPage (val)
    local v1, v2, v3
    local u4, v4 = React.useState(nil)
    local u11 = if not FFlagProfilePlatformEnableImpressions then nil else React.useRef(nil)
    local v5 = if not FFlagProfilePlatformEnableImpressions then nil else useProfileAnalyticsContext()
    local v6 = nil
    local u25 = nil

    if FFlagProfilePlatformEnableImpressions then
        local v7, v8 = useCollectionImpressionsSignal(v5.scrollViewPositionChangedSignal)
        v6 = v7
        u25 = v8
    end

    local v9 = {u4}
    React.useEffect(
        function() -- Line: 39; upvalues: a1 (val), u4 (val), FFlagProfilePlatformEnableImpressions (upval), u11 (val)
            if a1.setForwardRef then
                a1.setForwardRef(u4)
            end

            if FFlagProfilePlatformEnableImpressions then
                u11.current = u4
            end
        end,
        v9
    )

    local maxNumRows = a1.maxNumRows or ProfileCollectionGridConfig.Constants.DEFAULT_MAX_NUM_ROWS
    v9, v1 = useDynamicSizeMargin()
    local v10 = useCollectionLayoutParams(
        CollectionItemSize.Small,
        u4,
        false,
        {sideMargin = 0}
    )

    if not FFlagProfilePlatformEnableImpressions then
        v2 = nil
    else
        local useCallback = React.useCallback
        local v11 = {a1.onContainerSizeChanged, u25}
        v2 = useCallback(
            function(a1_2) -- Line: 58; upvalues: a1 (val), u25 (ref); types: a1_2: userdata
                if a1.onContainerSizeChanged then
                    a1.onContainerSizeChanged(a1_2)
                end

                u25()
            end,
            v11
        )
    end

    if not FFlagProfilePlatformEnableImpressions then
        v3 = nil
    else
        local useCallback_2 = React.useCallback
        local v12 = {a1.onViewableItemsChanged, u25}
        v3 = useCallback_2(
            function(a1_2, a2) -- Line: 67; upvalues: a1 (val), u25 (ref); types: a1_2: number, a2: number
                if a1.onViewableItemsChanged then
                    a1.onViewableItemsChanged(a1_2, a2)
                end

                u25()
            end,
            v12
        )
    end

    local createElement = React.createElement
    local v13 = {
        Size = UDim2.new(1, 0, 0, 0),
        AutomaticSize = Enum.AutomaticSize.Y,
        BackgroundTransparency = 1,
        LayoutOrder = a1.layoutOrder,
        [React.Change.AbsoluteSize] = v1,
    }
    local v14 = {}
    local createElement_2 = React.createElement
    local v15 = {
        columnGap = v10.columnGap,
        containerRef = v4,
        getItemHeight = a1.getItemHeight,
        headerButtonText = a1.headerButtonText,
        hideHeaderButton = a1.hideHeaderButton,
        items = a1.items,
        LayoutOrder = a1.layoutOrder,
        maxNumRows = maxNumRows,
    }
    local numColumns = a1.overrides and a1.overrides.numColumns or v10.numColumns
    v15.numColumns = numColumns
    v15.onActivateHeader = a1.onActivateHeader
    v15.onActivateInfoIcon = a1.onActivateInfoIcon
    v15.onContainerSizeChanged = if not FFlagProfilePlatformEnableImpressions then
        a1.onContainerSizeChanged
    else
        v2
    v15.onViewableItemsChanged = if not FFlagProfilePlatformEnableImpressions then
        a1.onViewableItemsChanged
    else
        v3
    v15.verticalScrollingFrameRef = a1.verticalScrollingFrameRef
    v15.renderItem = a1.renderItem
    v15.sideMargin = v9
    v15.subtitle = a1.subtitle
    v15.title = a1.title
    v15.tooltipInfoText = a1.tooltipInfoText
    v15.verticalPadding = v10.verticalPadding
    v14.CollectionGrid = createElement_2(CollectionGrid, v15)
    v14.ScreenSizeImpressionsTracker = if not FFlagProfilePlatformEnableImpressions
        or not a1.impressionsTag or not a1.sendImpressions then
        nil
    else
        React.createElement(
            ScreenSizeImpressionsTracker,
            {
                pageContext = AppPage.ProfilePlatform,
                parentRef = u11,
                impressionsTag = a1.impressionsTag,
                scrollViewPositionChangedSignal = v6,
                sendImpressions = a1.sendImpressions,
            }
        )

    return (createElement("Frame", v13, v14))
end