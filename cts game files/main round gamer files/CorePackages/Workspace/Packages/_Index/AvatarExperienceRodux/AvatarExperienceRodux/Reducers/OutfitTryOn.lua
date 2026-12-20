-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.AvatarExperienceRodux.AvatarExperienceRodux.Reducers.OutfitTryOn
-- Decompile time: 52.49 ms

local v1
local AvatarExperienceRodux = script:FindFirstAncestor("AvatarExperienceRodux")
local Parent = AvatarExperienceRodux.Parent
local Rodux = require(Parent.Rodux)
local Cryo = require(Parent.Cryo)
local AvatarExperienceModel = require(Parent.AvatarExperienceModel)
local AvatarExperienceFlags = require(Parent.AvatarExperienceFlags)
local AvatarExperienceCommon = require(Parent.AvatarExperienceCommon)
local tutils = require(Parent.tutils)

require(AvatarExperienceRodux.Types.RoduxTypes)
require(AvatarExperienceRodux.Types.OutfitTryOn)

local TryOnLooksOutfit = require(AvatarExperienceRodux.Actions.TryOnLooksOutfit)
local ToggleTryOn = require(AvatarExperienceRodux.Actions.ToggleTryOn)
local TryOnColorUpdated = require(AvatarExperienceRodux.Actions.TryOnColorUpdated)
local SetEquippedInTryOnManager = require(AvatarExperienceRodux.Actions.SetEquippedInTryOnManager)
local SetSelectedTimedOption = require(AvatarExperienceRodux.Actions.SetSelectedTimedOption)
local RemoveUnselectedItemsFromTryOn = require(AvatarExperienceRodux.Actions.RemoveUnselectedItemsFromTryOn)
local RemoveFromTryOn = require(AvatarExperienceRodux.Actions.RemoveFromTryOn)
local RemoveLook = require(AvatarExperienceRodux.Actions.RemoveLook)
local RemoveLookFromTryOn = require(AvatarExperienceRodux.Actions.RemoveLookFromTryOn)
local RemoveLookItemsFromTryOn = require(AvatarExperienceRodux.Actions.RemoveLookItemsFromTryOn)
local ReceivedBundleInfoForTryOn = require(AvatarExperienceRodux.Actions.ReceivedBundleInfoForTryOn)
local ClearTryOns = require(AvatarExperienceRodux.Actions.ClearTryOns)
local SetBackgroundPreview = require(AvatarExperienceRodux.Actions.SetBackgroundPreview)
local SetOrderForTryOns = require(AvatarExperienceRodux.Actions.SetOrderForTryOns)
local AddSelectedBundleInfo = require(AvatarExperienceRodux.Actions.AddSelectedBundleInfo)
local SetOutfitTryOns = require(AvatarExperienceRodux.Actions.SetOutfitTryOns)
local SetAccessoryAdjustments = require(AvatarExperienceRodux.Actions.SetAccessoryAdjustments)
local ReducerUtils = require(AvatarExperienceRodux.Utils.ReducerUtils)
local TryOnClassicHeadShape = require(AvatarExperienceRodux.Actions.TryOnClassicHeadShape)
local NavigatedToNonTryOnPage = require(AvatarExperienceRodux.Actions.NavigatedToNonTryOnPage)
local NavigatedToTryOnPage = require(AvatarExperienceRodux.Actions.NavigatedToTryOnPage)
local DefaultTryOnBodyColorsToggled = require(AvatarExperienceRodux.Actions.DefaultTryOnBodyColorsToggled)
local findItemInTryOnItems = AvatarExperienceCommon.Utils.findItemInTryOnItems
local getTryOnItemReducerKey = AvatarExperienceCommon.Utils.getTryOnItemReducerKey
local getFilteredTryOnItems = AvatarExperienceCommon.Utils.getFilteredTryOnItems
local removeMakeupAssetsFromTryOnsIfOverLimit = AvatarExperienceCommon.Utils.removeMakeupAssetsFromTryOnsIfOverLimit
local SetLastToggledLookType = require(AvatarExperienceRodux.Actions.SetLastToggledLookType)
local ASSET_TYPE_ID_STRING_TO_MAKEUP_TYPE = AvatarExperienceCommon.Constants.ASSET_TYPE_ID_STRING_TO_MAKEUP_TYPE
local LAYERED_MAKEUP_ORDER = AvatarExperienceCommon.Constants.LAYERED_MAKEUP_ORDER
local MAKEUP_LOOK_ASSET_TYPES = AvatarExperienceCommon.Constants.MAKEUP_LOOK_ASSET_TYPES
local LOOK_TYPE = AvatarExperienceCommon.Constants.LOOK_TYPE
local Constants = AvatarExperienceCommon.Constants
local ItemTypeEnum = AvatarExperienceModel.Enums.ItemTypeEnum
local ASSET_TYPE_NAME_TO_ID_STRING = Constants.ASSET_TYPE_NAME_TO_ID_STRING
local BundleTypeIdStrings = AvatarExperienceModel.Constants.BundleTypeIdStrings
local BUNDLE_TYPE_ID_STRING_TO_NAME_FOR_BACKEND = Constants.BUNDLE_TYPE_ID_STRING_TO_NAME_FOR_BACKEND
local LAYERED_CLOTHING_ORDER = Constants.LAYERED_CLOTHING_ORDER
local LAYERED_ASSET_TYPES = Constants.LAYERED_ASSET_TYPES
local ASSET_TYPE_TO_ACCESSORY_TYPE = Constants.ASSET_TYPE_TO_ACCESSORY_TYPE
local CharacterHistoryStateChangeButtonActivated = AvatarExperienceCommon.State.Actions.CharacterHistoryStateChangeButtonActivated
local FFlagAXCatalogMakeupSupport = AvatarExperienceFlags.FFlagAXCatalogMakeupSupport
local FFlagAXMISEnableMultiShopping = AvatarExperienceFlags.FFlagAXMISEnableMultiShopping
local FFlagAXDurablesForMIS = AvatarExperienceFlags.FFlagAXDurablesForMIS
local FFlagHeadRefinementFacialAnimationToggle = AvatarExperienceFlags.FFlagHeadRefinementFacialAnimationToggle
local FFlagAXPhotoboothMomentsPage = AvatarExperienceFlags.FFlagAXPhotoboothMomentsPage
local FFlagAXTryOnWithoutEquippedBody = AvatarExperienceFlags.FFlagAXTryOnWithoutEquippedBody
local FFlagAXPhotoboothMomentsTryOnAccessoryAdjustments = AvatarExperienceFlags.FFlagAXPhotoboothMomentsTryOnAccessoryAdjustments
local FFlagAXLookTryOnConvertR6ToR15 = AvatarExperienceFlags.FFlagAXLookTryOnConvertR6ToR15
local u161 = 0

