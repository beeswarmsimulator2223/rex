-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AppCommonLib.AppCommonLib.callOnce
-- Decompile time: 3.31 ms

local MemStorageService = game:GetService("MemStorageService")
return function(a1, a2) -- Line: 6; upvalues: MemStorageService (val); types: a1: string, a2: function
    if a2 == nil or MemStorageService:HasItem(a1) then
        return
    end

    MemStorageService:SetItem(a1, "true")
    a2()
end