-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.AuthCommon.AuthCommon.Utils.parseCredentialsProtocolIsAvailableResponse
-- Decompile time: 0.88 ms

local Parent = (script:FindFirstAncestor("AuthCommon")).Parent
local GetFFlagLuaAppSignupPasskeyAvailabilityPreflight = require(Parent.SharedFlags).GetFFlagLuaAppSignupPasskeyAvailabilityPreflight

return function(a1) -- Line: 6; upvalues: GetFFlagLuaAppSignupPasskeyAvailabilityPreflight (val)
    local isAvailable, supportsDeviceBoundOnly
    local v1 = true
    local isAvailable_2 = false
    local v2 = false

    if a1.FIDO2 == nil then
        isAvailable = a1.isAvailable or false
        supportsDeviceBoundOnly = a1.supportsDeviceBoundOnly or false
    else
        isAvailable = a1.FIDO2.isAvailable
        supportsDeviceBoundOnly = a1.FIDO2.supportsDeviceBoundOnly

        if GetFFlagLuaAppSignupPasskeyAvailabilityPreflight() then
            v1 = a1.FIDO2.supportsPasskeyCreationOnDevice ~= false
        end

        v2 = true
    end

    if a1.password ~= nil then
        isAvailable_2 = a1.password.isAvailable
    end

    return {
        fido2Available = isAvailable,
        fido2SupportsDeviceBoundOnly = supportsDeviceBoundOnly,
        fido2SupportsPasskeyCreationOnDevice = v1,
        passwordsAvailable = isAvailable_2,
        v2InterfaceSupported = v2,
    }
end