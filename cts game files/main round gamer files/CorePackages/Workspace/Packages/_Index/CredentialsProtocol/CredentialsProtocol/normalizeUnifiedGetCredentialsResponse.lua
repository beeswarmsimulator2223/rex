-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.CredentialsProtocol.CredentialsProtocol.normalizeUnifiedGetCredentialsResponse
-- Decompile time: 0.60 ms

local Constants = require(script.Parent.Constants)
return function(a1) -- Line: 7; upvalues: Constants (val)
    if typeof(a1) ~= "table" then
        return a1
    end

    if a1.credentialType == nil and a1.errorCode == nil then
        if typeof(a1.id) == "string" and typeof(a1.response) == "table" then
            return {credentialType = Constants.CredentialsTypes.FIDO2, response = a1}
        end

        return a1
    end

    return a1
end