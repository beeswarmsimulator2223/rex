-- Script path: game:GetService("CoreGui").RobloxGui.Modules.InspectAndBuy.Components.InspectAndBuyBaseContainer
-- Decompile time: 16.15 ms

local CorePackages = game:GetService("CorePackages")
local GuiService = game:GetService("GuiService")
local CoreGui = game:GetService("CoreGui")
local Parent = script.Parent.Parent
local React = require(CorePackages.Packages.React)
local AvatarExperienceFlags = require(CorePackages.Workspace.Packages.AvatarExperienceFlags)
local AvatarViewport = require(Parent.Components.AvatarViewport)
local AvatarExperienceInspectAndBuy = require(CorePackages.Workspace.Packages.AvatarExperienceInspectAndBuy)
local PopoverFocusRestorationContext = (require(CorePackages.Workspace.Packages.AvatarExperienceTimedOptions)).PopoverFocusRestorationContext
local useViewBreakpoints = AvatarExperienceInspectAndBuy.Hooks.useViewBreakpoints
local ResponsivePanelLayout = AvatarExperienceInspectAndBuy.Components.ResponsivePanelLayout
local useResponsivePanelLayoutProps = AvatarExperienceInspectAndBuy.Hooks.useResponsivePanelLayoutProps
local applyTryOnItemToHumanoidDescription = AvatarExperienceInspectAndBuy.Utils.applyTryOnItemToHumanoidDescription
local useInspectAndBuyFocusNavigation = AvatarExperienceInspectAndBuy.Hooks.useInspectAndBuyFocusNavigation
local buildBulkPurchaseAnalyticsPayload = AvatarExperienceInspectAndBuy.Utils.buildBulkPurchaseAnalyticsPayload
local UpdateBulkPuchaseResults = require(Parent.Actions.UpdateBulkPuchaseResults)
local GetProductInfo = require(Parent.Thunks.GetProductInfo)
local GetFavoriteForAsset = require(Parent.Thunks.GetFavoriteForAsset)
local GetFavoriteForBundle = require(Parent.Thunks.GetFavoriteForBundle)
local CreateFavoriteForAsset = require(Parent.Thunks.CreateFavoriteForAsset)
local DeleteFavoriteForAsset = require(Parent.Thunks.DeleteFavoriteForAsset)
local CreateFavoriteForBundle = require(Parent.Thunks.CreateFavoriteForBundle)
local DeleteFavoriteForBundle = require(Parent.Thunks.DeleteFavoriteForBundle)
local PromptPurchase = require(Parent.Thunks.PromptPurchase)
local GetItemDetails = require(Parent.Thunks.GetItemDetails)
local GetPlusExclusiveItemDetails = require(Parent.Thunks.GetPlusExclusiveItemDetails)
local RoactUtils = require(CorePackages.Workspace.Packages.RoactUtils)
local useDispatch = RoactUtils.Hooks.RoactRodux.useDispatch
local useSelector = RoactUtils.Hooks.RoactRodux.useSelector
local ItemTypeEnum = require(CorePackages.Workspace.Packages.AvatarExperienceModel).Enums.ItemTypeEnum
local OpenOverlay = require(Parent.Actions.OpenOverlay)
local Overlay = require(Parent.Enums.Overlay)
local Overlay_2 = require(Parent.Components.Overlay)
local useUnifiedEventListenerInExperience = require(CorePackages.Workspace.Packages.AvatarExperienceAnalytics).useUnifiedEventListener.useUnifiedEventListenerInExperience
local Signals = require(CorePackages.Packages.Signals)
local useSignalState = require(CorePackages.Packages.SignalsReact).useSignalState
local AvatarBackground = require(CorePackages.Workspace.Packages.DataHydration.AvatarBackground)
local Foundation = require(CorePackages.Packages.Foundation)
local useTokens = Foundation.Hooks.useTokens
local Modules = CoreGui.RobloxGui.Modules
local Theme = require(Modules.Settings.Theme)
local Constants = require(Modules.TopBar.Constants)
local tutils = require(CorePackages.Packages.tutils)
local u175 = game:DefineFastFlag("EnableAvatarViewportAutoRotation", false)
local u181 = game:DefineFastInt("AXViewportCameraFieldOfView", 68)
local FFlagAXEnableBatchItemDetailsFetchV2 = AvatarExperienceFlags.FFlagAXEnableBatchItemDetailsFetchV2
local FFlagAXEnableInspectAndBuyFocusNavigation = AvatarExperienceFlags.FFlagAXEnableInspectAndBuyFocusNavigation
local FFlagAXInspectAndBuyAvatarBackground = AvatarExperienceFlags.FFlagAXInspectAndBuyAvatarBackground
local FFlagAXIaBPlusExclusiveUpsell = AvatarExperienceFlags.FFlagAXIaBPlusExclusiveUpsell
local RobloxSubscriptionPurchaseApp = require(CorePackages.Workspace.Packages.RobloxSubscriptionPurchaseApp)
local ItemSelectionStoreContext = AvatarExperienceInspectAndBuy.Contexts.ItemSelectionStoreContext
local Provider = ItemSelectionStoreContext.Provider
local useItemSelectionStore = ItemSelectionStoreContext.useItemSelectionStore

