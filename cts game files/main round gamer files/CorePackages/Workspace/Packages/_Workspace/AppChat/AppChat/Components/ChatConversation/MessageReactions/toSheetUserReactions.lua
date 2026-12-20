-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AppChat.AppChat.Components.ChatConversation.MessageReactions.toSheetUserReactions
-- Decompile time: 3.30 ms

local Parent = script:FindFirstAncestor("AppChat").Parent
require(Parent.AppChatNetworking)

local Reactions = require(Parent.Reactions)
require(Parent.ReactionsUserList)

return function(a1, a2, a3) -- Line: 15; upvalues: Reactions (val); types: a1: table, a2: table, a3: function
    local reactions_page, v1, v2
    local v3 = {}
    local v4 = nil
    local v5 = nil
    local v6, v7 = a2, a3

    for i, j in a1, v4, v5 do
        v2 = v7(j.emote_id)

        if v2 ~= nil then
            v1 = v3[v2] or {}
            v3[v2] = v1
            reactions_page = j.reactions_page

            if reactions_page ~= nil then
                table.move(reactions_page.reactors, 1, #reactions_page.reactors, #v1 + 1, v1)
            end
        end
    end

    local v8 = {}
    local reactions = Reactions.Utils.getTopReactions(v6, (1 / 0)).reactions
    v5 = nil
    local v9 = nil

    for k, n in reactions, v5, v9 do
        v1 = v3[n] or {}

        for m = #v1, 1, -1 do
            table.insert(
                v8,
                {userId = tostring(v1[m].user_id), reactionType = n}
            )
        end
    end

    return v8
end