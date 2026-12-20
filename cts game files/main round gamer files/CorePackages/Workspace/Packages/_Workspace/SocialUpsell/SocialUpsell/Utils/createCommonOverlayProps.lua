-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.SocialUpsell.SocialUpsell.Utils.createCommonOverlayProps
-- Decompile time: 1.13 ms

local Parent = (script:FindFirstAncestor("SocialUpsell")).Parent
local Cryo = require(Parent.Cryo)
local u9 = {}

return function(a1, a2) -- Line: 8; upvalues: Cryo (val), u9 (val)
    return Cryo.Dictionary.join(
        a1 or u9,
        {isInExperience = if not a2 then false else a2.isInExperience}
    )
end