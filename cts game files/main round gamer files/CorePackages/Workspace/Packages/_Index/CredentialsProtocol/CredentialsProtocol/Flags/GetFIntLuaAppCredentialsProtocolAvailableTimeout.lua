-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.CredentialsProtocol.CredentialsProtocol.Flags.GetFIntLuaAppCredentialsProtocolAvailableTimeout
-- Decompile time: 0.40 ms

game:DefineFastInt("LuaAppCredentialsProtocolAvailableTimeout", 2)
return function() -- Line: 5
    local FastInt = game:GetFastInt("LuaAppCredentialsProtocolAvailableTimeout")

    if FastInt <= 0 then
        return 2
    end

    return FastInt
end