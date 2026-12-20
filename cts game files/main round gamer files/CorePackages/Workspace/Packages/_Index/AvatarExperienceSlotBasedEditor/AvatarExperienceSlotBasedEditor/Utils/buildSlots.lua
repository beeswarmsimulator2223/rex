-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.AvatarExperienceSlotBasedEditor.AvatarExperienceSlotBasedEditor.Utils.buildSlots
-- Decompile time: 7.03 ms

local Parent = (script:FindFirstAncestor("AvatarExperienceSlotBasedEditor")).Parent
require(script.Parent.Parent.Types)

local SlotType = require(script.Parent.Parent.Enums.SlotType)
local FFlagEnableSlotsHeadShapeThumbnail = (require(Parent.AvatarExperienceFlags)).FFlagEnableSlotsHeadShapeThumbnail

local function buildSlotSubcategory(a1, a2, a3) -- Line: 21; types: a2: string?
    return {
        nameTranslationKey = a1.nameTranslationKey,
        icon = a1.icon,
        thumbnailUrl = a2,
        assetTypes = a1.assetTypes,
        editorSubcategory = a1.editorSubcategory,
        eligibleSubcategories = a1.eligibleSubcategories,
        currentAssetType = a3,
        hide = a1.hide,
        deselectable = a1.deselectable,
    }
end

local function buildLayeredSlotSubcategory(a1, a2, a3, a4)
    -- Line: 35
    -- upvalues: SlotType (val)
    -- types: a2: string?, a4: number
    return {
        nameTranslationKey = a1.nameTranslationKey,
        icon = a1.icon,
        thumbnailUrl = a2,
        assetTypes = a1.assetTypes,
        editorSubcategory = a1.editorSubcategory,
        eligibleSubcategories = a1.eligibleSubcategories,
        currentAssetType = a3,
        hide = a1.hide,
        deselectable = a1.deselectable,
        slotType = SlotType.LayeredSlot,
        layerLimit = a1.layerLimit,
        layerIndex = a4,
    }
end

local function getHeadShapeFromEquippedAssets(a1) -- Line: 50; types: a1: table
    local v1 = a1[tostring(Enum.AvatarAssetType.DynamicHead.Value)]

    if v1 then
        for i, j in v1 do
            if j.headShape == "Default" then
                return nil
            end

            return j.headShape
        end
    end

    return nil
end

local function getClassicFaceOrDynamicHeadThumbnail(a1, a2) -- Line: 63; types: a1: table, a2: boolean
    local v1 = if not a2 then
        tostring(Enum.AvatarAssetType.Face.Value)
    else
        tostring(Enum.AvatarAssetType.DynamicHead.Value)
    local v2 = a1[v1]

    if v2 then
        for i, j in v2 do
            return (("rbxthumb://type=Asset&id=%*&w=150&h=150"):format(i))
        end
    end

    return nil
end

