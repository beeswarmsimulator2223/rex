-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.SquadsCore.SquadsCore.Common.encodeUserIds
-- Decompile time: 0.81 ms

local HttpService = game:GetService("HttpService")
return function(a1) -- Line: 3; upvalues: HttpService (val)
    if a1 == nil then
        return "[]"
    end

    local success, err = pcall(function() -- Line: 8; upvalues: HttpService (upval), a1 (val)
        return HttpService:JSONEncode(a1)
    end)

    if success then
        return err
    end

    return "[]"
end