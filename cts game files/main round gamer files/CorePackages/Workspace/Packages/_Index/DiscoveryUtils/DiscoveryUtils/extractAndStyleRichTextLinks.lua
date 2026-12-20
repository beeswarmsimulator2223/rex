-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.DiscoveryUtils.DiscoveryUtils.extractAndStyleRichTextLinks
-- Decompile time: 0.48 ms

return function(a1) -- Line: 9; types: a1: string?
    if a1 == nil then
        return {}, ""
    end

    local u3 = {}

    return u3,
        (string.gsub(
            a1,
            "<a%s+href=\"([^\"]+)\">([^<]*)</a>",
            function(a1, a2) -- Line: 21; upvalues: u3 (val); types: a1: string, a2: string
                table.insert(u3, a1)
                return (("<u><b>%*</b></u>"):format(a2))
            end
        ))
end