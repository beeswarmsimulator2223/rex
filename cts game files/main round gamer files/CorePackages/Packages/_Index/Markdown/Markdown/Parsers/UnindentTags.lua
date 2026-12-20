-- Script path: game:GetService("CorePackages").Packages._Index.Markdown.Markdown.Parsers.UnindentTags
-- Decompile time: 1.46 ms

return function(a1, a2) -- Line: 49; types: a1: string, a2: number?
    local v1, v2, v3, v4
    local v5 = a2 or 2

    if not string.find(a1, "<.->") then
        return a1
    end

    local v6 = string.split(string.gsub(a1, "\r\n", "\n"), "\n")
    local v7 = table.create(#v6)
    local v8 = {}
    local v9 = nil
    local v10 = nil

    for i, j in v6, v9, v10 do
        _, v1 = string.find(j, "^[ \t]*")
        v1 = v1 or 0
        v4 = v1 + 1
        v2 = string.sub(j, v4)

        if not string.find(v2, "^<") then
            v3 = 0

            if #v8 > 0 then
                v3 = v8[#v8] + v5
            end

            table.insert(v7, (string.rep(" ", (math.max(0, v1 - v3)))) .. v2)
        else
            if string.find(v2, "^</") then
                table.remove(v8)
            elseif not string.find(v2, "/>$") then
                table.insert(v8, v1)
            end

            table.insert(v7, v2)
        end
    end

    return table.concat(v7, "\n")
end