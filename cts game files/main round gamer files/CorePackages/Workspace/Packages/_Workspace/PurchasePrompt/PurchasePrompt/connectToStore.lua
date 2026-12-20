-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.PurchasePrompt.PurchasePrompt.connectToStore
-- Decompile time: 1.69 ms

local Parent = (script:FindFirstAncestor("PurchasePrompt")).Parent
local RoactRodux = require(Parent.PurchasePromptDeps).RoactRodux

return function(a1, a2) -- Line: 12; upvalues: RoactRodux (val)
    return function(a1_2) -- Line: 13; upvalues: RoactRodux (upval), a1 (val), a2 (val)
        local v1 = RoactRodux.UNSTABLE_connect2(a1, a2)(a1_2)

        function v1.getUnconnected() -- Line: 16; upvalues: a1_2 (val)
            return a1_2
        end

        return v1
    end
end