local function u195(a1) -- Line: 87
    return a1.assets
end

local function u196(a1) -- Line: 91
    return a1.collectibleResellableInstances
end

local function u197(a1) -- Line: 95
    return a1.bundles
end

local function useAvatarBackgroundImageUrl(a1)
    -- Line: 99
    -- upvalues: React (val), AvatarBackground (val), Signals (val), useSignalState (val)
    -- types: a1: number?
    return useSignalState(
        (React.useMemo(
            function() -- Line: 100; upvalues: a1 (val), AvatarBackground (upval), Signals (upval)
                local u8 = if a1 == nil then
                    nil
                else
                    AvatarBackground.getAvatarBackgroundStore(false).getAndFetchAvatarBackground(a1)
                return Signals.createComputed(function(a1) -- Line: 104; upvalues: u8 (val), AvatarBackground (upval)
                    local v1 = u8 and u8.data(a1)
                    local assetId = v1 and v1.assetId

                    if assetId then
                        return (AvatarBackground.getAvatarBackgroundImageUrl(assetId))
                    end

                    return nil
                end)
            end,
            {a1}
        ))
    )
end

local function useRefetchPlusExclusiveItemsOnSubscriptionChange(a1, a2)
    -- Line: 117
    -- upvalues: useSignalState (val), RobloxSubscriptionPurchaseApp (val), React (val)
    -- upvalues: GetPlusExclusiveItemDetails (val)
    -- types: a1: table?, a2: function
    local u8 = useSignalState(RobloxSubscriptionPurchaseApp.RobloxSubscriptionSignals.get().getHasRobloxSubscription)
    local u12 = React.useRef(u8)
    local v1 = {u8, a1, a2}

    React.useEffect(
        function()
            -- Line: 127
            -- upvalues: u12 (val), u8 (val), a1 (val), a2 (val), GetPlusExclusiveItemDetails (upval)
            if u12.current ~= u8 and a1 ~= nil then
                local v1 = {}

                for i, j in a1 do
                    if j.isPlusExclusive then
                        table.insert(v1, i)
                    end
                end

                u12.current = u8

                if #v1 > 0 then
                    a2(GetPlusExclusiveItemDetails(v1))
                end
            end
        end,
        v1
    )
end

