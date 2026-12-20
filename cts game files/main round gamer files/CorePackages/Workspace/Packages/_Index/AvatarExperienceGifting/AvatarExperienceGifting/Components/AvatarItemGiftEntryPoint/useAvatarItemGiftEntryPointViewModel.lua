-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.AvatarExperienceGifting.AvatarExperienceGifting.Components.AvatarItemGiftEntryPoint.useAvatarItemGiftEntryPointViewModel
-- Decompile time: 1.90 ms

local AvatarExperienceGifting = script:FindFirstAncestor("AvatarExperienceGifting")
local Parent = AvatarExperienceGifting.Parent
local React = require(Parent.React)

require(Parent.Gifting)

local AvatarExperienceNavigation = require(Parent.AvatarExperienceNavigation)
local useNavigation = require(Parent.Navigation).useNavigation

require(script.Parent.AvatarItemGiftEntryPointView)

local useAvatarItemGiftEligibility = require(AvatarExperienceGifting.Hooks.useAvatarItemGiftEligibility)
local AvatarScreen = AvatarExperienceNavigation.Enums.AvatarScreen

return function(a1)
    -- Line: 23
    -- upvalues: useNavigation (val), useAvatarItemGiftEligibility (val), React (val), AvatarScreen (val)
    -- types: a1: table
    local collectibleItemId = a1.collectibleItemId
    local isCircular = a1.isCircular
    local LayoutOrder = a1.LayoutOrder
    local u5 = useNavigation()
    local v1 = useAvatarItemGiftEligibility(collectibleItemId, a1.eligibilityDeps)
    local areItemsGiftable = v1.areItemsGiftable
    local canGift = v1.canGift
    local v2 = {canGift, collectibleItemId, u5}
    local u19 = React.useCallback(
        function() -- Line: 36; upvalues: canGift (val), collectibleItemId (val), u5 (val), AvatarScreen (upval)
            if canGift and collectibleItemId ~= nil and collectibleItemId ~= "" then
                u5.navigate(
                    AvatarScreen.SendGiftRecipientPicker,
                    {collectibleItemId = collectibleItemId}
                )
            end
        end,
        v2
    )
    local v3 = {u19, isCircular, LayoutOrder}

    return {
        isVisible = areItemsGiftable,
        buttonProps = React.useMemo(
            function() -- Line: 46; upvalues: u19 (val), isCircular (val), LayoutOrder (val)
                return {onActivated = u19, isCircular = isCircular, LayoutOrder = LayoutOrder}
            end,
            v3
        ),
    }
end