return function(a1, a2)
    -- Line: 80
    -- upvalues: SlotType (val), FFlagEnableSlotsHeadShapeThumbnail (val), getClassicFaceOrDynamicHeadThumbnail (val)
    -- types: a1: table, a2: table
    local assetTypes_2, headShape, v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11
    local v12 = {}
    local v13 = false
    local v14 = false
    local v15 = nil
    local v16 = nil
    local v17 = a2

    for i, j in a1, v15, v16 do
        if j.slotType ~= SlotType.LayeredSlot then
            assetTypes_2 = j.assetTypes
            v1 = false
            v2 = nil
            v3 = nil

            for k, n in assetTypes_2, v2, v3 do
                v5 = v17[tostring(n.Value)]
                v6 = false

                if v5 ~= nil then
                    v6 = next(v5)
                end

                if v6 then
                    if n ~= Enum.AvatarAssetType.Face then
                        if n == Enum.AvatarAssetType.DynamicHead then
                            v13 = true
                        end

                        v7 = nil
                        v8 = nil

                        for m, i5 in v5, v7, v8 do
                            v9 = ("rbxthumb://type=Asset&id=%*&w=150&h=150"):format(m)

                            if v13 and FFlagEnableSlotsHeadShapeThumbnail then
                                v10 = v17[tostring(Enum.AvatarAssetType.DynamicHead.Value)]

                                if v10 then
                                    for i6, i7 in v10 do
                                        headShape = if i7.headShape ~= "Default" then
                                            i7.headShape
                                        else
                                            nil

                                        if headShape then
                                            v9 = ("rbxthumb://type=Asset&id=%*&headshape=%*&w=150&h=150"):format(m, headShape)
                                        end

                                        table.insert(
                                            v12,
                                            {
                                                nameTranslationKey = j.nameTranslationKey,
                                                icon = j.icon,
                                                thumbnailUrl = v9,
                                                assetTypes = j.assetTypes,
                                                editorSubcategory = j.editorSubcategory,
                                                eligibleSubcategories = j.eligibleSubcategories,
                                                currentAssetType = n,
                                                hide = j.hide,
                                                deselectable = j.deselectable,
                                            }
                                        )

                                        v1 = true
                                        break
                                    end
                                end

                                headShape = nil

                                if headShape then
                                    v9 = ("rbxthumb://type=Asset&id=%*&headshape=%*&w=150&h=150"):format(m, headShape)
                                end
                            end

                            table.insert(
                                v12,
                                {
                                    nameTranslationKey = j.nameTranslationKey,
                                    icon = j.icon,
                                    thumbnailUrl = v9,
                                    assetTypes = j.assetTypes,
                                    editorSubcategory = j.editorSubcategory,
                                    eligibleSubcategories = j.eligibleSubcategories,
                                    currentAssetType = n,
                                    hide = j.hide,
                                    deselectable = j.deselectable,
                                }
                            )

                            v1 = true
                        end
                    else
                        v14 = true
                    end
                end
            end

            v2 = nil
            v3 = nil

            for i8, i9 in assetTypes_2, v2, v3 do
                if i9 == Enum.AvatarAssetType.Face then
                    if v13 or v14 then
                        v7 = getClassicFaceOrDynamicHeadThumbnail(v17, v13)
                        table.insert(
                            v12,
                            {
                                nameTranslationKey = j.nameTranslationKey,
                                icon = j.icon,
                                thumbnailUrl = v7,
                                assetTypes = j.assetTypes,
                                editorSubcategory = j.editorSubcategory,
                                eligibleSubcategories = j.eligibleSubcategories,
                                currentAssetType = i9,
                                hide = j.hide,
                                deselectable = j.deselectable,
                            }
                        )

                        v1 = true
                    end
                end
            end

            if not v1 then
                table.insert(
                    v12,
                    {
                        nameTranslationKey = j.nameTranslationKey,
                        icon = j.icon,
                        assetTypes = j.assetTypes,
                        editorSubcategory = j.editorSubcategory,
                        eligibleSubcategories = j.eligibleSubcategories,
                        hide = j.hide,
                        deselectable = j.deselectable,
                    }
                )
            end
        else
            v1 = j.layerLimit - 1

            for i10 = 0, v1 do
                v3 = false
                v4 = nil
                v5 = nil

                for i11, i12 in j.assetTypes, v4, v5 do
                    v7 = v17[tostring(i12.Value)]
                    v8 = false

                    if v7 ~= nil then
                        v8 = next(v7)
                    end

                    if v8 then
                        for i13, i14 in v7 do
                            if i14.order == i10 then
                                v11 = ("rbxthumb://type=Asset&id=%*&w=150&h=150"):format(i13)
                                table.insert(
                                    v12,
                                    {
                                        nameTranslationKey = j.nameTranslationKey,
                                        icon = j.icon,
                                        thumbnailUrl = v11,
                                        assetTypes = j.assetTypes,
                                        editorSubcategory = j.editorSubcategory,
                                        eligibleSubcategories = j.eligibleSubcategories,
                                        currentAssetType = i12,
                                        hide = j.hide,
                                        deselectable = j.deselectable,
                                        slotType = SlotType.LayeredSlot,
                                        layerLimit = j.layerLimit,
                                        layerIndex = i10,
                                    }
                                )

                                v3 = true
                                break
                            end
                        end
                    end
                end

                if not v3 then
                    table.insert(
                        v12,
                        {
                            nameTranslationKey = j.nameTranslationKey,
                            icon = j.icon,
                            assetTypes = j.assetTypes,
                            editorSubcategory = j.editorSubcategory,
                            eligibleSubcategories = j.eligibleSubcategories,
                            hide = j.hide,
                            deselectable = j.deselectable,
                            slotType = SlotType.LayeredSlot,
                            layerLimit = j.layerLimit,
                            layerIndex = i10,
                        }
                    )
                end
            end
        end
    end

    return v12
end