local function InspectAndBuyBaseContainer(a1)
    -- Line: 144
    -- upvalues: useViewBreakpoints (val), Constants (val), useTokens (val), useDispatch (val)
    -- upvalues: useItemSelectionStore (val), useSignalState (val), useSelector (val), u195 (val), tutils (val)
    -- upvalues: u196 (val), u197 (val), FFlagAXInspectAndBuyAvatarBackground (val), useAvatarBackgroundImageUrl (val)
    -- upvalues: FFlagAXIaBPlusExclusiveUpsell (val), useRefetchPlusExclusiveItemsOnSubscriptionChange (val)
    -- upvalues: React (val), GuiService (val), UpdateBulkPuchaseResults (val), ItemTypeEnum (val)
    -- upvalues: buildBulkPurchaseAnalyticsPayload (val), GetItemDetails (val), GetFavoriteForAsset (val)
    -- upvalues: GetProductInfo (val), FFlagAXEnableBatchItemDetailsFetchV2 (val), GetFavoriteForBundle (val)
    -- upvalues: DeleteFavoriteForAsset (val), CreateFavoriteForAsset (val), DeleteFavoriteForBundle (val)
    -- upvalues: CreateFavoriteForBundle (val), OpenOverlay (val), Overlay (val), PromptPurchase (val)
    -- upvalues: applyTryOnItemToHumanoidDescription (val), AvatarViewport (val), u175 (val), u181 (val)
    -- upvalues: useResponsivePanelLayoutProps (val), useUnifiedEventListenerInExperience (val)
    -- upvalues: FFlagAXEnableInspectAndBuyFocusNavigation (val), useInspectAndBuyFocusNavigation (val)
    -- upvalues: Foundation (val), Theme (val), ResponsivePanelLayout (val), Overlay_2 (val)
    -- upvalues: PopoverFocusRestorationContext (val)
    local v1 = useViewBreakpoints(Constants.TopBarHeight)
    local v2 = useTokens()
    local u8 = useDispatch()
    local u13 = useSignalState(useItemSelectionStore().getItemDataMap)
    local u18 = useSelector(u195, tutils.deepEqual)
    local u23 = useSelector(u196, tutils.deepEqual)
    local u28 = useSelector(u197, tutils.deepEqual)
    local v3 = nil

    if FFlagAXInspectAndBuyAvatarBackground then
        v3 = useAvatarBackgroundImageUrl(a1.playerId)
    end

    if FFlagAXIaBPlusExclusiveUpsell then
        useRefetchPlusExclusiveItemsOnSubscriptionChange(u18, u8)
    end

    local v4 = React.useCallback(
        function() -- Line: 168; upvalues: GuiService (upval)
            GuiService:CloseInspectMenu()
        end,
        {}
    )
    local useCallback_2 = React.useCallback
    local v5 = {u8, u18, u28, u23, u13, a1.analytics.reportPurchaseSuccessUnifiedEvent}
    local v6 = useCallback_2(
        function(a1_2, a2, a3)
            -- Line: 176
            -- upvalues: u8 (val), UpdateBulkPuchaseResults (upval), ItemTypeEnum (upval), u13 (val)
            -- upvalues: buildBulkPurchaseAnalyticsPayload (upval), u18 (val), u28 (val), u23 (val), a1 (val)
            -- upvalues: GetItemDetails (upval)
            local Asset, Asset_2, id, v1, v2, v3
            u8(UpdateBulkPuchaseResults(a3))

            local v4 = nil
            local v5 = nil

            for i, j in a3.Items, v4, v5 do
                if j.status == Enum.MarketplaceItemPurchaseStatus.Success then
                    v3 = j.type == Enum.MarketplaceProductType.AvatarAsset
                    id = j.id
                    Asset = if not v3 then
                        Enum.AvatarItemType.Bundle
                    else
                        Enum.AvatarItemType.Asset
                    Asset_2 = if not v3 then ItemTypeEnum.Bundle else ItemTypeEnum.Asset
                    v1 = u13[tostring(id)]
                    v2 = buildBulkPurchaseAnalyticsPayload({
                        itemId = tostring(id),
                        itemType = Asset_2,
                        assetsMap = u18,
                        bundlesMap = u28,
                        collectibleResellableInstances = u23,
                        storedData = v1,
                    })

                    if v2 then
                        a1.analytics.reportPurchaseSuccessUnifiedEvent(Asset_2, id, v2)
                    end

                    u8(GetItemDetails(id, Asset))
                end
            end
        end,
        v5
    )
    local v7 = {u8}
    local v8 = React.useCallback(
        function(a1)
            -- Line: 222
            -- upvalues: ItemTypeEnum (upval), u8 (val), GetFavoriteForAsset (upval), GetProductInfo (upval)
            -- upvalues: FFlagAXEnableBatchItemDetailsFetchV2 (upval), GetItemDetails (upval)
            -- upvalues: GetFavoriteForBundle (upval)
            if a1.itemType ~= ItemTypeEnum.Asset then
                if a1.itemType == ItemTypeEnum.Bundle then
                    u8(GetFavoriteForBundle(a1.id))
                end

                return
            end

            u8(GetFavoriteForAsset(a1.id))
            u8(GetProductInfo(a1.id))

            if not FFlagAXEnableBatchItemDetailsFetchV2 then
                return
            end

            u8(GetItemDetails(a1.id, Enum.AvatarItemType.Asset))
        end,
        v7
    )
    local v9 = {u8}
    v5 = React.useCallback(
        function(a1, a2)
            -- Line: 241
            -- upvalues: ItemTypeEnum (upval), u8 (val), DeleteFavoriteForAsset (upval), CreateFavoriteForAsset (upval)
            -- upvalues: DeleteFavoriteForBundle (upval), CreateFavoriteForBundle (upval)
            -- types: a2: boolean
            if a1.itemType == ItemTypeEnum.Asset then
                if a2 then
                    u8(DeleteFavoriteForAsset(a1.id))
                    return
                end

                u8(CreateFavoriteForAsset(a1.id))

                return
            end

            if a1.itemType == ItemTypeEnum.Bundle then
                if a2 then
                    u8(DeleteFavoriteForBundle(a1.id))
                    return
                end

                u8(CreateFavoriteForBundle(a1.id))
            end
        end,
        v9
    )
    local v10 = {u8}
    v7 = React.useCallback(
        function(a1) -- Line: 257; upvalues: u8 (val), OpenOverlay (upval), Overlay (upval)
            u8(OpenOverlay(Overlay.AttributionTraversal, a1))
        end,
        v10
    )
    local useCallback_6 = React.useCallback
    local v11 = {a1.localPlayerModel}
    v10 = useCallback_6(
        function(a1_2)
            -- Line: 316
            -- upvalues: a1 (val), applyTryOnItemToHumanoidDescription (upval), React (upval), AvatarViewport (upval)
            -- upvalues: u175 (upval), u181 (upval)
            if a1.localPlayerModel and a1.localPlayerModel.Humanoid then
                local v1 = a1.localPlayerModel.Humanoid.HumanoidDescription:Clone()
                applyTryOnItemToHumanoidDescription(a1_2, v1)

                return React.createElement(
                    AvatarViewport,
                    {
                        visible = true,
                        backgroundTransparency = 1,
                        resetCameraAndAutoRotationOnModelChange = true,
                        size = UDim2.new(1, 0, 1, 0),
                        position = UDim2.new(0.5, 0, 0.5, 0),
                        humanoidDescription = v1,
                        model = a1.localPlayerModel,
                        disableAutoRotation = not u175,
                        offsetOptions = {
                            defaultCameraOffset = CFrame.new(0, 0.5, -5),
                            toolOffset = CFrame.new(0, 2, -8),
                        },
                        cameraFieldOfView = u181,
                    }
                )
            end

            return nil
        end,
        v11
    )
    local v12 = useResponsivePanelLayoutProps({
        onInspectMenuClosed = v4,
        onBulkPurchaseFinished = v6,
        onItemDetailsOpened = v8,
        onToggleFavorite = v5,
        openAttributionOverlay = v7,
        onPromptPurchase = function(a1, a2, a3, a4, a5, a6, a7) -- Line: 294; upvalues: u8 (val), PromptPurchase (upval)
            u8(PromptPurchase(a1, a2, a3, a4, a5, a6, a7))
        end,
        renderTryOnViewport = v10,
        localPlayerModel = a1.localPlayerModel,
        analytics = a1.analytics,
        avatarBackgroundImageUrl = v3,
    })

    useUnifiedEventListenerInExperience()

    if not FFlagAXEnableInspectAndBuyFocusNavigation then
        return (React.createElement(
            Foundation.View,
            {
                Size = v1.OverlaySize,
                Position = v1.OverlayPosition,
                backgroundStyle = v2.Color.Common.Shadow,
                stateLayer = {affordance = Foundation.Enums.StateLayerAffordance.None},
                onActivated = function() -- Line: 420; upvalues: GuiService (upval)
                    GuiService:CloseInspectMenu()
                end,
            },
            {
                ContainerView = React.createElement(
                    Foundation.View,
                    {
                        ClipsDescendants = true,
                        AnchorPoint = v1.ContainerAnchorPoint,
                        Size = v1.ContainerSize,
                        Position = v1.ContainerPosition,
                        backgroundStyle = {
                            Color3 = Theme.color("MenuContainer"),
                            Transparency = (Theme.transparency("MenuContainer", 1)) * GuiService.PreferredTransparency,
                        },
                        stateLayer = {affordance = Foundation.Enums.StateLayerAffordance.None},
                        onActivated = function() -- Line: 436
                        end,
                    },
                    {
                        UICorner = React.createElement(
                            "UICorner",
                            {CornerRadius = Theme.DefaultCornerRadius}
                        ),
                        ResponsivePanelLayout = React.createElement(ResponsivePanelLayout, v12),
                    }
                ),
                Overlay = React.createElement(Overlay_2),
            }
        ))
    end

    v11 = useInspectAndBuyFocusNavigation()

    return (React.createElement(
        PopoverFocusRestorationContext.Provider,
        {value = true},
        {
            InspectAndBuyContent = React.createElement(
                "Frame",
                {
                    BackgroundTransparency = 1,
                    BorderSizePixel = 0,
                    ref = v11.setFocusRef,
                    Size = UDim2.fromScale(1, 1),
                    SelectionGroup = v11.focusNavigationProps.SelectionGroup,
                    SelectionBehaviorDown = v11.focusNavigationProps.SelectionBehaviorDown,
                    SelectionBehaviorLeft = v11.focusNavigationProps.SelectionBehaviorLeft,
                    SelectionBehaviorRight = v11.focusNavigationProps.SelectionBehaviorRight,
                    SelectionBehaviorUp = v11.focusNavigationProps.SelectionBehaviorUp,
                },
                {
                    Content = React.createElement(
                        Foundation.View,
                        {
                            Size = v1.OverlaySize,
                            Position = v1.OverlayPosition,
                            backgroundStyle = v2.Color.Common.Shadow,
                            stateLayer = {affordance = Foundation.Enums.StateLayerAffordance.None},
                            onActivated = function() -- Line: 377; upvalues: GuiService (upval)
                                GuiService:CloseInspectMenu()
                            end,
                        },
                        {
                            ContainerView = React.createElement(
                                Foundation.View,
                                {
                                    ClipsDescendants = true,
                                    AnchorPoint = v1.ContainerAnchorPoint,
                                    Size = v1.ContainerSize,
                                    Position = v1.ContainerPosition,
                                    backgroundStyle = {
                                        Color3 = Theme.color("MenuContainer"),
                                        Transparency = (Theme.transparency("MenuContainer", 1))
                                            * GuiService.PreferredTransparency,
                                    },
                                    stateLayer = {
                                        affordance = Foundation.Enums.StateLayerAffordance.None,
                                    },
                                    onActivated = function() -- Line: 393
                                    end,
                                },
                                {
                                    UICorner = React.createElement(
                                        "UICorner",
                                        {CornerRadius = Theme.DefaultCornerRadius}
                                    ),
                                    ResponsivePanelLayout = React.createElement(ResponsivePanelLayout, v12),
                                }
                            ),
                            Overlay = React.createElement(Overlay_2),
                        }
                    ),
                }
            ),
        }
    ))
end

return function(a1) -- Line: 448; upvalues: React (val), Provider (val), InspectAndBuyBaseContainer (val)
    return React.createElement(
        Provider,
        {},
        {Inner = React.createElement(InspectAndBuyBaseContainer, a1)}
    )
end