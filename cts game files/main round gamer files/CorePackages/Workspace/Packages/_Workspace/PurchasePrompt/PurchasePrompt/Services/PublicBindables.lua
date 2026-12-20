-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.PurchasePrompt.PurchasePrompt.Services.PublicBindables
-- Decompile time: 0.60 ms

return {
    new = function(a1) -- Line: 7; types: a1: table
        local v1 = {}
        local v2 = {
            __tostring = function() -- Line: 11
                return "Service(PublicBindables)"
            end,
        }

        setmetatable(v1, v2)

        function v1.getWindowStateChangedBindable() -- Line: 16; upvalues: a1 (val)
            return a1.windowStateChangedBindable
        end

        return v1
    end,
}