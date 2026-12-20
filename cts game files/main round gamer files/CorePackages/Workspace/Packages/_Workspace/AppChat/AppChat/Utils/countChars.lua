-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AppChat.AppChat.Utils.countChars
-- Decompile time: 1.22 ms

local u2 = utf8.char(8205)
return function(a1) -- Line: 5; upvalues: u2 (val); types: a1: string
    local v1

    if utf8.len(a1) == nil then
        return #a1
    end

    local v2 = 0

    for i, j in utf8.graphemes(a1) do
        v1 = 0

        for k, n in string.split(string.sub(a1, i, j), u2) do
            if n ~= "" then
                v1 = v1 + 1
            end
        end

        v2 = v2 + math.max(v1, 1)
    end

    return v2
end