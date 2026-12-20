-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.UrlMatching.UrlMatching.matchAllRegex
-- Decompile time: 2.44 ms

local matchAllRegex
local Parent = script.Parent.Parent

require(Parent.RegExp)

function matchAllRegex(a1, a2) -- Line: 6; upvalues: matchAllRegex (val); types: a1: string
    local v1
    local v2 = a2:exec(a1)

    if not v2 then
        return {}
    end

    local index = v2.index
    local v3 = v2[1]
    local v4 = {}

    if #v2 > 1 then
        v1 = #v2

        for i = 2, v1 do
            table.insert(v4, v2[i])
        end
    end

    v1 = utf8.offset(a1, index)
    local v5 = matchAllRegex(a1:sub(v1 + #v3), a2)

    return {{index = v1, input = a1, matchedText = v3, capturedGroups = v4}, unpack(v5)}
end

return matchAllRegex