local function formatItem(a1, a2)
    -- Line: 158
    -- upvalues: FFlagAXMISEnableMultiShopping (val), ItemTypeEnum (val), BundleTypeIdStrings (val)
    -- upvalues: ASSET_TYPE_NAME_TO_ID_STRING (val), FFlagHeadRefinementFacialAnimationToggle (val)
    -- upvalues: FFlagAXDurablesForMIS (val), ASSET_TYPE_TO_ACCESSORY_TYPE (val), LAYERED_CLOTHING_ORDER (val)
    -- upvalues: LAYERED_ASSET_TYPES (val), Cryo (val), ASSET_TYPE_ID_STRING_TO_MAKEUP_TYPE (val)
    -- upvalues: LAYERED_MAKEUP_ORDER (val), u161 (ref)
    -- types: a2: boolean
    local v1, v2, v3, v4
    local v5 = not not a1.receivedBundleInfo
    local bundleInfo = a1.bundleInfo

    if not FFlagAXMISEnableMultiShopping or not a1.bundleItems or v5 then
        v1, v2 = a1, a2
    else
        local assetType, v6
        v3 = {}
        local v7 = a1.bundleItems
        local v8 = nil
        local v9 = nil
        v1, v2 = a1, a2

        for i, j in v7, v8, v9 do
            if j.type == ItemTypeEnum.Asset then
                assetType = j.assetType

                if not assetType and v1.itemSubType == BundleTypeIdStrings.DynamicHead then
                    assetType = ASSET_TYPE_NAME_TO_ID_STRING.DynamicHead
                end

                if assetType then
                    v6 = {assetType = assetType}

                    if j.meta and j.meta.headShape ~= nil then
                        v6.headShape = j.meta.headShape
                    end

                    if FFlagHeadRefinementFacialAnimationToggle
                        and j.meta
                        and j.meta.staticFacialAnimation ~= nil then
                        v6.staticFacialAnimation = j.meta.staticFacialAnimation
                    end

                    v3[j.id] = v6
                end
            end
        end

        bundleInfo = v3
        v5 = true
    end

    v3 = {version = "1"}
    v3.itemId = v1.itemId
    v3.itemType = v1.itemType
    v3.itemSubType = v1.itemSubType
    v3.selectedInTryOnManager = v1.selectedInTryOnManager
    v3.isUnequipped = v2
    v3.receivedBundleInfo = v5
    v3.bundleInfo = if not FFlagAXMISEnableMultiShopping then v1.bundleInfo else bundleInfo
    v3.widgetInfo = v1.widgetInfo
    v3.isRecolorable = v1.isRecolorable
    v3.selectedTimedOptionIndex = if not FFlagAXDurablesForMIS then nil else v1.selectedTimedOptionIndex

    if ASSET_TYPE_TO_ACCESSORY_TYPE[v1.itemSubType] then
        v4 = {}
        local overrideOrder = v1.overrideOrder or LAYERED_CLOTHING_ORDER[v1.itemSubType]
        v4.order = overrideOrder
        v4.isLayered = LAYERED_ASSET_TYPES[v1.itemSubType] ~= nil
        v3 = Cryo.Dictionary.join(v3, v4)
    elseif ASSET_TYPE_ID_STRING_TO_MAKEUP_TYPE[v1.itemSubType] then
        v4 = {isLayered = true}
        local overrideOrder_2 = v1.overrideOrder or LAYERED_MAKEUP_ORDER[v1.itemSubType]
        v4.order = overrideOrder_2
        v3 = Cryo.Dictionary.join(v3, v4)
    end

    if not v2 then
        v3.itemRecency = u161
        u161 = u161 + 1
    end

    return v3
end

local function formatItemFromLookOutfit(a1, a2, a3, a4)
    -- Line: 245
    -- upvalues: FFlagAXPhotoboothMomentsPage (val), FFlagAXTryOnWithoutEquippedBody (val)
    -- upvalues: ASSET_TYPE_TO_ACCESSORY_TYPE (val), LAYERED_CLOTHING_ORDER (val), LAYERED_ASSET_TYPES (val), Cryo (val)
    -- upvalues: FFlagAXPhotoboothMomentsTryOnAccessoryAdjustments (val), ASSET_TYPE_ID_STRING_TO_MAKEUP_TYPE (val)
    -- upvalues: LAYERED_MAKEUP_ORDER (val), LOOK_TYPE (val), FFlagAXCatalogMakeupSupport (val), u161 (ref)
    -- types: a3: string?, a4: string?
    local v1
    local v2 = {
        version = "1",
        isUnequipped = false,
        receivedBundleInfo = false,
        itemId = a1.itemId,
        itemType = a1.itemType,
        itemSubType = a1.itemSubType,
    }
    v2.selectedInTryOnManager = a1.isNotSelectable ~= true
    v2.lookId = a3
    v2.outfitId = if not FFlagAXPhotoboothMomentsPage then nil else a4
    v2.headShape = if not FFlagAXTryOnWithoutEquippedBody then nil else a1.headShape
    v2.staticFacialAnimation = if not FFlagAXTryOnWithoutEquippedBody then nil else a1.staticFacialAnimation

    if ASSET_TYPE_TO_ACCESSORY_TYPE[a1.itemSubType] then
        v1 = {}
        local order = a1.order or LAYERED_CLOTHING_ORDER[a1.itemSubType]
        v1.order = order
        v1.isLayered = LAYERED_ASSET_TYPES[a1.itemSubType] ~= nil
        v2 = Cryo.Dictionary.join(v2, v1)

        if FFlagAXPhotoboothMomentsTryOnAccessoryAdjustments and a4 ~= nil then
            v2.position = a1.position
            v2.rotation = a1.rotation
            v2.scale = a1.scale
        end
    elseif ASSET_TYPE_ID_STRING_TO_MAKEUP_TYPE[a1.itemSubType] then
        v1 = {isLayered = true}
        local order_2 = a1.order or LAYERED_MAKEUP_ORDER[a1.itemSubType]
        v1.order = order_2
        v2 = Cryo.Dictionary.join(v2, v1)
    end

    v2.itemRecency = if a2 == LOOK_TYPE.Avatar then
        a1.tryOnItemOrder
    else
        if not FFlagAXCatalogMakeupSupport then
            u161
        else
            if a2 ~= LOOK_TYPE.Makeup then u161 else a1.tryOnItemOrder
    u161 = u161 + 1

    return v2
end

local function formatBundleFromLookOutfit(a1, a2)
    -- Line: 293
    -- upvalues: FFlagAXMISEnableMultiShopping (val), LAYERED_CLOTHING_ORDER (val), LAYERED_MAKEUP_ORDER (val)
    -- upvalues: u161 (ref)
    -- types: a2: string?
    local itemId, v1, v2
    local v3 = {
        version = "1",
        isUnequipped = false,
        receivedBundleInfo = false,
        selectedInTryOnManager = a1.isNotSelectable ~= true,
        itemType = a1.itemType,
        itemId = a1.itemId,
    }
    v3.itemSubType = if not FFlagAXMISEnableMultiShopping then nil else a1.itemSubType
    v3.lookId = a2
    local v4 = {}
    local v5 = nil
    local v6 = nil

    for i, j in a1.items, v5, v6 do
        itemId = j.itemId
        v1 = {assetType = j.itemSubType}
        v2 = LAYERED_CLOTHING_ORDER[j.itemSubType] or LAYERED_MAKEUP_ORDER[j.itemSubType]
        v1.order = v2
        v1.headShape = j.headShape
        v4[itemId] = v1
    end

    v3.bundleInfo = v4
    local tryOnItemOrder = a1.tryOnItemOrder or u161
    v3.itemRecency = tryOnItemOrder
    u161 = u161 + 1

    return v3
