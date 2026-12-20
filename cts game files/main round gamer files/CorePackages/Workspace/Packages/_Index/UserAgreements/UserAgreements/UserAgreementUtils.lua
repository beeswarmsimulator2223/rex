-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.UserAgreements.UserAgreements.UserAgreementUtils
-- Decompile time: 1.00 ms

local Parent = script.Parent.Parent
local Logging = require(Parent.AppCommonLib).Logging
local u7 = {
    TermsOfService = true,
    PrivacyPolicy = true,
    RiderTerms = true,
    ChildrenPrivacyPolicy = true,
    LuobuThirdPartyDataUse = true,
    TransferPersonalInformationPolicy = true,
    OptionalPersonalInformationPolicy = true,
    ThirdPartyPersonalInformationPolicy = true,
    PersonalInformationPolicy = true,
    StudioTermsForVNGSKU = true,
}
local v1 = {
    __index = function(a1, a2) -- Line: 19; upvalues: Logging (val)
        Logging.warn(string.format("Unknown User Agreement Type: %s", (tostring(a2))))
        return false
    end,
}

setmetatable(u7, v1)

return {
    agreementTypes = u7,
    CheckAgreementTypeExists = function(a1) -- Line: 28; upvalues: u7 (val)
        return u7[a1]
    end,
}