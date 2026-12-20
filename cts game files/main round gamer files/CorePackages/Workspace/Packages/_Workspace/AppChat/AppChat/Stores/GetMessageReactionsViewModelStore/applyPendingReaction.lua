-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AppChat.AppChat.Stores.GetMessageReactionsViewModelStore.applyPendingReaction
-- Decompile time: 5.95 ms

local Parent = (script:FindFirstAncestor("AppChat")).Parent
require(Parent.AppChatNetworking)
require(script.Parent.Parent.GetMessageReactionsStore.createMessageReactionsStore)

local function removeViewer(a1, a2) -- Line: 13; types: a2: number?
    local v1 = table.clone(a1)
    v1.count = a1.count - 1
    v1.has_user_reacted = false
    local reactions_page = a1.reactions_page

    if reactions_page ~= nil then
        local v2 = {}

        for i, j in reactions_page.reactors do
            if j.user_id ~= a2 then
                table.insert(v2, j)
            end
        end

        local v3 = table.clone(reactions_page)
        v3.reactors = v2
        v1.reactions_page = v3
    end

    return v1
end

local function addViewer(a1, a2) -- Line: 33; types: a2: number?
    local v1 = table.clone(a1)
    v1.count = a1.count + 1
    v1.has_user_reacted = true

    if a2 ~= nil then
        local reactions_page = a1.reactions_page
        local v2 = {{user_id = a2}}

        if reactions_page ~= nil then
            for i, j in reactions_page.reactors do
                table.insert(v2, j)
            end

            local v3 = table.clone(reactions_page)
            v3.reactors = v2
            v1.reactions_page = v3

            return v1
        end

        v1.reactions_page = {reactors = v2}
    end

    return v1
end

return function(a1, a2) -- Line: 56; upvalues: removeViewer (val), addViewer (val); types: a2: number?
    local emoteId, v1
    local pending = a1.pending

    if pending == nil then
        return a1.reactions
    end

    local v2 = false
    local v3 = {}
    local v4 = nil
    local v5 = nil
    local v6 = a2

    for i, j in a1.reactions, v4, v5 do
        if j.emote_id == pending.emoteId then
            v2 = true
        end

        if not j.has_user_reacted or v1 then
            if not v1 or j.has_user_reacted then
                table.insert(v3, j)
            else
                table.insert(v3, (addViewer(j, v6)))
            end
        elseif 1 < j.count then
            table.insert(v3, (removeViewer(j, v6)))
        end
    end

    if emoteId ~= nil and not v2 then
        table.insert(
            v3,
            (addViewer(
                {count = 0, emote_id = emoteId},
                v6
            ))
        )
    end

    return v3
end