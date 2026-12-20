-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AvatarExperienceCommon.AvatarExperienceCommon.Components.CatalogItemCard.useSelectedOverlayButton
-- Decompile time: 2.87 ms

local Parent = script:FindFirstAncestor("AvatarExperienceCommon").Parent
local Foundation = require(Parent.Foundation)
local Responsive = require(Parent.Responsive)
local useTokens = Foundation.Hooks.useTokens

return function(a1) -- Line: 18; upvalues: useTokens (val), Responsive (val); types: a1: boolean
    local v1 = useTokens()
    local v2 = Responsive.useLastInput()
    local v3 = Responsive.useIsSpatial()
    local v4 = false

    if v2 == Responsive.Input.Directional then
        v4 = not v3
    end

    return {
        isVisible = a1 and not v4,
        height = v1.Size.Size_700,
        bottomOffset = v1.Gap.XXSmall,
        occupiedHeight = v1.Size.Size_700 + v1.Gap.XXSmall,
    }
end