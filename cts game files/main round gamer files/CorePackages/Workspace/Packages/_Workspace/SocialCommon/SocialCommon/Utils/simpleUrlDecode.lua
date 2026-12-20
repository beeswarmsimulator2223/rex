-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.SocialCommon.SocialCommon.Utils.simpleUrlDecode
-- Decompile time: 0.58 ms

return function(a1) -- Line: 2; types: a1: string
    return ((a1:gsub("+", " ")):gsub(
        "%%(%x%x)",
        function(a1) -- Line: 3
            return (string.char((tonumber(a1, 16))))
        end
    ))
end