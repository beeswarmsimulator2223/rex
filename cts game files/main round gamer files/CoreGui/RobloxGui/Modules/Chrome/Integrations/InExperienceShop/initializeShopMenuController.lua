-- Script path: game:GetService("CoreGui").RobloxGui.Modules.Chrome.Integrations.InExperienceShop.initializeShopMenuController
-- Decompile time: 0.40 ms

return function(a1, a2) -- Line: 19; types: a1: userdata, a2: table
    a2:connect(function(a1_2) -- Line: 20; upvalues: a1 (val)
        a1:SetMenuIsOpen(a1_2, "in_experience_shop")
    end)
end