-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.DataModelStreaming.DataModelStreaming.getDataModelStreamAllowedHosts
-- Decompile time: 0.64 ms

game:DefineFastFlag("LuaAppEnableDataModelStreamForConsoles", false)
return function() -- Line: 3
    local v1 = {"ws://localhost:5051", "ws://10.0.2.2:5051"}

    if game:GetFastFlag("LuaAppEnableDataModelStreamForConsoles") then
        table.insert(v1, "ws://10.110.101.185:5051")
    end

    return v1
end