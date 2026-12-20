-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.CrossExperience.CrossExperience.Utils.getMemStorageKey
-- Decompile time: 0.82 ms

local MemStorageService = game:GetService("MemStorageService")
return function(a1) -- Line: 3; upvalues: MemStorageService (val); types: a1: string
    local success, err = pcall(function() -- Line: 4; upvalues: MemStorageService (upval), a1 (val)
        return MemStorageService:GetItem(a1)
    end)

    if success and err and err ~= "" then
        return err
    end

    return nil
end