-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.SocialUpsell.SocialUpsell.Thunks.ShowFAESocialUpsellOverlay
-- Decompile time: 1.22 ms

local SocialUpsell = script:FindFirstAncestor("SocialUpsell")
local Parent = SocialUpsell.Parent
local SetCentralOverlay = require(Parent.CentralOverlay).Actions.SetCentralOverlay
local SocialUpsellType = require(SocialUpsell.Enum.SocialUpsellType)
local CentralOverlayType = (require(Parent.RobloxAppEnums)).CentralOverlayType

return function(a1)
    -- Line: 15
    -- upvalues: SetCentralOverlay (val), CentralOverlayType (val), SocialUpsellType (val)
    -- types: a1: table
    return function(a1_2)
        -- Line: 16
        -- upvalues: SetCentralOverlay (upval), CentralOverlayType (upval), a1 (val), SocialUpsellType (upval)
        a1_2:dispatch(
            (SetCentralOverlay(
                CentralOverlayType.SocialUpsellOverlay,
                {data = a1, upsellType = SocialUpsellType.FacialAgeEstimation}
            ))
        )
    end
end