-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AvatarSwitcher.AvatarSwitcher.Components.OutfitsGrid.useOutfitsGridProps
-- Decompile time: 1.86 ms

local AvatarSwitcher = script:FindFirstAncestor("AvatarSwitcher")
local Parent = AvatarSwitcher.Parent
local SignalsReact = require(Parent.SignalsReact)
local getAvatarSwitcherStore = require(AvatarSwitcher.Stores.getAvatarSwitcherStore)

require(AvatarSwitcher.types)

local ExperienceAvatarSupportType = require(AvatarSwitcher.Enums.ExperienceAvatarSupportType)
local u25 = game:DefineFastInt("AvatarSwitcherShimmerTiles", 12)

return function()
    -- Line: 19
    -- upvalues: SignalsReact (val), getAvatarSwitcherStore (val), ExperienceAvatarSupportType (val), u25 (val)
    local v1 = SignalsReact.useSignalState(getAvatarSwitcherStore)
    local v2 = SignalsReact.useSignalState(v1.getOutfits)
    local v3 = SignalsReact.useSignalState(v1.getLastPageReached)
    local v4 = SignalsReact.useSignalState(v1.getExperienceAvatarSupportType)
        == ExperienceAvatarSupportType.NoSupport

    if #v2 == 0 and not v3 then
        for i = 1, u25 do
            table.insert(
                {},
                {}
            )
        end
    end

    return {
        outfits = v2,
        lastPageReached = v3,
        fetchNextOutfitsPage = v1.fetchNextOutfitsPage,
        disabled = v4,
    }
end