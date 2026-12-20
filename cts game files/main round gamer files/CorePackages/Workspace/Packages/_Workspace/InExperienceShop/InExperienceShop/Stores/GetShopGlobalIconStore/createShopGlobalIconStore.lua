-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.InExperienceShop.InExperienceShop.Stores.GetShopGlobalIconStore.createShopGlobalIconStore
-- Decompile time: 1.27 ms

local Parent = (script:FindFirstAncestor("InExperienceShop")).Parent
local createSignal = require(Parent.Signals).createSignal

return function() -- Line: 16; upvalues: createSignal (val)
    local v1, v2 = createSignal(false)
    local u6, v3 = createSignal(false)
    local u10, v4 = createSignal(false)
    local v5, v6 = createSignal(nil)

    return {
        getEnabled = v1,
        setEnabled = v2,
        getStatusIndicatorEnabled = function(a1) -- Line: 24; upvalues: u6 (val), u10 (val)
            return u6(a1) or u10(a1)
        end,
        setStatusIndicatorEnabled = v3,
        setFreeTrialStatusIndicatorEnabled = v4,
        getIconInstance = v5,
        setIconInstance = v6,
    }
end