-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AvatarExperienceCommon.AvatarExperienceCommon.Backgrounds.buildOutfitProfileConfiguration
-- Decompile time: 5.83 ms

local AvatarExperienceCommon = script:FindFirstAncestor("AvatarExperienceCommon")
local FFlagAXOutfitSaveSkipUnownedTryOnBackground = (require(AvatarExperienceCommon.Parent.AvatarExperienceFlags)).FFlagAXOutfitSaveSkipUnownedTryOnBackground
local selectActiveBackground = require(script.Parent.selectActiveBackground)
local selectTryOnBackgroundId = require(script.Parent.selectTryOnBackgroundId)
local NO_BACKGROUND_ASSET_ID = (require(script.Parent.constants)).NO_BACKGROUND_ASSET_ID

local function isAssetOwned(a1, a2) -- Line: 20; types: a2: number
    local AvatarExperience = a1 and a1.AvatarExperience or a1
    local Common = AvatarExperience
        and AvatarExperience.Common and AvatarExperience.Common.AssetInfos
    local v1 = Common and Common[tostring(a2)]
    local v2 = false

    if v1 ~= nil then
        v2 = v1.isOwned == true
    end

    return v2
end

return function(a1)
    -- Line: 27
    -- upvalues: selectActiveBackground (val), FFlagAXOutfitSaveSkipUnownedTryOnBackground (val)
    -- upvalues: selectTryOnBackgroundId (val), NO_BACKGROUND_ASSET_ID (val)
    local v1 = selectActiveBackground(a1)

    if FFlagAXOutfitSaveSkipUnownedTryOnBackground and v1 ~= nil and v1 == selectTryOnBackgroundId(a1) then
        local AvatarExperience = a1 and a1.AvatarExperience or a1
        local Common = AvatarExperience
            and AvatarExperience.Common and AvatarExperience.Common.AssetInfos
        local v2 = Common and Common[tostring(v1)]
        local v3 = false

        if v2 ~= nil then
            v3 = v2.isOwned == true
        end

        if not v3 then
            v1 = selectActiveBackground(
                a1,
                {ignoreTryOn = true}
            )
        end
    end

    return {BackgroundAssetId = if v1 == nil then NO_BACKGROUND_ASSET_ID else v1}
end