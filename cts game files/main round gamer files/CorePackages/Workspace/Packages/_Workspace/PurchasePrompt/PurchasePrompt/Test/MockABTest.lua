-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.PurchasePrompt.PurchasePrompt.Test.MockABTest
-- Decompile time: 0.68 ms

return {
    new = function(a1) -- Line: 9; types: a1: table?
        local v1 = {}
        local u3 = a1

        if not u3 then
            u3 = {}
        end

        function v1.getLayerData(a1) -- Line: 14; upvalues: u3 (val)
            return u3[a1]
        end

        function v1.logUserLayerExposure(a1) -- Line: 18; upvalues: u3 (val)
            return u3[a1]
        end

        return v1
    end,
}