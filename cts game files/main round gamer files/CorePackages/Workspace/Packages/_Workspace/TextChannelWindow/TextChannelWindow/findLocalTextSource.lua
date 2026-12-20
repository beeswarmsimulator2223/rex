-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.TextChannelWindow.TextChannelWindow.findLocalTextSource
-- Decompile time: 3.89 ms

return function(a1, a2) -- Line: 3; types: a1: userdata?, a2: string?
    if a1 ~= nil and a2 ~= nil then
        for i, j in a1:GetChildren() do
            if j:IsA("TextSource") and tostring(j.UserId) == a2 then
                return j
            end
        end

        return nil
    end

    return nil
end