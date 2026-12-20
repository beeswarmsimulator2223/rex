-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.PlayerList.PlayerList.Common.resolveDisplayName
-- Decompile time: 0.31 ms

return function(a1) -- Line: 1
    if a1.DisplayName ~= nil and a1.DisplayName ~= "" then
        return a1.DisplayName
    end

    return a1.Name
end