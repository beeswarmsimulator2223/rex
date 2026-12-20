-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AvatarWorkshop.AvatarWorkshop.Components.Inventory.InventoryGrid.useInventoryGridViewModel
-- Decompile time: 37.23 ms

local AvatarWorkshop = script:FindFirstAncestor("AvatarWorkshop")
local Parent = AvatarWorkshop.Parent
local React = require(Parent.React)
local Foundation = require(Parent.Foundation)
local SignalsReact = require(Parent.SignalsReact)

require(Parent.DataHydration.AvatarInventory)

local AvatarAssetTypeMappings = require(AvatarWorkshop.Constants.AvatarAssetTypeMappings)
local AvatarCompatibilityState = require(AvatarWorkshop.Enums.AvatarCompatibilityState)
local useAvatarCompatibility = require(AvatarWorkshop.Hooks.useAvatarCompatibility)
local InventoryPagesData = require(AvatarWorkshop.Constants.InventoryPagesData)

require(AvatarWorkshop.Stores.AvatarStateTypes)

local getAvatarStateStore = require(AvatarWorkshop.Stores.Getters.getAvatarStateStore)
local Screens = require(AvatarWorkshop.Navigation.Screens)
local FFlagAXAvatarWorkshopPinning = require(AvatarWorkshop.Flags.FFlagAXAvatarWorkshopPinning)
local FFlagAXAvatarWorkshopOutfitBackgrounds = require(AvatarWorkshop.Flags.FFlagAXAvatarWorkshopOutfitBackgrounds)
local AvatarBackground = if not FFlagAXAvatarWorkshopOutfitBackgrounds then
    nil
else
    require(Parent.DataHydration.AvatarBackground)
local usePinnedOutfitId = require(AvatarWorkshop.Hooks.usePinnedOutfitId)
local useStartSaveAvatarFlow = require(AvatarWorkshop.Hooks.useStartSaveAvatarFlow)
local getInventoryPageStore = require(AvatarWorkshop.Stores.Getters.getInventoryPageStore)
local getUiStateStore = require(AvatarWorkshop.Stores.Getters.getUiStateStore)
local FFlagAvatarWorkshopPreviewAnimations = require(AvatarWorkshop.Flags.FFlagAvatarWorkshopPreviewAnimations)
local getUniverseId = require(AvatarWorkshop.Utils.getUniverseId)
local getEquippedAssetIdsOfTypes = require(AvatarWorkshop.Utils.getEquippedAssetIdsOfTypes)
local getOutfitKind = require(AvatarWorkshop.Utils.getOutfitKind)
local getPreviewAnimationRequest = require(AvatarWorkshop.Utils.getPreviewAnimationRequest)
local getOutfitAvatarState = require(AvatarWorkshop.Utils.getOutfitAvatarState)
local isWearingOutfit = require(AvatarWorkshop.Utils.isWearingOutfit)
local pinEquippedItems = require(AvatarWorkshop.Utils.pinEquippedItems)
local FFlagAvatarWorkshopCompatibilityWarnings = require(AvatarWorkshop.Flags.FFlagAvatarWorkshopCompatibilityWarnings)
local InventoryGridConstants = require(script.Parent.InventoryGridConstants)

require(script.Parent.InventoryGridTypes)

local useTokens = Foundation.Hooks.useTokens
local useSignalState = SignalsReact.useSignalState
local getRbxThumb = Foundation.Utility.getRbxThumb
local ThumbnailSize = Foundation.Enums.ThumbnailSize
local ThumbnailType = Foundation.Enums.ThumbnailType
local assetTypeFromId = AvatarAssetTypeMappings.assetTypeFromId

local function doNothing() -- Line: 77
end

local function getPinnedAssets(a1, a2) -- Line: 85; upvalues: getEquippedAssetIdsOfTypes (val); types: a2: table
    local v1 = {ids = {}, assetTypes = {}}
    local v2 = nil
    local v3 = nil

    for i, j in a2, v2, v3 do
        for k, n in getEquippedAssetIdsOfTypes(
            a1,
            {j}
        ) do
            table.insert(v1.ids, n)

            v1.assetTypes[n] = j
        end
    end

    return v1
end

