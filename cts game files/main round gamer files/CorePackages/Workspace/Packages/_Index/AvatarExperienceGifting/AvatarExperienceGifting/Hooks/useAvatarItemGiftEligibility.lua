-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.AvatarExperienceGifting.AvatarExperienceGifting.Hooks.useAvatarItemGiftEligibility
-- Decompile time: 1.22 ms

local AvatarExperienceGifting = script:FindFirstAncestor("AvatarExperienceGifting")
local Parent = AvatarExperienceGifting.Parent
local React = require(Parent.React)
local Gifting = require(Parent.Gifting)
local buildGiftItem = require(AvatarExperienceGifting.Utils.buildGiftItem)
local useGiftEligibility = Gifting.Hooks.useGiftEligibility

return function(a1, a2)
    -- Line: 11
    -- upvalues: React (val), buildGiftItem (val), useGiftEligibility (val)
    -- types: a1: string?
    return useGiftEligibility(
        React.useMemo(
            function() -- Line: 15; upvalues: buildGiftItem (upval), a1 (val)
                local v1 = buildGiftItem(a1)

                if v1 ~= nil then
                    return {v1}
                end

                return nil
            end,
            {a1}
        ),
        a2
    )
end