-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.MomentsCommon.MomentsCommon.Components.Reaction.ReactionAssets
-- Decompile time: 1.69 ms

local GuiService = game:GetService("GuiService")
local MomentsCommon = script:FindFirstAncestor("MomentsCommon")
local ReactionSize = require(MomentsCommon.Enums.ReactionSize)
local ReactionType = require(MomentsCommon.Enums.ReactionType)
local u18 = {
    [ReactionType.ThumbsUp] = "thumbs-up",
    [ReactionType.Heart] = "heart",
    [ReactionType.LaughJoy] = "laugh-joy",
    [ReactionType.Wow] = "wow",
    [ReactionType.Cry] = "crying",
    [ReactionType.Fire] = "fire",
    [ReactionType.Skull] = "skull",
}
local u33 = {
    [ReactionSize.XSmall] = "xsmall",
    [ReactionSize.Small] = "small",
    [ReactionSize.Medium] = "medium",
    [ReactionSize.Large] = "large",
}
local u42 = {
    [ReactionSize.XSmall] = 20,
    [ReactionSize.Small] = 24,
    [ReactionSize.Medium] = 32,
    [ReactionSize.Large] = 48,
}
local u56 = game:DefineFastFlag("MomentsUpdateReactionIllustrationQuality", false)

local function getScaleSuffix(a1) -- Line: 39; types: a1: number
    if a1 > 2.5 then
        return "@3x"
    end

    if a1 > 1.5 then
        return "@2x"
    end

    return ""
end

return {
    getAssetKey = function(a1) -- Line: 48; upvalues: u18 (val)
        return u18[a1]
    end,
    getAnimatedImageUri = function(a1) -- Line: 74; types: a1: string
        return (("rbxasset://textures/ui/Moments/Reactions/Animated/%*.png"):format(a1))
    end,
    getSizeKey = function(a1) -- Line: 52; upvalues: u33 (val)
        return u33[a1]
    end,
    getSizePixels = function(a1) -- Line: 56; upvalues: u42 (val)
        return u42[a1]
    end,
    getStaticImageUri = function(a1, a2, a3)
        -- Line: 60
        -- upvalues: u18 (val), u33 (val), u56 (val), GuiService (val)
        -- types: a3: number?
        local v1 = u18[a1]
        local v2 = u33[a2]

        if v1 ~= nil and v2 ~= nil then
            local v3

            if not u56 then
                v3 = ""
            else
                local ResolutionScale = a3 or GuiService:GetResolutionScale()
                v3 = if not (ResolutionScale > 2.5) then
                    if not (ResolutionScale > 1.5) then "" else "@2x"
                else
                    "@3x"
            end

            return (("rbxasset://textures/ui/Moments/Reactions/%*-%*%*.png"):format(v1, v2, v3))
        end

        return nil
    end,
    getStickerImageUri = function(a1) -- Line: 80; upvalues: u18 (val)
        local v1 = u18[a1]

        if v1 == nil then
            return nil
        end

        return (("rbxasset://textures/ui/Moments/Reactions/%*-large@3x.png"):format(v1))
    end,
}