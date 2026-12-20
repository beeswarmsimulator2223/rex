-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.AuthCommon.AuthCommon.Stores.GetCredentialsAvailabilityStore.createCredentialsAvailabilityStore
-- Decompile time: 0.90 ms

local Parent = (script:FindFirstAncestor("AuthCommon")).Parent
local Signals = require(Parent.Signals)

return function() -- Line: 17; upvalues: Signals (val)
    local v1, v2 = Signals.createSignal(false)
    local v3, v4 = Signals.createSignal(false)
    local v5, v6 = Signals.createSignal(false)
    local v7, v8 = Signals.createSignal(false)

    return {
        getFido2Available = v1,
        setFido2Available = v2,
        getFido2SupportsDeviceBoundOnly = v3,
        setFido2SupportsDeviceBoundOnly = v4,
        getPasswordsAvailable = v5,
        setPasswordsAvailable = v6,
        getV2InterfaceSupported = v7,
        setV2InterfaceSupported = v8,
    }
end