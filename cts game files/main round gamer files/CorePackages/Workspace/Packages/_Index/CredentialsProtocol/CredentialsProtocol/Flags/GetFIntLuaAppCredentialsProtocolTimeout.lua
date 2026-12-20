-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.CredentialsProtocol.CredentialsProtocol.Flags.GetFIntLuaAppCredentialsProtocolTimeout
-- Decompile time: 0.33 ms

game:DefineFastInt("LuaAppCredentialsProtocolTimeout", 20)
return function() -- Line: 5
    local FastInt = game:GetFastInt("LuaAppCredentialsProtocolTimeout")

    if FastInt <= 20 then
        return 20
    end

    return FastInt
end