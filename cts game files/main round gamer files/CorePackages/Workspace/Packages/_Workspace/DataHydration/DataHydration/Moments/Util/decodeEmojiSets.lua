-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.DataHydration.DataHydration.Moments.Util.decodeEmojiSets
-- Decompile time: 4.53 ms

local Parent = (script:FindFirstAncestor("DataHydration")).Parent
require(Parent.MomentsTypes)

local function decodeEmoji(a1) -- Line: 11
    if type(a1) ~= "table" then
        return nil
    end

    if type(a1.id) == "string" and a1.id ~= "" then
        if type(a1.name) == "string" and a1.name ~= "" then
            return {
                id = a1.id,
                name = a1.name,
                assetSource = if type(a1.asset_source) ~= "string" then nil else a1.asset_source,
                unicode = if type(a1.unicode) ~= "string" then nil else a1.unicode,
            }
        end

        return nil
    end

    return nil
end

local function decodeEmojiSet(a1) -- Line: 30; upvalues: decodeEmoji (val)
    if type(a1) ~= "table" then
        return nil
    end

    if type(a1.emoji_set_id) == "string" and a1.emoji_set_id ~= "" then
        if type(a1.emoji_set_name) == "string" and a1.emoji_set_name ~= "" then
            local v1 = {}

            if type(a1.emoji_page) == "table" then
                local v2

                for i, j in a1.emoji_page do
                    v2 = decodeEmoji(j)

                    if v2 ~= nil then
                        table.insert(v1, v2)
                    end
                end
            end

            return {
                emojiSetId = a1.emoji_set_id,
                emojiSetName = a1.emoji_set_name,
                emojiPage = v1,
                nextCursor = if type(a1.next_cursor) ~= "string" then nil else a1.next_cursor,
                previousCursor = if type(a1.previous_cursor) ~= "string" then nil else a1.previous_cursor,
            }
        end

        return nil
    end

    return nil
end

return {
    decodeGetEmojiSetsResponse = function(a1) -- Line: 60; upvalues: decodeEmojiSet (val)
        local v1 = {}

        if type(a1) == "table" and type(a1.emoji_sets) == "table" then
            local v2

            for i, j in a1.emoji_sets do
                v2 = decodeEmojiSet(j)

                if v2 ~= nil then
                    table.insert(v1, v2)
                end
            end
        end

        local v3 = {emojiSets = v1}
        v3.nextCursor = if type(a1) ~= "table" then
            nil
        else
            if type(a1.next_cursor) ~= "string" then nil else a1.next_cursor
        v3.previousCursor = if type(a1) ~= "table" then
            nil
        else
            if type(a1.previous_cursor) ~= "string" then nil else a1.previous_cursor

        return v3
    end,
    flattenEmojis = function(a1) -- Line: 82
        if a1 == nil then
            return {}
        end

        local v1 = {}
        local v2 = nil
        local v3 = nil

        for i, j in a1.emojiSets, v2, v3 do
            for k, n in j.emojiPage do
                table.insert(v1, n)
            end
        end

        return v1
    end,
}