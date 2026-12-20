-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.IAPExperience.IAPExperience.Utility.decodeLuauUnicodeEscapes
-- Decompile time: 0.35 ms

return function(a1) -- Line: 7; types: a1: string
    return (a1:gsub(
        "\\u{(%x+)}",
        function(a1) -- Line: 9
            local v1 = tonumber(a1, 16)

            if v1 ~= nil and not (v1 < 0) and not (v1 > 1114111) then
                return utf8.char(v1)
            end

            return ""
        end
    ))
end