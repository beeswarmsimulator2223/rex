-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AppChat.AppChat.Stores.GetEmojiSetsStore.decodeEmojiSets
-- Decompile time: 3.43 ms

local function asTable(a1) -- Line: 9
    if type(a1) ~= "table" then
        return nil
    end

    return a1
end

local function decodeEmoji(a1) -- Line: 16
    local v1

    if (if type(a1) == "table" then a1 else nil) == nil then
        return nil
    end

    local id = v1.id

    if type(id) == "string" and id ~= "" then
        local name = v1.name

        if type(name) == "string" and name ~= "" then
            return {id = id, name = name}
        end

        return nil
    end

    return nil
end

return function(a1) -- Line: 38; upvalues: decodeEmoji (val)
    local emoji_page, v1, v2, v3, v4
    local v5 = {}
    local v6 = if type(a1) == "table" then a1 else nil

    if v6 == nil then
        v3 = nil
    else
        local emoji_sets = v6.emoji_sets
        v3 = if type(emoji_sets) == "table" then emoji_sets else nil
    end

    if v3 == nil then
        return v5
    end

    local v7 = nil
    local v8 = nil

    for i, j in v3, v7, v8 do
        v4 = if type(j) == "table" then j else nil

        if v4 == nil then
            v1 = nil
        else
            emoji_page = v4.emoji_page
            v1 = if type(emoji_page) == "table" then emoji_page else nil
        end

        if v1 ~= nil then
            for k, n in v1 do
                v2 = decodeEmoji(n)

                if v2 ~= nil then
                    table.insert(v5, v2)
                end
            end
        end
    end

    return v5
end