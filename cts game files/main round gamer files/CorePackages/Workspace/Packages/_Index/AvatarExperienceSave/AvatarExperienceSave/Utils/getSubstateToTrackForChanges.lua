-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.AvatarExperienceSave.AvatarExperienceSave.Utils.getSubstateToTrackForChanges
-- Decompile time: 1.59 ms

local AvatarExperienceSave = script:FindFirstAncestor("AvatarExperienceSave")
local Parent = AvatarExperienceSave.Parent
local Dash = require(Parent.Dash)

require(AvatarExperienceSave.Context.AvatarSaveContext)

local FFlagAXBackgroundsPersistence = (require(Parent.AvatarExperienceFlags)).FFlagAXBackgroundsPersistence

return function(a1, a2) -- Line: 25; upvalues: Dash (val), FFlagAXBackgroundsPersistence (val); types: a2: boolean?
    local v1
    local v2 = {}

    if a1.tryOn.OutfitTryOn.TryOnItems then
        local v3
        local v4 = nil
        v1 = nil

        for i, j in a1.tryOn.OutfitTryOn.TryOnItems, v4, v1 do
            v3 = if not a2 then j else Dash.omit(
                j,
                {"order"}
            )
            v2[i] = v3
        end
    end

    local v5 = {}

    if a1.equipped.EquippedAssets then
        local v6, v7, v8, v9
        v1 = nil
        local v10 = nil

        for k, n in a1.equipped.EquippedAssets, v1, v10 do
            v5[k] = {}
            v6 = nil
            v7 = nil

            for m, i5 in n, v6, v7 do
                v8 = v5[k]
                v9 = if not a2 then i5 else Dash.omit(
                    i5,
                    {"order"}
                )
                v8[m] = v9
            end
        end
    end

    return {
        OutfitTryOn = {
            TryOnItems = v2,
            LookId = a1.tryOn.OutfitTryOn.LookId,
            LookType = a1.tryOn.OutfitTryOn.LookType,
            BodyColor3s = a1.tryOn.OutfitTryOn.BodyColor3s,
            BodyPartColorRangeIds = a1.tryOn.OutfitTryOn.BodyPartColorRangeIds,
            Scale = a1.tryOn.OutfitTryOn.Scale,
        },
        LastSavedTriedOnOutfit = a1.tryOn.LastSavedTriedOnOutfit,
        AvatarType = a1.equipped.AvatarType,
        AvatarScales = a1.equipped.AvatarScales,
        BodyColor3s = a1.equipped.BodyColor3s,
        BodyPartRangeIds = a1.equipped.BodyPartRangeIds,
        EquippedAssets = v5,
        EquippedEmotes = {slotInfo = a1.equipped.EquippedEmotes.slotInfo},
        BackgroundAssetId = if not FFlagAXBackgroundsPersistence then nil else a1.equipped.BackgroundAssetId,
    }
end