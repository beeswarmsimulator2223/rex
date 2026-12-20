-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.SocialUpsell.SocialUpsell.Components.InAppSocialUpsellOverlayWrapper
-- Decompile time: 4.13 ms

local SocialUpsell = script:FindFirstAncestor("SocialUpsell")
local Parent = SocialUpsell.Parent
local Cryo = require(Parent.Cryo)
local React = require(Parent.React)
local SocialUpsellType = require(SocialUpsell.Enum.SocialUpsellType)
local UpsellEntrySurfaceType = require(SocialUpsell.Analytics.Enum.UpsellEntrySurfaceType)
local FAEUpsellOverlay = require(SocialUpsell.Components.FAEUpsellOverlay)
local FFlagEnableAEGIS2CommsFAEUpsell = (require(Parent.SharedFlags)).FFlagEnableAEGIS2CommsFAEUpsell
local u29 = {
    isInExperience = false,
    upsellEntrySurface = UpsellEntrySurfaceType.Unknown,
    upsellType = SocialUpsellType.Unknown,
}

return function(a1)
    -- Line: 27
    -- upvalues: React (val), Cryo (val), u29 (val), FFlagEnableAEGIS2CommsFAEUpsell (val), SocialUpsellType (val)
    -- upvalues: FAEUpsellOverlay (val)
    -- types: a1: table
    return (React.useMemo(
        function()
            -- Line: 28
            -- upvalues: Cryo (upval), u29 (upval), a1 (val), FFlagEnableAEGIS2CommsFAEUpsell (upval)
            -- upvalues: SocialUpsellType (upval), React (upval), FAEUpsellOverlay (upval)
            local v1 = nil
            local union = Cryo.Dictionary.union
            local data = a1.data or {}
            local v2 = union(u29, data)
            v2.containerRef = a1.containerRef

            if not FFlagEnableAEGIS2CommsFAEUpsell then
                v2.isInExperience = false
            end

            if a1.upsellType == SocialUpsellType.FacialAgeEstimation then
                v1 = React.createElement(FAEUpsellOverlay, v2)
            end

            return v1
        end,
        {a1.upsellType, a1.data}
    ))
end