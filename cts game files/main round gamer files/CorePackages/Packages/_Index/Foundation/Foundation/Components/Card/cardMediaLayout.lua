-- Script path: game:GetService("CorePackages").Packages._Index.Foundation.Foundation.Components.Card.cardMediaLayout
-- Decompile time: 4.97 ms

local Foundation = script:FindFirstAncestor("Foundation")
local CardMediaAspectRatio = require(Foundation.Enums.CardMediaAspectRatio)
local CardMediaPlacement = require(Foundation.Enums.CardMediaPlacement)
local MediaScrimType = require(Foundation.Enums.MediaScrimType)

require(script.Parent.Types)

local Flags = require(Foundation.Utility.Flags)
local Constants = require(Foundation.Constants)
local Ratio2x1 = CardMediaAspectRatio.Ratio2x1
local Ratio1x1 = CardMediaAspectRatio.Ratio1x1
local LeftToRightHeavy = MediaScrimType.LeftToRightHeavy
local u32 = {
    [CardMediaAspectRatio.Ratio1x1] = 1,
    [CardMediaAspectRatio.Ratio5x4] = 1.25,
    [CardMediaAspectRatio.Ratio4x3] = 1.3333333333333333,
    [CardMediaAspectRatio.Ratio3x2] = 1.5,
    [CardMediaAspectRatio.Ratio16x9] = 1.7777777777777777,
    [CardMediaAspectRatio.Ratio2x1] = 2,
}

return {
    resolve = function(a1)
        -- Line: 46
        -- upvalues: CardMediaPlacement (val), Flags (val), Constants (val), u32 (val), Ratio2x1 (val)
        -- upvalues: LeftToRightHeavy (val), Ratio1x1 (val), CardMediaAspectRatio (val)
        if typeof(a1) == "string" then
            return {
                hasExplicitWidth = false,
                image = a1,
                placement = CardMediaPlacement.End,
                width = if not Flags.FoundationCardSideMediaAspectRatio then
                    Constants.CARD_SIDE_MEDIA_DEFAULT_WIDTH
                else
                    0,
                aspectRatio = u32[Ratio2x1],
                scrimType = LeftToRightHeavy,
                sideAspectRatio = u32[Ratio1x1],
            }
        end

        if typeof(a1) ~= "table" then
            return nil
        end

        local placement = a1.placement or CardMediaPlacement.End
        local v1 = true

        if placement ~= CardMediaPlacement.Start then
            v1 = placement == CardMediaPlacement.End
        end

        local width = if not v1 then nil else a1.width
        local aspectRatio = if placement ~= CardMediaPlacement.Bottom then
            Ratio2x1
        else
            if a1.aspectRatio == nil then Ratio2x1 else a1.aspectRatio
        local Ratio16x9 = if a1.aspectRatio ~= CardMediaAspectRatio.Ratio16x9 then
            Ratio1x1
        else
            CardMediaAspectRatio.Ratio16x9
        local v2 = {image = a1.image, placement = placement}
        v2.width = if width == nil then
            if not Flags.FoundationCardSideMediaAspectRatio then
                Constants.CARD_SIDE_MEDIA_DEFAULT_WIDTH
            else
                0
        else
            width
        v2.aspectRatio = u32[aspectRatio]
        v2.scrimType = if not a1.scrim then
            LeftToRightHeavy
        else
            if not a1.scrim.type then LeftToRightHeavy else a1.scrim.type
        v2.sideAspectRatio = u32[Ratio16x9]
        v2.hasExplicitWidth = width ~= nil

        return v2
    end,
    getBottomHeight = function(a1, a2) -- Line: 87; upvalues: CardMediaPlacement (val); types: a1: table?, a2: number
        if a1 ~= nil and a1.placement == CardMediaPlacement.Bottom then
            return (math.round(a2 / a1.aspectRatio))
        end

        return 0
    end,
    getSideMediaWidth = function(a1, a2, a3)
        -- Line: 102
        -- upvalues: Flags (val), CardMediaPlacement (val), Constants (val)
        -- types: a1: table, a2: number, a3: number
        local FoundationCardSideMediaAspectRatio = Flags.FoundationCardSideMediaAspectRatio

        if FoundationCardSideMediaAspectRatio then
            FoundationCardSideMediaAspectRatio = false

            if a1 ~= nil then
                local placement = a1.placement
                FoundationCardSideMediaAspectRatio = true

                if placement ~= CardMediaPlacement.Start then
                    FoundationCardSideMediaAspectRatio = placement == CardMediaPlacement.End
                end

                if FoundationCardSideMediaAspectRatio then
                    FoundationCardSideMediaAspectRatio = not a1.hasExplicitWidth
                end
            end
        end

        if not FoundationCardSideMediaAspectRatio then
            return a1.width
        end

        return (math.round((math.min(a3 * a1.sideAspectRatio, a2 * Constants.CARD_SIDE_MEDIA_MAX_WIDTH_SCALE))))
    end,
    needsMeasuredHeight = function(a1) -- Line: 95; upvalues: Flags (val), CardMediaPlacement (val); types: a1: table?
        local FoundationCardSideMediaAspectRatio = Flags.FoundationCardSideMediaAspectRatio

        if FoundationCardSideMediaAspectRatio then
            FoundationCardSideMediaAspectRatio = false

            if a1 ~= nil then
                local placement = a1.placement
                FoundationCardSideMediaAspectRatio = true

                if placement ~= CardMediaPlacement.Start then
                    FoundationCardSideMediaAspectRatio = placement == CardMediaPlacement.End
                end

                if FoundationCardSideMediaAspectRatio then
                    FoundationCardSideMediaAspectRatio = not a1.hasExplicitWidth
                end
            end
        end

        return FoundationCardSideMediaAspectRatio
    end,
    isSidePlacement = function(a1) -- Line: 42; upvalues: CardMediaPlacement (val)
        local v1 = true

        if a1 ~= CardMediaPlacement.Start then
            v1 = a1 == CardMediaPlacement.End
        end

        return v1
    end,
}