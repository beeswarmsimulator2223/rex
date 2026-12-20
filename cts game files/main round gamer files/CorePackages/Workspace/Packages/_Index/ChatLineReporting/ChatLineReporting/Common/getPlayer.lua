-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.ChatLineReporting.ChatLineReporting.Common.getPlayer
-- Decompile time: 0.40 ms

return function(a1, a2) -- Line: 11; types: a2: string
    for k, v in pairs(a1) do
        if v.userId == a2 then
            return v
        end
    end

    return nil
end