return function(a1)
    -- Line: 96
    -- upvalues: useTokens (val), getInventoryPageStore (val), useSignalState (val), getUiStateStore (val)
    -- upvalues: getAvatarStateStore (val), FFlagAvatarWorkshopCompatibilityWarnings (val), useAvatarCompatibility (val)
    -- upvalues: useStartSaveAvatarFlow (val), InventoryPagesData (val), Screens (val), React (val)
    -- upvalues: getPinnedAssets (val), FFlagAvatarWorkshopPreviewAnimations (val), getPreviewAnimationRequest (val)
    -- upvalues: FFlagAXAvatarWorkshopPinning (val), usePinnedOutfitId (val), getUniverseId (val)
    -- upvalues: pinEquippedItems (val), InventoryGridConstants (val), doNothing (val), getOutfitKind (val)
    -- upvalues: isWearingOutfit (val), getOutfitAvatarState (val), FFlagAXAvatarWorkshopOutfitBackgrounds (val)
    -- upvalues: AvatarBackground (val), assetTypeFromId (val), getRbxThumb (val), ThumbnailType (val)
    -- upvalues: ThumbnailSize (val), AvatarCompatibilityState (val)
    -- types: a1: table
    local v1, v2
    local pageData = a1.pageData
    local getAssetCardState = a1.getAssetCardState
    local assetTypes = pageData.assetTypes
    local u6 = pageData.showTitles == true
    local v3 = useTokens()
    local u12 = getInventoryPageStore(pageData)
    local u15 = useSignalState(getUiStateStore)
    local u18 = useSignalState(getAvatarStateStore)
    local u21 = useSignalState(u12.getEntries)
    local u24 = useSignalState(u12.getIsFetching)
    local v4 = useSignalState(u12.getDidInitialFetch)
    local v5 = useSignalState(u12.getHasLoadedPage)
    local u33 = useSignalState(u12.getHasFetchError)
    local u36 = useSignalState(u12.getLastPageReached)
    local v6 = useSignalState(u15.getLastMeasuredGridWidth)
    local u42 = useSignalState(u18.getEquippedAssetIds)
    local u45 = useSignalState(u18.getAvatarState)
    local u49 = if not FFlagAvatarWorkshopCompatibilityWarnings then nil else useAvatarCompatibility()
    local fetchNextPage = u12.fetchNextPage
    local u53 = useStartSaveAvatarFlow()
    local u61 = pageData == InventoryPagesData[Screens.Inventory.Avatars]
    local u67 = #u21 > 0
    local v7 = {u67, u24, u33, u36, fetchNextPage}

    React.useEffect(
        function() -- Line: 127; upvalues: u67 (val), u24 (val), u33 (val), u36 (val), fetchNextPage (val)
            if not u67 and not u24 and not u33 and not u36 then
                fetchNextPage()
            end
        end,
        v7
    )

    local u100, u101 = React.useState(function()
        -- Line: 135
        -- upvalues: assetTypes (val), u45 (val), getPinnedAssets (upval)
        if assetTypes and u45 then
            return (getPinnedAssets(u45, assetTypes))
        end

        return nil
    end)
    local v8 = {u100, assetTypes, u45}

    React.useEffect(
        function()
            -- Line: 139
            -- upvalues: u100 (val), assetTypes (val), u45 (val), u101 (val), getPinnedAssets (upval)
            if u100 == nil and assetTypes and u45 then
                u101((getPinnedAssets(u45, assetTypes)))
            end
        end,
        v8
    )

    local u137 = nil

    if FFlagAvatarWorkshopPreviewAnimations then
        local current = React.useRef({}).current
        v1 = {u15, current}

        React.useEffect(
            function() -- Line: 150; upvalues: u15 (val), current (val)
                return function() -- Line: 151; upvalues: u15 (upval), current (upval)
                    u15.clearPreviewAnimationRequest(current)
                end
            end,
            v1
        )

        v1 = {pageData, u15, current}
        u137 = React.useCallback(
            function(a1)
                -- Line: 155
                -- upvalues: getPreviewAnimationRequest (upval), pageData (val), u15 (val), current (val)
                -- types: a1: number?
                local v1 = getPreviewAnimationRequest(pageData, a1)

                if v1 then
                    u15.setPreviewAnimationRequest(v1, current)
                end
            end,
            v1
        )
    end

    local u143 = if not FFlagAXAvatarWorkshopPinning then nil else usePinnedOutfitId(getUniverseId())
    v1 = {u21, u100}
    local u155 = React.useMemo(
        function() -- Line: 167; upvalues: u100 (val), pinEquippedItems (upval), u21 (val)
            if u100 then
                return (pinEquippedItems(u21, u100.ids))
            end

            return u21
        end,
        v1
    )
    local u171 = u155

    if FFlagAXAvatarWorkshopPinning then
        v2 = {u155, u143, u61}
        u171 = React.useMemo(
            function() -- Line: 173; upvalues: u143 (val), u61 (val), u155 (val)
                if u143 ~= nil and u61 then
                    local v1 = {}
                    local v2 = nil
                    local v3 = nil

                    for i, j in u155, v2, v3 do
                        if j.itemType ~= "Outfit" or j.itemId ~= u143 then
                            table.insert(v1, j)
                        else
                            table.insert(v1, 1, j)
                        end
                    end

                    return v1
                end

                return u155
            end,
            v2
        )
    end

    local useMemo_3 = React.useMemo
    v2 = {}
    local v9 = u137
    v2[1] = u171
    v2[2] = u100
    v2[3] = u12
    v2[4] = u18
    v2[5] = u42
    v2[6] = u45
    v2[7] = u61
    v2[8] = u53
    v2[9] = u6
    v2[10] = assetTypes
    v2[11] = getAssetCardState
    v2[12] = v9
    v2[13] = if not FFlagAXAvatarWorkshopPinning then nil else u143
    v2[14] = if not FFlagAvatarWorkshopCompatibilityWarnings then nil else u49
    v1 = useMemo_3(
        function()
            -- Line: 192
            -- upvalues: u171 (ref), u61 (val), InventoryGridConstants (upval), u53 (val), u12 (val), doNothing (upval)
            -- upvalues: FFlagAvatarWorkshopCompatibilityWarnings (upval), getOutfitKind (upval), u45 (val)
            -- upvalues: isWearingOutfit (upval), getOutfitAvatarState (upval), u49 (val), u18 (val)
            -- upvalues: FFlagAXAvatarWorkshopOutfitBackgrounds (upval), AvatarBackground (upval)
            -- upvalues: assetTypeFromId (upval), u100 (val), getAssetCardState (val), u42 (val), assetTypes (val)
            -- upvalues: u137 (ref), getRbxThumb (upval), ThumbnailType (upval), ThumbnailSize (upval), u6 (val)
            -- upvalues: FFlagAXAvatarWorkshopPinning (upval), u143 (val)
            local background, backgroundAsset, isSelected, itemId, onActivated, v1, v2, v3, v4, v5
            local create = table.create
            local v6 = if not u61 then 0 else 1
            local v7 = create(#u171 + v6)

            if u61 then
                table.insert(
                    v7,
                    {
                        image = "",
                        isSelected = false,
                        id = InventoryGridConstants.ADD_NEW_ITEM_ID,
                        onActivated = function() -- Line: 200; upvalues: u53 (upval)
                            u53()
                        end,
                    }
                )
            end

            local v8 = nil
            v6 = nil

            for i, j in u171, v8, v6 do
                itemId = j.itemId
                v5 = u12.getItem(j)
                isSelected = false
                onActivated = doNothing
                v1 = if not FFlagAvatarWorkshopCompatibilityWarnings then nil else false
                v2 = nil

                if j.itemType ~= "Outfit" then
                    local u110 = tonumber(itemId)

                    if not v5 then
                        u119 = if not u100 then nil else u100.assetTypes[itemId]
                    else
                        local u119 = assetTypeFromId[v5.itemCategory.itemSubType]
                    end

                    if not u110 or not u119 then
                        if u110 and u119 then
                            isSelected = u42[u110] == true

                            function onActivated()
                                -- Line: 260
                                -- upvalues: u18 (upval), u110 (val), u119 (val), assetTypes (upval)
                                u18.toggleAsset(u110, u119, assetTypes)
                            end
                        end
                    elseif getAssetCardState then
                        v3 = getAssetCardState(u110)
                        isSelected = v3.isSelected
                        onActivated = v3.onActivated
                    elseif u110 and u119 then
                        isSelected = u42[u110] == true

                        function onActivated()
                            -- Line: 260
                            -- upvalues: u18 (upval), u110 (val), u119 (val), assetTypes (upval)
                            u18.toggleAsset(u110, u119, assetTypes)
                        end
                    end
                else
                    if not v5 then
                        outfitDetail = nil
                    else
                        local outfitDetail = v5.outfitDetail
                    end

                    if v5 and outfitDetail then
                        local u52 = getOutfitKind(v5.itemCategory.itemSubType, outfitDetail)
                        v3 = false

                        if u45 ~= nil then
                            v3 = isWearingOutfit(getOutfitAvatarState(itemId, outfitDetail), u52, u45)
                        end

                        isSelected = v3

                        if FFlagAvatarWorkshopCompatibilityWarnings then
                            v3 = false

                            if u49 ~= nil then
                                v3 = false

                                if u49.isAvatarAffected ~= nil then
                                    v3 = false

                                    if u52 == "EditableAvatar" then
                                        v3 = u49.isAvatarAffected(getOutfitAvatarState(itemId, outfitDetail))
                                    end
                                end
                            end

                            v1 = v3
                        end

                        function onActivated() -- Line: 232; upvalues: u18 (upval), outfitDetail (val), u52 (val)
                            u18.toggleOutfit(outfitDetail, u52)
                        end
                    end

                    if FFlagAXAvatarWorkshopOutfitBackgrounds and outfitDetail then
                        background = outfitDetail.background
                        backgroundAsset = if not background then nil else background.backgroundAsset
                        v4 = if not backgroundAsset then nil else tonumber(backgroundAsset.id)

                        if v4 and v4 > 0 then
                            v2 = AvatarBackground.getAvatarBackgroundImageUrl(v4)
                        end
                    end
                end

                if u137 and onActivated ~= doNothing then
                    local u147 = onActivated

                    if j.itemType ~= "Outfit" then
                        u172 = tonumber(itemId)
                    else
                        local u172 = nil
                    end

                    function onActivated() -- Line: 269; upvalues: u147 (val), u137 (upval), u172 (val)
                        u147()
                        u137(u172)
                    end
                end

                v3 = {}
                v3.id = itemId
                v4 = if j.itemType ~= "Outfit" then
                    getRbxThumb(ThumbnailType.Asset, itemId, ThumbnailSize.Medium)
                else
                    getRbxThumb(ThumbnailType.Outfit, itemId, ThumbnailSize.Medium)
                v3.image = v4
                v3.backgroundImage = v2
                v3.title = if not u6 then nil else if not v5 then nil else v5.itemName
                v3.isSelected = isSelected
                v3.showCompatibilityFlag = v1

                if not FFlagAXAvatarWorkshopPinning then
                    v4 = nil
                else
                    v4 = false

                    if j.itemType == "Outfit" then
                        v4 = u143 == itemId
                    end
                end

                v3.isPinned = v4
                v3.onActivated = onActivated

                table.insert(v7, v3)
            end

            return v7
        end,
        v2
    )
    local v10 = u67 or u61 and v5
    v2 = #v1 > 0
    local v11 = {
        fallbackNumColumns = 5,
        minColumns = 3,
        items = v1,
        tileShape = pageData.tileShape or "Square",
    }
    v11.isLoadingInitialPage = if u24 then
        not v10
    else
        u61 and not v4 and not u33 and not v10
    v11.isLoadingNextPage = u24 and v10
    v11.isEmpty = v4 and u36 and not u24 and not u33 and not v2
    local v12 = u33 and not v10
    v11.hasFetchError = v12
    v11.hasNextPageError = u33 and v10
    v11.minItemWidth = v3.Size.Size_2000
    v11.lastMeasuredGridWidth = v6
    v11.onGridWidthChanged = u15.setLastMeasuredGridWidth
    v11.rowGap = v3.Gap.Medium
    v11.columnGap = v3.Gap.Medium
    v11.contentPaddingY = v3.Padding.Large

    if not FFlagAvatarWorkshopCompatibilityWarnings then
        v12 = nil
    else
        v12 = u61

        if v12 then
            v12 = false

            if u49 ~= nil then
                v12 = u49.state == AvatarCompatibilityState.PresetAvatars
            end
        end
    end

    v11.showPresetBanner = v12
    v11.onEndReached = if not u33 then fetchNextPage else nil
    v11.onRetry = fetchNextPage

    return v11
end