-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.PurchasePrompt.PurchasePrompt.Utils.getExperienceProductImageUrl
-- Decompile time: 0.65 ms

return function(a1, a2) -- Line: 1; types: a1: string?
    if a1 and a1 ~= "" then
        return a1
    end

    return string.format("rbxthumb://type=GameIcon&id=%s&w=150&h=150", (tostring(a2)))
end