end

local function removeItem(a1, a2, a3)
    -- Line: 324
    -- upvalues: getTryOnItemReducerKey (val), ASSET_TYPE_NAME_TO_ID_STRING (val), ItemTypeEnum (val)
    -- upvalues: BUNDLE_TYPE_ID_STRING_TO_NAME_FOR_BACKEND (val), Cryo (val)
    -- types: a3: table
    local v1 = getTryOnItemReducerKey(a3.itemId, a3.itemType)
    local v2 = a2[v1]
    v2.isUnequipped = true
    local v3 = a3.itemSubType == ASSET_TYPE_NAME_TO_ID_STRING.Face
    local v4 = false

    if a3.itemType == ItemTypeEnum.Bundle then
        v4 = BUNDLE_TYPE_ID_STRING_TO_NAME_FOR_BACKEND[a3.itemSubType] == "Body"
    end

    local join = Cryo.Dictionary.join
    local v5 = {}
    local join_2 = Cryo.Dictionary.join
    local v6 = {}
    v6[v1] = Cryo.None
    v5.TryOnItems = join_2(a2, v6)
    v5.LastToggledItem = v2
    v5.LastTryOnClassicHeadShape = if not v3 then nil else Cryo.None
    v5.BodyColor3s = if not v4 then nil else Cryo.None
    v5.BodyPartColorRangeIds = if not v4 then nil else Cryo.None

    return join(a1, v5)
end

local function isAnimationOrEmoteItem(a1)
    -- Line: 348
    -- upvalues: ItemTypeEnum (val), ASSET_TYPE_NAME_TO_ID_STRING (val), BundleTypeIdStrings (val)
    -- types: a1: table
    if a1.itemType == ItemTypeEnum.Asset
        and a1.itemSubType == ASSET_TYPE_NAME_TO_ID_STRING.EmoteAnimation then
        return true
    end

    if a1.itemType == ItemTypeEnum.Bundle
        and a1.itemSubType == tostring(BundleTypeIdStrings.Animations) then
        return true
    end

    return false
end

local function getTryOnItemsContainsRecolorableBody(a1)
    -- Line: 362
    -- upvalues: BUNDLE_TYPE_ID_STRING_TO_NAME_FOR_BACKEND (val)
    -- types: a1: table
    for i, j in a1 do
        if j.itemType == "Bundle"
            and BUNDLE_TYPE_ID_STRING_TO_NAME_FOR_BACKEND[j.itemSubType] == "Body"
            and j.isRecolorable then
            return true
        end
    end

    return false
end

local function getTryOnItemsMakeupAndAvatarLookIds(a1)
    -- Line: 375
    -- upvalues: Cryo (val), MAKEUP_LOOK_ASSET_TYPES (val)
    -- types: a1: table
    local None = Cryo.None
    local None_2 = Cryo.None
    local v1 = nil
    local v2 = nil

    for i, j in a1, v1, v2 do
        if j.lookId and not MAKEUP_LOOK_ASSET_TYPES[j.itemSubType] then
            None = j.lookId
        end

        if j.lookId and MAKEUP_LOOK_ASSET_TYPES[j.itemSubType] then
            None_2 = j.lookId
        end
    end

    return None, None_2
end

local function reconcileAllTryOnState(a1)
    -- Line: 392
    -- upvalues: FFlagAXMISEnableMultiShopping (val), getTryOnItemsMakeupAndAvatarLookIds (val)
    -- upvalues: getTryOnItemsContainsRecolorableBody (val), FFlagAXPhotoboothMomentsPage (val), Cryo (val)
    -- upvalues: tutils (val), LOOK_TYPE (val), FFlagAXLookTryOnConvertR6ToR15 (val)
    -- upvalues: FFlagAXTryOnWithoutEquippedBody (val)
    -- types: a1: table
    local v1
    local TryOnItems = a1.TryOnItems
    local v2 = nil
    local v3 = nil

    if FFlagAXMISEnableMultiShopping then
        local v4
        v1, v4 = getTryOnItemsMakeupAndAvatarLookIds(TryOnItems)
        v2 = v1
        v3 = v4
    end

    v1 = getTryOnItemsContainsRecolorableBody(TryOnItems)

    if FFlagAXMISEnableMultiShopping then
        v1 = v1 or v2 ~= nil
    end

    if FFlagAXPhotoboothMomentsPage then
        v1 = v1 or a1.OutfitId ~= nil
    end

    local BodyColor3s = if not v1 then Cryo.None else a1.BodyColor3s
    local BodyPartColorRangeIds = if not v1 then Cryo.None else a1.BodyPartColorRangeIds
    local DefaultTryOnBodyColorsToggled = if not v1 then false else a1.DefaultTryOnBodyColorsToggled
    local v5 = if not FFlagAXMISEnableMultiShopping then nil else tutils.fieldCount(TryOnItems) == 0
    local None = if not FFlagAXMISEnableMultiShopping then
        nil
    else
        if not v5 then a1.LookType else Cryo.None
    local Makeup = if not FFlagAXMISEnableMultiShopping then
        nil
    else
        if v5 then Cryo.None else if v3 then LOOK_TYPE.Makeup else Cryo.None
    local join = Cryo.Dictionary.join
    local v6 = {
        BodyColor3s = BodyColor3s,
        BodyPartColorRangeIds = BodyPartColorRangeIds,
        DefaultTryOnBodyColorsToggled = DefaultTryOnBodyColorsToggled,
    }
    v6.AvatarType = if not FFlagAXLookTryOnConvertR6ToR15 then
        nil
    else
        if v2 ~= Cryo.None then nil else if a1.OutfitId ~= nil then nil else Cryo.None
    v6.LookId = if not FFlagAXMISEnableMultiShopping then nil else v2
    v6.LookType = if not FFlagAXMISEnableMultiShopping then nil else None
    v6.MakeupLookId = if not FFlagAXMISEnableMultiShopping then nil else v3
    v6.MakeupLookType = if not FFlagAXMISEnableMultiShopping then nil else Makeup
    v6.ShouldTryOnWithoutEquippedItems = if not FFlagAXMISEnableMultiShopping then
        nil
    else
        if not v5 then a1.ShouldTryOnWithoutEquippedItems else false
    v6.ShouldTryOnWithoutEquippedBody = if not FFlagAXTryOnWithoutEquippedBody then
        nil
    else
        if not v5 then a1.ShouldTryOnWithoutEquippedBody else false

    return join(a1, v6)
end

