-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.Moments.Moments.Utils.getColorStyleWithTransparency
-- Decompile time: 0.61 ms

local Parent = (script:FindFirstAncestor("Moments")).Parent
require(Parent.Foundation)

return function(a1, a2) -- Line: 10; types: a2: number
    return {Color3 = a1.Color3, Transparency = 1 - (1 - (a1.Transparency or 0)) * (1 - a2)}
end