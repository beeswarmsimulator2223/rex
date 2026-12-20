-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.BuildExperience.BuildExperience.utils.isLocalUserUnder13
-- Decompile time: 0.68 ms

return function() -- Line: 2
    local LocalPlayer = game:GetService("Players").LocalPlayer

    if LocalPlayer == nil then
        return false
    end

    local success, err = pcall(function() -- Line: 7; upvalues: LocalPlayer (val)
        return LocalPlayer:GetUnder13()
    end)

    return success and err == true
end