local u170 = {
    DefaultTryOnBodyColorsToggled = false,
    TryOnItems = {},
    OutfitIdMap = {},
    ShouldTryOnWithoutEquippedItems = if not FFlagAXMISEnableMultiShopping then nil else false,
}
u170.ShouldTryOnWithoutEquippedBody = if not FFlagAXTryOnWithoutEquippedBody then nil else false
local createReducer = Rodux.createReducer
local v2 = {}

v2[TryOnColorUpdated.name] = function(a1, a2) -- Line: 464; upvalues: u170 (val); types: a1: table?
    local v1 = table.clone(a1 or u170)
    v1.BodyColor3s = a2.colors
    v1.BodyPartColorRangeIds = a2.bodyPartColorRangeIds

    return v1
end

v2[ToggleTryOn.name] = function(a1, a2)
    -- Line: 471
    -- upvalues: u170 (val), getTryOnItemReducerKey (val), FFlagAXMISEnableMultiShopping (val)
    -- upvalues: reconcileAllTryOnState (val), removeItem (val), ReducerUtils (val), formatItem (val)
    -- upvalues: getFilteredTryOnItems (val), ItemTypeEnum (val), ASSET_TYPE_NAME_TO_ID_STRING (val)
    -- upvalues: BundleTypeIdStrings (val), Cryo (val), FFlagAXLookTryOnConvertR6ToR15 (val)
    -- upvalues: getTryOnItemsContainsRecolorableBody (val), FFlagAXPhotoboothMomentsPage (val)
    -- upvalues: FFlagAXCatalogMakeupSupport (val), removeMakeupAssetsFromTryOnsIfOverLimit (val)
    -- types: a1: table?
    local v1, v2
    local TryOnItems = (if not a1 then u170 else a1).TryOnItems or {}
    local v3 = v1.LookId ~= nil
    local v4 = getTryOnItemReducerKey(a2.itemId, a2.itemType)

    if not FFlagAXMISEnableMultiShopping then
        v2 = false

        if TryOnItems[v4] ~= nil then
            v2 = not v3
        end
    else
        v2 = TryOnItems[v4] ~= nil
    end

    if v2 then
        if FFlagAXMISEnableMultiShopping then
            return reconcileAllTryOnState(removeItem(v1, TryOnItems, a2))
        end

        return removeItem(v1, TryOnItems, a2)
    end

    if FFlagAXMISEnableMultiShopping and a2.resetTryOnsBeforeToggleOn then
        TryOnItems = {}
    end

    local v5 = ReducerUtils.filterTryOns(TryOnItems, a2)
    local v6 = formatItem(a2, false)

    if FFlagAXMISEnableMultiShopping then
        v5 = getFilteredTryOnItems(TryOnItems, v6)
    end

    local v7 = nil

    if if v6.itemType ~= ItemTypeEnum.Asset then
        if v6.itemType ~= ItemTypeEnum.Bundle then
            false
        else
            not (v6.itemSubType ~= tostring(BundleTypeIdStrings.Animations))
    else
        if v6.itemSubType == ASSET_TYPE_NAME_TO_ID_STRING.EmoteAnimation then
            true
        else
            if v6.itemType ~= ItemTypeEnum.Bundle then
                false
            else
                not (v6.itemSubType ~= tostring(BundleTypeIdStrings.Animations)) then
        v7 = v6
    end

    if not FFlagAXMISEnableMultiShopping and v3 then
        local join = Cryo.Dictionary.join
        local v8 = {
            DefaultTryOnBodyColorsToggled = false,
            TryOnItems = {[a2.itemId] = v6},
            LastToggledItem = v6,
            LastAnimOrEmoteToggledItem = v7,
            LookId = Cryo.None,
        }
        v8.AvatarType = if not FFlagAXLookTryOnConvertR6ToR15 then
            nil
        else
            if v1.OutfitId ~= nil then nil else Cryo.None
        v8.BodyColor3s = {}
        v8.BodyPartColorRangeIds = Cryo.None

        return join(v1, v8)
    end

    local v9 = Cryo.Dictionary.join(
        v5,
        {[v4] = v6}
    )
    local v10 = getTryOnItemsContainsRecolorableBody(v9)

    if FFlagAXPhotoboothMomentsPage then
        v10 = v10 or v1.OutfitId ~= nil
    end

    local v11 = Cryo.Dictionary.join(
        v1,
        {
            TryOnItems = v9,
            LastToggledItem = v6,
            LastAnimOrEmoteToggledItem = v7,
            BodyColor3s = if not v10 then Cryo.None else v1.BodyColor3s,
            BodyPartColorRangeIds = if not v10 then Cryo.None else v1.BodyPartColorRangeIds,
            DefaultTryOnBodyColorsToggled = if not v10 then false else v1.DefaultTryOnBodyColorsToggled,
        }
    )

    if not FFlagAXMISEnableMultiShopping then
        return v11
    end

    if FFlagAXCatalogMakeupSupport then
        v9 = removeMakeupAssetsFromTryOnsIfOverLimit(v9)
    end

    v11 = Cryo.Dictionary.join(
        v11,
        {TryOnItems = v9, LastToggledItem = v6, LastAnimOrEmoteToggledItem = v7}
    )

    return reconcileAllTryOnState(v11)
end

v2[TryOnClassicHeadShape.name] = function(a1, a2) -- Line: 577; upvalues: Cryo (val); types: a1: table?
    local join = Cryo.Dictionary.join
    local v1 = {}
    local headShape = if not a2.headShape then Cryo.None else a2.headShape
    v1.LastTryOnClassicHeadShape = headShape

    return join(a1, v1)
end

