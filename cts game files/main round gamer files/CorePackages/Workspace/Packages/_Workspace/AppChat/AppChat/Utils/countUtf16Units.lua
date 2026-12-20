-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AppChat.AppChat.Utils.countUtf16Units
-- Decompile time: 0.82 ms

return function(a1) -- Line: 2; types: a1: string
    if utf8.len(a1) == nil then
        return #a1
    end

    local v1 = 0

    for i, j in utf8.codes(a1) do
        v1 = v1 + (if not (j > 65535) then 1 else 2)
    end

    return v1
end