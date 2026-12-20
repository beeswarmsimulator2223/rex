-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.ExpChat.ExpChat.ChatInput.UI.ChatInputBar.Dictation.computeEditDistance
-- Decompile time: 3.36 ms

return function(a1, a2) -- Line: 2; types: a1: string, a2: string
    local v1, v2, v3, v4, v5, v6, v7, v8

    if a1 == a2 then
        return 0
    end

    local v9 = #a1
    local v10 = #a2

    if v9 == 0 then
        return v10
    end

    if v10 == 0 then
        return v9
    end

    if v9 < v10 then
        v7 = a2
        a2 = a1
        a1 = v7
        v7 = v10
        v10 = v9
        v9 = v7
    end

    v7 = table.create(v10 + 1)
    local v11 = table.create(v10 + 1)

    for i = 0, v10 do
        v7[i + 1] = i
    end

    for j = 1, v9 do
        v11[1] = j
        v8 = string.byte(a1, j)

        for k = 1, v10 do
            v2 = if v8 ~= string.byte(a2, k) then 1 else 0
            v3 = v7[k + 1] + 1
            v4 = v11[k] + 1
            v5 = v7[k] + v2
            v6 = v3

            if v4 < v6 then
                v6 = v4
            end

            if v5 < v6 then
                v6 = v5
            end

            v11[k + 1] = v6
        end

        v1 = v11
        v11 = v7
        v7 = v1
    end

    return v7[v10 + 1]
end