v2[TryOnLooksOutfit.name] = function(a1, a2)
    -- Line: 583
    -- upvalues: u170 (val), FFlagAXMISEnableMultiShopping (val), FFlagAXCatalogMakeupSupport (val), LOOK_TYPE (val)
    -- upvalues: MAKEUP_LOOK_ASSET_TYPES (val), getTryOnItemReducerKey (val), formatItemFromLookOutfit (val)
    -- upvalues: FFlagAXPhotoboothMomentsPage (val), formatBundleFromLookOutfit (val), Cryo (val)
    -- upvalues: FFlagAXTryOnWithoutEquippedBody (val), FFlagAXLookTryOnConvertR6ToR15 (val)
    -- types: a1: table?
    local lookId_4, lookType_2, outfitId_2, v1, v2
    local v3 = if not a1 then u170 else a1
    local v4 = {}

    if FFlagAXMISEnableMultiShopping
        and FFlagAXCatalogMakeupSupport
        and a2.lookType == LOOK_TYPE.Makeup then
        v4 = table.clone(v3.TryOnItems)

        for i, j in v4 do
            if MAKEUP_LOOK_ASSET_TYPES[j.itemSubType] then
                v4[i] = nil
            end
        end
    end

    local v5 = nil
    local v6 = nil
    local v7 = a2

    for k, n in a2.assetItemIdTypeAndSubtype, v5, v6 do
        v2 = getTryOnItemReducerKey(n.itemId, n.itemType)
        lookType_2 = v7.lookType
        lookId_4 = if not FFlagAXMISEnableMultiShopping then nil else v7.lookId
        outfitId_2 = if not FFlagAXPhotoboothMomentsPage then nil else v7.outfitId
        v4[v2] = (formatItemFromLookOutfit(n, lookType_2, lookId_4, outfitId_2))
    end

    if v7.bundleItemIdTypeAndSubtype ~= nil then
        local lookId
        v5 = nil
        v6 = nil

        for m, i5 in v7.bundleItemIdTypeAndSubtype, v5, v6 do
            v2 = getTryOnItemReducerKey(i5.itemId, i5.itemType)
            lookId = if not FFlagAXMISEnableMultiShopping then nil else v7.lookId
            v4[v2] = (formatBundleFromLookOutfit(i5, lookId))
        end
    end

    if FFlagAXMISEnableMultiShopping
        and FFlagAXCatalogMakeupSupport
        and v7.lookType == LOOK_TYPE.Makeup then
        local join = Cryo.Dictionary.join
        v6 = {TryOnItems = v4}
        local lookId_2 = if not v7.lookId then Cryo.None else v7.lookId
        v6.MakeupLookId = lookId_2
        v6.MakeupLookType = v7.lookType
        v6.LastToggledLookType = v7.lookType
        local analyticsInfo = if not v7.analyticsInfo then Cryo.None else v7.analyticsInfo
        v6.MakeupLookAnalyticsInfo = analyticsInfo

        return join(v3, v6)
    end

    local join_2 = Cryo.Dictionary.join
    v6 = {}
    v6.TryOnItems = v4
    local lookId_3 = if not v7.lookId then Cryo.None else v7.lookId
    v6.LookId = lookId_3
    local analyticsInfo_2 = if not v7.analyticsInfo then Cryo.None else v7.analyticsInfo
    v6.LookAnalyticsInfo = analyticsInfo_2
    v6.LookType = v7.lookType
    v6.MakeupLookId = Cryo.None
    v6.MakeupLookType = Cryo.None
    v6.MakeupLookAnalyticsInfo = Cryo.None
    v6.LastToggledLookType = if not FFlagAXMISEnableMultiShopping then nil else v7.lookType
    local bodyColor3s = if not v7.bodyColor3s then Cryo.None else v7.bodyColor3s
    v6.BodyColor3s = bodyColor3s
    local bodyPartColorRangeIds = if not v7.bodyPartColorRangeIds then
        Cryo.None
    else
        v7.bodyPartColorRangeIds
    v6.BodyPartColorRangeIds = bodyPartColorRangeIds
    v6.DefaultTryOnBodyColorsToggled = Cryo.None
    local scale = if not v7.scale then Cryo.None else v7.scale
    v6.Scale = scale

    if not FFlagAXMISEnableMultiShopping then
        v1 = nil
    else
        v1 = true

        if v7.lookId == nil then
            v1 = FFlagAXPhotoboothMomentsPage and v7.outfitId ~= nil
        end
    end

    v6.ShouldTryOnWithoutEquippedItems = v1
    v6.ShouldTryOnWithoutEquippedBody = if not FFlagAXTryOnWithoutEquippedBody then
        nil
    else
        v7.shouldTryOnWithoutEquippedBody == true
    v6.AvatarType = if FFlagAXPhotoboothMomentsPage then
        if not v7.avatarType then Cryo.None else v7.avatarType
    else
        if not FFlagAXLookTryOnConvertR6ToR15 then
            nil
        else
            if not v7.avatarType then Cryo.None else v7.avatarType
    v6.OutfitId = if not FFlagAXPhotoboothMomentsPage then
        nil
    else
        if v7.outfitId == nil then Cryo.None else v7.outfitId

    return join_2(v3, v6)
end

v2[SetEquippedInTryOnManager.name] = function(a1, a2)
    -- Line: 662
    -- upvalues: u170 (val), getTryOnItemReducerKey (val), Cryo (val)
    -- types: a1: table?
    local v1
    local TryOnItems = (if not a1 then u170 else a1).TryOnItems or {}
    local v2 = getTryOnItemReducerKey(a2.itemId, a2.itemType)

    if TryOnItems[v2] == nil then
        return v1
    end

    local join = Cryo.Dictionary.join
    local v3 = {}
    local join_2 = Cryo.Dictionary.join
    local v4 = {}
    v4[v2] = (Cryo.Dictionary.join(
        TryOnItems[v2],
        {selectedInTryOnManager = a2.selectedInTryOnManager}
    ))
    v3.TryOnItems = join_2(TryOnItems, v4)

    return join(v1, v3)
end

v2[SetSelectedTimedOption.name] = function(a1, a2)
    -- Line: 680
    -- upvalues: u170 (val), getTryOnItemReducerKey (val), Cryo (val)
    -- types: a1: table?
    local v1
    local TryOnItems = (if not a1 then u170 else a1).TryOnItems or {}
    local v2 = getTryOnItemReducerKey(a2.itemId, a2.itemType)

    if TryOnItems[v2] == nil then
        return v1
    end

    local join = Cryo.Dictionary.join
    local v3 = {}
    local join_2 = Cryo.Dictionary.join
    local v4 = {}
    v4[v2] = (Cryo.Dictionary.join(
        TryOnItems[v2],
        {selectedTimedOptionIndex = a2.selectedTimedOptionIndex}
    ))
    v3.TryOnItems = join_2(TryOnItems, v4)

    return join(v1, v3)
end

v2[RemoveUnselectedItemsFromTryOn.name] = function(a1, a2)
    -- Line: 698
    -- upvalues: u170 (val), Cryo (val)
    -- types: a1: table?
    local v1
    local TryOnItems = (if not a1 then u170 else a1).TryOnItems or {}
    local v2 = {}

    for i, j in TryOnItems do
        if j.selectedInTryOnManager then
            v2[i] = j
        end
    end

    return Cryo.Dictionary.join(
        v1,
        {TryOnItems = v2}
    )
end

local name_8 = RemoveLookFromTryOn.name
v2[name_8] = if not FFlagAXMISEnableMultiShopping then
    nil
else
    function(a1, a2)
        -- Line: 715
        -- upvalues: u170 (val), FFlagAXCatalogMakeupSupport (val), Cryo (val), FFlagAXLookTryOnConvertR6ToR15 (val)
        -- upvalues: FFlagAXTryOnWithoutEquippedBody (val)
        -- types: a1: table?
        local v1
        local TryOnItems = (if not a1 then u170 else a1).TryOnItems or {}
        local v2 = {}

        for i, j in TryOnItems do
            if j.lookId ~= a2.lookId then
                v2[i] = j
            end
        end

        if FFlagAXCatalogMakeupSupport and v1.MakeupLookId == a2.lookId then
            return Cryo.Dictionary.join(
                v1,
                {
                    TryOnItems = v2,
                    MakeupLookId = Cryo.None,
                    MakeupLookType = Cryo.None,
                    MakeupLookAnalyticsInfo = Cryo.None,
                    LastToggledLookType = Cryo.None,
                }
            )
        end

        local join_2 = Cryo.Dictionary.join
        local v3 = {ShouldTryOnWithoutEquippedItems = false, TryOnItems = v2, LookId = Cryo.None}
        v3.AvatarType = if not FFlagAXLookTryOnConvertR6ToR15 then
            nil
        else
            if v1.OutfitId ~= nil then nil else Cryo.None
        v3.LookType = Cryo.None
        v3.LookAnalyticsInfo = Cryo.None
        v3.BodyColor3s = Cryo.None
        v3.BodyPartColorRangeIds = Cryo.None
        v3.Scale = Cryo.None
        v3.LastToggledLookType = Cryo.None
        v3.ShouldTryOnWithoutEquippedBody = if not FFlagAXTryOnWithoutEquippedBody then nil else false

        return join_2(v1, v3)
    end

