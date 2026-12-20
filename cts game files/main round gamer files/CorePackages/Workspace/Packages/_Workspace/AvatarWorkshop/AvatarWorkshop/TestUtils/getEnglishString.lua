-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AvatarWorkshop.AvatarWorkshop.TestUtils.getEnglishString
-- Decompile time: 0.51 ms

local Parent = (script:FindFirstAncestor("AvatarWorkshop")).Parent
local u12 = require(Parent.InExperienceLocales).Localization.new("en-us")

return function(a1, a2) -- Line: 11; upvalues: u12 (val); types: a1: string, a2: table?
    return u12:Format(a1, a2)
end