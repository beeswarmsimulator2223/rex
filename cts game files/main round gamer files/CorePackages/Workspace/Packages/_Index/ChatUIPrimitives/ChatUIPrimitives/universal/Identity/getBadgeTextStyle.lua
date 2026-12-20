-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.ChatUIPrimitives.ChatUIPrimitives.universal.Identity.getBadgeTextStyle
-- Decompile time: 0.84 ms

local Parent = (script:FindFirstAncestor("ChatUIPrimitives")).Parent
require(Parent.Foundation)

return function(a1, a2) -- Line: 12; types: a1: userdata
    local Emphasis = a2.LightMode.Content.Emphasis
    local Emphasis_2 = a2.DarkMode.Content.Emphasis
    local success, err = pcall(function() -- Line: 16; upvalues: a1 (val), Emphasis (val), Emphasis_2 (val)
        return a1:GetContrastingColor(Emphasis.Color3, Emphasis_2.Color3)
    end)

    if success and err == Emphasis.Color3 then
        return Emphasis
    end

    return Emphasis_2
end