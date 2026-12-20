-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.InlineRichText.InlineRichText.Parser.parseXmlAttributes
-- Decompile time: 1.03 ms

return function(a1) -- Line: 1; types: a1: string
    local v1 = a1:gmatch("%s*([A-Za-z0-9_-]+)=\"([^\"]*)\"%s*")
    local v2 = a1:gmatch("%s*([A-Za-z0-9_-]+)='([^']*)'%s*")
    local v3 = {}

    for i, j in v1 do
        v3[i] = j or ""
    end

    for k, n in v2 do
        v3[k] = n or ""
    end

    return v3
end