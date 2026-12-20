-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.ExpChat.ExpChat.isHistoricalMessage
-- Decompile time: 0.57 ms

return function(a1) -- Line: 1; types: a1: userdata?
    local v1 = false

    if a1 ~= nil then
        v1 = a1.IsHistorical == true
    end

    return v1
end