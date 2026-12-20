-- Script path: game:GetService("CorePackages").Packages._Index.UIBlox.UIBlox.Core.Text.CleanRichTextTags
-- Decompile time: 1.07 ms

return function(a1) -- Line: 4; types: a1: string
    local v1
    local v2 = ""
    local v3 = 0
    local v4 = #a1

    for i = 1, v4 do
        v1 = string.sub(a1, i, i)

        if v1 == "<" then
            v3 = v3 + 1
        elseif v1 ~= ">" then
            if v3 == 0 then
                v2 = v2 .. v1
            end
        elseif v3 > 0 then
            v3 = v3 - 1
        elseif v3 == 0 then
            v2 = v2 .. v1
        end
    end

    if v3 ~= 0 then
        return a1
    end

    return v2
end