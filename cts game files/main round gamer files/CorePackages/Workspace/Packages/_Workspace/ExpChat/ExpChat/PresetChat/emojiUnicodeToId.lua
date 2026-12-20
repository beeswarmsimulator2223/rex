-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.ExpChat.ExpChat.PresetChat.emojiUnicodeToId
-- Decompile time: 0.55 ms

return function(a1) -- Line: 2; types: a1: string
    local v1 = {}

    for i, j in utf8.codes(a1) do
        table.insert(v1, (string.format("%x", j)))
    end

    return table.concat(v1, "-")
end