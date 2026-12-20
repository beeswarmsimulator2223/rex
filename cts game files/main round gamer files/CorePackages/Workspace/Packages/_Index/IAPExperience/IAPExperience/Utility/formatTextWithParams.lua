-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.IAPExperience.IAPExperience.Utility.formatTextWithParams
-- Decompile time: 0.48 ms

return function(a1, a2) -- Line: 1; types: a1: string, a2: table
    if a2 ~= nil then
        for k, v in pairs(a2) do
            a1 = string.gsub(
                a1,
                ("{%s}"):format(k),
                function() -- Line: 5; upvalues: v (val)
                    return v
                end
            )
        end
    end

    return a1
end