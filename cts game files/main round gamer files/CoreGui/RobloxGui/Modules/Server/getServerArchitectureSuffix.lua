-- Script path: game:GetService("CoreGui").RobloxGui.Modules.Server.getServerArchitectureSuffix
-- Decompile time: 0.44 ms

return function(a1) -- Line: 6; types: a1: userdata
    local success, err = pcall(function() -- Line: 7; upvalues: a1 (val)
        return a1:GetRobloxArchitecture()
    end)

    if success and type(err) == "string" and err ~= "" then
        return "/" .. err
    end

    return ""
end