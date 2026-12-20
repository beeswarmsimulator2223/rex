-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.AuthCommon.AuthCommon.Stores.GetPasswordManagerUsageStore.createPasswordManagerUsageStore
-- Decompile time: 0.73 ms

local Parent = (script:FindFirstAncestor("AuthCommon")).Parent
local Signals = require(Parent.Signals)

return function() -- Line: 16; upvalues: Signals (val)
    local v1, u4 = Signals.createSignal(false)
    local v2, u9 = Signals.createSignal(false)
    local v3, u14 = Signals.createSignal(false)

    return {
        getLoggedinUsingSavedPassword = v1,
        setLoggedinUsingSavedPassword = u4,
        getSavedPasswordAfterLogin = v2,
        setSavedPasswordAfterLogin = u9,
        getPasswordManagerMediatedSignup = v3,
        setPasswordManagerMediatedSignup = u14,
        resetAll = function() -- Line: 21; upvalues: u4 (val), u9 (val), u14 (val)
            u4(false)
            u9(false)
            u14(false)
        end,
    }
end