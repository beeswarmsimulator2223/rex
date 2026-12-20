-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.PurchasePrompt.PurchasePrompt.Services.ABTest
-- Decompile time: 1.76 ms

local Parent = (script:FindFirstAncestor("PurchasePrompt")).Parent
local IXPServiceWrapper = require(Parent.IxpServiceWrapper).IXPServiceWrapper

return {
    new = function() -- Line: 15; upvalues: IXPServiceWrapper (val)
        local v1 = {}
        local v2 = {
            __tostring = function() -- Line: 19
                return "Service(ABTest)"
            end,
        }

        setmetatable(v1, v2)

        function v1.getLayerData(a1) -- Line: 24; upvalues: IXPServiceWrapper (upval)
            return IXPServiceWrapper:GetLayerData(a1)
        end

        function v1.logUserLayerExposure(a1) -- Line: 28; upvalues: IXPServiceWrapper (upval)
            IXPServiceWrapper:LogUserLayerExposure(a1)
        end

        return v1
    end,
}