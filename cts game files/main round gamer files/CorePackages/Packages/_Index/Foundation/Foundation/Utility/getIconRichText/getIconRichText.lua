-- Script path: game:GetService("CorePackages").Packages._Index.Foundation.Foundation.Utility.getIconRichText.getIconRichText
-- Decompile time: 0.91 ms

local Parent = (script:FindFirstAncestor("Foundation")).Parent
local BuilderIcons = require(Parent.BuilderIcons)
local Font = BuilderIcons.Font
local IconVariant = BuilderIcons.IconVariant

return function(a1, a2) -- Line: 8; upvalues: IconVariant (val), Font (val); types: a1: string
    local v1 = Font[a2 or IconVariant.Regular]
    return (("<font family=\"%*\" weight=\"%*\">%*</font>"):format(v1.Family, v1.Weight.Value, a1))
end