v2[RemoveFromTryOn.name] = function(a1, a2)
    -- Line: 753
    -- upvalues: u170 (val), findItemInTryOnItems (val), reconcileAllTryOnState (val), removeItem (val)
    -- types: a1: table?
    local v1
    local TryOnItems = (if not a1 then u170 else a1).TryOnItems or {}
    local v2 = findItemInTryOnItems(TryOnItems, a2.itemId, a2.itemType)

    if v2 ~= nil then
        return reconcileAllTryOnState(removeItem(v1, TryOnItems, v2))
    end

    return v1
end

v2[RemoveLookItemsFromTryOn.name] = function(a1, a2)
    -- Line: 766
    -- upvalues: u170 (val), getTryOnItemReducerKey (val), ItemTypeEnum (val), Cryo (val)
    -- upvalues: FFlagAXLookTryOnConvertR6ToR15 (val), FFlagAXMISEnableMultiShopping (val)
    -- upvalues: FFlagAXTryOnWithoutEquippedBody (val), FFlagAXCatalogMakeupSupport (val)
    -- types: a1: table?
    local v1, v2
    local v3 = if not a1 then u170 else a1

    if a2.lookId == v3.LookId then
        local join_3
        local TryOnItems = v3.TryOnItems or {}

        for i, j in a2.assetIds do
            v2 = getTryOnItemReducerKey(j, ItemTypeEnum.Asset)

            if TryOnItems[v2] ~= nil then
                join_3 = Cryo.Dictionary.join
                v1 = {}
                v1[v2] = Cryo.None
                TryOnItems = join_3(TryOnItems, v1)
            end
        end

        if a2.bundleIds ~= nil then
            local join

            for k, n in a2.bundleIds do
                v2 = getTryOnItemReducerKey(n, ItemTypeEnum.Bundle)

                if TryOnItems[v2] ~= nil then
                    join = Cryo.Dictionary.join
                    v1 = {}
                    v1[v2] = Cryo.None
                    TryOnItems = join(TryOnItems, v1)
                end
            end
        end

        local join_2 = Cryo.Dictionary.join
        local v4 = {TryOnItems = TryOnItems, LookId = Cryo.None}
        v4.AvatarType = if not FFlagAXLookTryOnConvertR6ToR15 then
            nil
        else
            if v3.OutfitId ~= nil then nil else Cryo.None
        v4.LookType = Cryo.None
        v4.BodyColor3s = Cryo.None
        v4.BodyPartColorRangeIds = Cryo.None
        v4.Scale = Cryo.None
        v4.ShouldTryOnWithoutEquippedItems = if not FFlagAXMISEnableMultiShopping then nil else false
        v4.ShouldTryOnWithoutEquippedBody = if not FFlagAXTryOnWithoutEquippedBody then nil else false
        v3 = join_2(v3, v4)
    end

    if FFlagAXMISEnableMultiShopping
        and FFlagAXCatalogMakeupSupport
        and a2.lookId == v3.MakeupLookId then
        local join_6
        local TryOnItems_2 = v3.TryOnItems or {}

        for m, i5 in a2.assetIds do
            v2 = getTryOnItemReducerKey(i5, ItemTypeEnum.Asset)

            if TryOnItems_2[v2] ~= nil then
                join_6 = Cryo.Dictionary.join
                v1 = {}
                v1[v2] = Cryo.None
                TryOnItems_2 = join_6(TryOnItems_2, v1)
            end
        end

        if a2.bundleIds ~= nil then
            local join_4

            for i6, i7 in a2.bundleIds do
                v2 = getTryOnItemReducerKey(i7, ItemTypeEnum.Bundle)

                if TryOnItems_2[v2] ~= nil then
                    join_4 = Cryo.Dictionary.join
                    v1 = {}
                    v1[v2] = Cryo.None
                    TryOnItems_2 = join_4(TryOnItems_2, v1)
                end
            end
        end

        v3 = Cryo.Dictionary.join(
            v3,
            {
                TryOnItems = TryOnItems_2,
                MakeupLookId = Cryo.None,
                MakeupLookType = Cryo.None,
            }
        )
    end

    return v3
end

v2[ReceivedBundleInfoForTryOn.name] = function(a1, a2)
    -- Line: 843
    -- upvalues: u170 (val), getTryOnItemReducerKey (val), ItemTypeEnum (val), Cryo (val)
    -- types: a1: table?
    local v1
    local TryOnItems = (if not a1 then u170 else a1).TryOnItems or {}
    local v2 = getTryOnItemReducerKey(a2.itemId, ItemTypeEnum.Bundle)

    if not TryOnItems[v2] then
        return v1
    end

    local v3 = table.clone(
        v1.OutfitIdMap or {}
    )
    v3[a2.itemId] = a2.outfitId
    local v4 = v2
    local join = Cryo.Dictionary.join
    local v5 = {}
    local join_2 = Cryo.Dictionary.join
    local v6 = {}
    v6[v4] = (Cryo.Dictionary.join(
        TryOnItems[v4],
        {receivedBundleInfo = true}
    ))
    v5.TryOnItems = join_2(TryOnItems, v6)
    v5.OutfitIdMap = v3

    return join(v1, v5)
end

v2[ClearTryOns.name] = function(a1, a2)
    -- Line: 872
    -- upvalues: FFlagAXPhotoboothMomentsPage (val), Cryo (val), u170 (val), FFlagAXMISEnableMultiShopping (val)
    -- upvalues: FFlagAXTryOnWithoutEquippedBody (val), FFlagAXCatalogMakeupSupport (val)
    -- types: a1: table?
    local v1

    if not a1 then
        return u170
    end

    if not FFlagAXPhotoboothMomentsPage then
        v1 = a1.LookId ~= nil
    else
        v1 = true

        if a1.LookId == nil then
            v1 = a1.OutfitId ~= nil
        end
    end

    local retainTryOnColor = not v1 and a2.retainTryOnColor
    local join = Cryo.Dictionary.join
    local v2 = {LastTryOnClassicHeadShape = a1.LastTryOnClassicHeadShape}
    v2.DefaultTryOnBodyColorsToggled = if not retainTryOnColor then
        nil
    else
        a1.DefaultTryOnBodyColorsToggled
    v2.BodyColor3s = if not retainTryOnColor then nil else a1.BodyColor3s
    v2.BodyPartColorRangeIds = if not retainTryOnColor then nil else a1.BodyPartColorRangeIds
    v2.OutfitIdMap = if not a1 then {} else a1.OutfitIdMap
    v2.ShouldTryOnWithoutEquippedItems = if not FFlagAXMISEnableMultiShopping then nil else false
    v2.ShouldTryOnWithoutEquippedBody = if not FFlagAXTryOnWithoutEquippedBody then nil else false
    v2.LastToggledLookType = if not FFlagAXMISEnableMultiShopping then
        nil
    else
        if not FFlagAXCatalogMakeupSupport then nil else Cryo.None

    return join(u170, v2)
