-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.CredentialsProtocol.CredentialsProtocol.getCredentialsTimeoutSeconds
-- Decompile time: 0.29 ms

local Constants = require(script.Parent.Constants)
return function(a1) -- Line: 5; upvalues: Constants (val); types: a1: number?
    if typeof(a1) == "number" and not (a1 <= 0) then
        return a1 / 1000
    end

    return Constants.Defaults.CREDENTIALSPROTOCOL_GETCREDENTIALS_DEFAULTTIMEOUT
end