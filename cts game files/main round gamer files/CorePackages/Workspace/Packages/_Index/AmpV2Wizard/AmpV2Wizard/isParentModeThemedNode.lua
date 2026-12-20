-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.AmpV2Wizard.AmpV2Wizard.isParentModeThemedNode
-- Decompile time: 0.70 ms

local u0 = {
    UserAgreement = true,
    AgreementConsents = true,
    PinEntry = true,
    VerificationMethodSelection = true,
    OdpAgeEstimation = true,
    OdpGovernmentId = true,
    SessionPolling = true,
    Redirect = true,
}
local u1 = {NeedToReverify = true, ReverificationNotice = true}

return function(a1, a2) -- Line: 25; upvalues: u0 (val), u1 (val); types: a1: string, a2: string?
    if u0[a1] then
        return true
    end

    if a1 == "TextScreen" and a2 ~= nil then
        return u1[a2] == true
    end

    return false
end