end

v2[NavigatedToNonTryOnPage.name] = function(a1, a2) -- Line: 899; upvalues: u170 (val); types: a1: table?
    local v1 = table.clone(u170)

    if a1 and a1.OutfitIdMap then
        v1.OutfitIdMap = a1.OutfitIdMap
    end

    return v1
end

v2[NavigatedToTryOnPage.name] = function(a1, a2) -- Line: 907; upvalues: u170 (val); types: a1: table?
    local v1 = table.clone(u170)

    if a1 and a1.OutfitIdMap then
        v1.OutfitIdMap = a1.OutfitIdMap
    end

    return v1
end

v2[SetBackgroundPreview.name] = function(a1, a2) -- Line: 915; upvalues: u170 (val); types: a1: table?
    local v1 = table.clone(a1 or u170)
    v1.BackgroundPreview = a2.previewKey

    return v1
end

v2[DefaultTryOnBodyColorsToggled.name] = function(a1, a2) -- Line: 921; upvalues: u170 (val); types: a1: table?
    local v1 = table.clone(a1 or u170)
    v1.DefaultTryOnBodyColorsToggled = a2.state

    return v1
end

v2[SetOrderForTryOns.name] = function(a1, a2)
    -- Line: 928
    -- upvalues: u170 (val), getTryOnItemReducerKey (val), ItemTypeEnum (val), Cryo (val), Constants (val)
    -- types: a1: table?
    local TryOnItems, bundleInfo, join, join_2, join_4, join_5, join_6, join_7, join_8, v1, v2, v3, v4, v5, v6, v7,
        v8, v9
    local v10 = if not a1 then u170 else a1
    local v11 = nil
    local v12 = nil

    for i, j in a2.itemIdToOrderMap, v11, v12 do
        TryOnItems = v10.TryOnItems or {}
        v1 = getTryOnItemReducerKey(i, ItemTypeEnum.Asset)

        if not TryOnItems[v1] then
            if not TryOnItems[v1] then
                for k, n in TryOnItems do
                    if n.bundleInfo
                        and n.bundleInfo[i]
                        and n.itemId ~= Constants.AVATAR_BLOCKY_DEFAULT_BUNDLE_ID then
                        bundleInfo = n.bundleInfo
                        join_4 = Cryo.Dictionary.join
                        v5 = {}
                        join_5 = Cryo.Dictionary.join
                        v7 = bundleInfo[i]
                        v5[i] = (join_5(
                            v7,
                            {order = j}
                        ))
                        v4 = join_4(bundleInfo, v5)
                        join_6 = Cryo.Dictionary.join
                        v6 = {}
                        join_7 = Cryo.Dictionary.join
                        v8 = {}
                        join_8 = Cryo.Dictionary.join
                        v9 = TryOnItems[k]
                        v8[k] = (join_8(
                            v9,
                            {bundleInfo = v4}
                        ))
                        v6.TryOnItems = join_7(TryOnItems, v8)
                        v10 = join_6(v13, v6)
                        break
                    end
                end
            end
        elseif TryOnItems[v1].itemType ~= ItemTypeEnum.Bundle then
            join = Cryo.Dictionary.join
            v2 = {}
            join_2 = Cryo.Dictionary.join
            v3 = {}
            v3[v1] = (Cryo.Dictionary.join(
                TryOnItems[v1],
                {order = j}
            ))
            v2.TryOnItems = join_2(TryOnItems, v3)
            v10 = join(v10, v2)
        elseif not TryOnItems[v1] then
            for m, i5 in TryOnItems do
                if i5.bundleInfo
                    and i5.bundleInfo[i]
                    and i5.itemId ~= Constants.AVATAR_BLOCKY_DEFAULT_BUNDLE_ID then
                    bundleInfo = i5.bundleInfo
                    join_4 = Cryo.Dictionary.join
                    v5 = {}
                    join_5 = Cryo.Dictionary.join
                    v7 = bundleInfo[i]
                    v5[i] = (join_5(
                        v7,
                        {order = j}
                    ))
                    v4 = join_4(bundleInfo, v5)
                    join_6 = Cryo.Dictionary.join
                    v6 = {}
                    join_7 = Cryo.Dictionary.join
                    v8 = {}
                    join_8 = Cryo.Dictionary.join
                    v9 = TryOnItems[m]
                    v8[m] = (join_8(
                        v9,
                        {bundleInfo = v4}
                    ))
                    v6.TryOnItems = join_7(TryOnItems, v8)
                    v10 = join_6(v13, v6)
                    break
                end
            end
        end
    end

    return v10
end

v2[SetAccessoryAdjustments.name] = function(a1, a2)
    -- Line: 984
    -- upvalues: u170 (val), Cryo (val)
    -- types: a1: table?
    local bundleInfo, join, join_2, join_3, join_4, join_6, join_7, join_8, v1, v2, v3, v4, v5, v6, v7, v8
    local TryOnItems = (if not a1 then u170 else a1).TryOnItems or {}
    local v9 = nil
    local v10 = nil
    local v11, v12 = a2, a1

    for i, j in TryOnItems, v9, v10 do
        if j.itemType ~= "Asset" then
            if j.itemType == "Bundle" then
                for k, n in TryOnItems do
                    if n.bundleInfo and n.bundleInfo[v11.itemId] then
                        bundleInfo = n.bundleInfo
                        join_4 = Cryo.Dictionary.join
                        v4 = {}
                        v4[v11.itemId] = (Cryo.Dictionary.join(
                            bundleInfo[v11.itemId],
                            {
                                position = v11.position,
                                rotation = v11.rotation,
                                scale = v11.scale,
                            }
                        ))
                        v3 = join_4(bundleInfo, v4)
                        join_6 = Cryo.Dictionary.join
                        v5 = {}
                        join_7 = Cryo.Dictionary.join
                        v7 = {}
                        join_8 = Cryo.Dictionary.join
                        v8 = TryOnItems[k]
                        v7[k] = (join_8(
                            v8,
                            {bundleInfo = v3}
                        ))
                        v5.TryOnItems = join_7(TryOnItems, v7)

                        return join_6(v12, v5)
                    end
                end
            end
        elseif j.itemId == v11.itemId then
            join = Cryo.Dictionary.join
            v1 = {}
            join_2 = Cryo.Dictionary.join
            v2 = {}
            join_3 = Cryo.Dictionary.join
            v4 = {position = v11.position, rotation = v11.rotation, scale = v11.scale}
            v2[i] = (join_3(j, v4))
            v1.TryOnItems = join_2(TryOnItems, v2)

            return join(v6, v1)
        end
    end

    return v6
