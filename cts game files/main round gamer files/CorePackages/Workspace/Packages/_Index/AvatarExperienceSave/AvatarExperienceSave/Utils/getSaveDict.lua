-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.AvatarExperienceSave.AvatarExperienceSave.Utils.getSaveDict
-- Decompile time: 2.36 ms

local AvatarExperienceSave = script:FindFirstAncestor("AvatarExperienceSave")
local Parent = AvatarExperienceSave.Parent
local tutils = require(Parent.tutils)

require(AvatarExperienceSave.Context.AvatarSaveContext)

local FFlagAXBackgroundsPersistence = (require(Parent.AvatarExperienceFlags)).FFlagAXBackgroundsPersistence

local function filterEmptyDicts(a1) -- Line: 19; types: a1: table
    local v1 = table.clone(a1)

    for i, j in v1 do
        if type(j) == "table" and next(j) == nil then
            v1[i] = nil
        end
    end

    return v1
end

local function deepEqualWithoutEmptyDicts(a1, a2)
    -- Line: 29
    -- upvalues: filterEmptyDicts (val), tutils (val)
    -- types: a1: table, a2: table
    return tutils.deepEqual(filterEmptyDicts(a1), (filterEmptyDicts(a2)))
end

return function(a1, a2)
    -- Line: 39
    -- upvalues: FFlagAXBackgroundsPersistence (val), filterEmptyDicts (val), tutils (val)
    local equipped = a1.equipped
    local equipped_2 = a2.equipped
    local v1 = if not FFlagAXBackgroundsPersistence then
        nil
    else
        equipped.BackgroundAssetId ~= equipped_2.BackgroundAssetId
    local v2 = {
        BodyColors = not tutils.deepEqual(filterEmptyDicts(equipped.BodyColor3s), (filterEmptyDicts(equipped_2.BodyColor3s))),
        AvatarType = equipped.AvatarType ~= equipped_2.AvatarType,
        Scales = not tutils.deepEqual(filterEmptyDicts(equipped.AvatarScales), (filterEmptyDicts(equipped_2.AvatarScales))),
    }
    local EquippedAssets = equipped.EquippedAssets

    if EquippedAssets then
        local EquippedAssets_2 = equipped.EquippedAssets
        local EquippedAssets_3 = equipped_2.EquippedAssets
        EquippedAssets = not tutils.deepEqual(filterEmptyDicts(EquippedAssets_2), (filterEmptyDicts(EquippedAssets_3)))
    end

    v2.Assets = EquippedAssets
    v2.Emotes = not tutils.deepEqual(filterEmptyDicts(equipped.EquippedEmotes.slotInfo), (filterEmptyDicts(equipped_2.EquippedEmotes.slotInfo)))
    v2.Background = v1

    return v2
end