end

v2[AddSelectedBundleInfo.name] = function(a1, a2)
    -- Line: 1029
    -- upvalues: u170 (val), getTryOnItemReducerKey (val), ItemTypeEnum (val), Cryo (val)
    -- types: a1: table?
    local v1
    local TryOnItems = (if not a1 then u170 else a1).TryOnItems or {}
    local v2 = getTryOnItemReducerKey(a2.bundleId, ItemTypeEnum.Bundle)

    if not TryOnItems[v2] then
        return v1
    end

    local join = Cryo.Dictionary.join
    local v3 = {}
    local join_2 = Cryo.Dictionary.join
    local v4 = {}
    v4[v2] = (Cryo.Dictionary.join(
        TryOnItems[v2],
        {bundleInfo = a2.bundleInfo}
    ))
    v3.TryOnItems = join_2(TryOnItems, v4)

    return join(v1, v3)
end

v2[SetOutfitTryOns.name] = function(a1, a2) -- Line: 1048; types: a1: table?
    return a2.outfitTryOns
end

v2[RemoveLook.name] = function(a1, a2)
    -- Line: 1052
    -- upvalues: u170 (val), FFlagAXMISEnableMultiShopping (val), FFlagAXCatalogMakeupSupport (val), Cryo (val)
    -- upvalues: FFlagAXLookTryOnConvertR6ToR15 (val), FFlagAXTryOnWithoutEquippedBody (val)
    -- types: a1: table?
    local join, join_3, v1, v2
    local v3 = if not a1 then u170 else a1

    if a2.lookId == v3.LookId then
        v1 = {}

        if FFlagAXMISEnableMultiShopping then
            for k, n in v3.TryOnItems or {} do
                if n.lookId ~= a2.lookId then
                    v1[k] = n
                end
            end
        end

        if FFlagAXMISEnableMultiShopping and FFlagAXCatalogMakeupSupport then
            if a2.lookId == v3.LookId then
                join = Cryo.Dictionary.join
                v2 = {ShouldTryOnWithoutEquippedItems = false, TryOnItems = v1, LookId = Cryo.None}
                v2.AvatarType = if not FFlagAXLookTryOnConvertR6ToR15 then
                    nil
                else
                    if v3.OutfitId ~= nil then nil else Cryo.None
                v2.LookType = Cryo.None
                v2.BodyColor3s = Cryo.None
                v2.BodyPartColorRangeIds = Cryo.None
                v2.Scale = Cryo.None
                v2.ShouldTryOnWithoutEquippedBody = if not FFlagAXTryOnWithoutEquippedBody then nil else false
                v2.LastToggledLookType = Cryo.None
                v3 = join(v3, v2)
            end

            if a2.lookId == v3.MakeupLookId then
                return (Cryo.Dictionary.join(
                    v3,
                    {
                        TryOnItems = v1,
                        MakeupLookId = Cryo.None,
                        MakeupLookType = Cryo.None,
                        LastToggledLookType = Cryo.None,
                    }
                ))
            end

            return v3
        end

        join_3 = Cryo.Dictionary.join
        v2 = {}
        v2.TryOnItems = v1
        v2.LookId = Cryo.None
        v2.AvatarType = if not FFlagAXLookTryOnConvertR6ToR15 then
            nil
        else
            if v3.OutfitId ~= nil then nil else Cryo.None
        v2.LookType = Cryo.None
        v2.BodyColor3s = Cryo.None
        v2.BodyPartColorRangeIds = Cryo.None
        v2.Scale = Cryo.None
        v2.ShouldTryOnWithoutEquippedItems = if not FFlagAXMISEnableMultiShopping then nil else false
        v2.ShouldTryOnWithoutEquippedBody = if not FFlagAXTryOnWithoutEquippedBody then nil else false
        v3 = join_3(v3, v2)

        return v3
    end

    if FFlagAXMISEnableMultiShopping
        and FFlagAXCatalogMakeupSupport
        and a2.lookId == v3.MakeupLookId then
        v1 = {}

        if FFlagAXMISEnableMultiShopping then
            for i, j in v3.TryOnItems or {} do
                if j.lookId ~= a2.lookId then
                    v1[i] = j
                end
            end
        end

        if FFlagAXMISEnableMultiShopping and FFlagAXCatalogMakeupSupport then
            if a2.lookId == v3.LookId then
                join = Cryo.Dictionary.join
                v2 = {ShouldTryOnWithoutEquippedItems = false, TryOnItems = v1, LookId = Cryo.None}
                v2.AvatarType = if not FFlagAXLookTryOnConvertR6ToR15 then
                    nil
                else
                    if v3.OutfitId ~= nil then nil else Cryo.None
                v2.LookType = Cryo.None
                v2.BodyColor3s = Cryo.None
                v2.BodyPartColorRangeIds = Cryo.None
                v2.Scale = Cryo.None
                v2.ShouldTryOnWithoutEquippedBody = if not FFlagAXTryOnWithoutEquippedBody then nil else false
                v2.LastToggledLookType = Cryo.None
                v3 = join(v3, v2)
            end

            if a2.lookId == v3.MakeupLookId then
                return (Cryo.Dictionary.join(
                    v3,
                    {
                        TryOnItems = v1,
                        MakeupLookId = Cryo.None,
                        MakeupLookType = Cryo.None,
                        LastToggledLookType = Cryo.None,
                    }
                ))
            end

            return v3
        end

        join_3 = Cryo.Dictionary.join
        v2 = {}
        v2.TryOnItems = v1
        v2.LookId = Cryo.None
        v2.AvatarType = if not FFlagAXLookTryOnConvertR6ToR15 then
            nil
        else
            if v3.OutfitId ~= nil then nil else Cryo.None
        v2.LookType = Cryo.None
        v2.BodyColor3s = Cryo.None
        v2.BodyPartColorRangeIds = Cryo.None
        v2.Scale = Cryo.None
        v2.ShouldTryOnWithoutEquippedItems = if not FFlagAXMISEnableMultiShopping then nil else false
        v2.ShouldTryOnWithoutEquippedBody = if not FFlagAXTryOnWithoutEquippedBody then nil else false
        v3 = join_3(v3, v2)
    end

    return v3
end

v2[CharacterHistoryStateChangeButtonActivated.name] = function(a1, a2) -- Line: 1120
    if a2.tryOn and a2.tryOn.OutfitTryOn then
        return table.clone(a2.tryOn.OutfitTryOn)
    end

    return a1
end

local name_21 = SetLastToggledLookType.name
v2[name_21] = if not FFlagAXMISEnableMultiShopping then
    nil
else
    function(a1, a2) -- Line: 1131; upvalues: u170 (val), Cryo (val); types: a1: table?
        return Cryo.Dictionary.join(
            if not a1 then u170 else a1,
            {LastToggledLookType = a2.lastToggledLookType}
        )
    end

return (createReducer(u170, v2))