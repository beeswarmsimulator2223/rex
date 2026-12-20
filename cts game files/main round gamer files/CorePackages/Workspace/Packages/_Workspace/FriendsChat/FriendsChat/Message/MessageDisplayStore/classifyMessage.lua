-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.FriendsChat.FriendsChat.Message.MessageDisplayStore.classifyMessage
-- Decompile time: 4.33 ms

local Parent = (script:FindFirstAncestor("FriendsChat")).Parent
local FFlagEnableExperienceInviteCard = (require(Parent.SharedFlags)).FFlagEnableExperienceInviteCard

local function isPartySystemMessage(a1) -- Line: 57
    local type_2
    local cards = a1.cards

    if type(cards) ~= "table" then
        return false
    end

    local v1 = nil
    local v2 = nil

    for i, j in cards, v1, v2 do
        if type(j) == "table" and type(j.components) == "table" then
            for k, n in j.components do
                if type(n) == "table" then
                    type_2 = n.type

                    if type_2 ~= "group_up" and type_2 ~= "scheduled_group_up" then
                        continue
                    end

                    return true
                end
            end
        end
    end

    return false
end

local function hasExperienceInviteComponent(a1) -- Line: 80
    local cards = a1.cards

    if type(cards) ~= "table" then
        return false
    end

    local v1 = nil
    local v2 = nil

    for i, j in cards, v1, v2 do
        if type(j) == "table" and type(j.components) == "table" then
            for k, n in j.components do
                if type(n) == "table" and n.type == "experience_invite" then
                    return true
                end
            end
        end
    end

    return false
end

local function getSystemMessageBody(a1) -- Line: 98
    local cards = a1.cards
    local v1 = if type(cards) ~= "table" then nil else cards[1]

    if type(v1) == "table" and type(v1.alt_text) == "string" and v1.alt_text ~= "" then
        return v1.alt_text
    end

    return a1.content or ""
end

local function classifySystemMessage(a1)
    -- Line: 107
    -- upvalues: isPartySystemMessage (val), FFlagEnableExperienceInviteCard (val), hasExperienceInviteComponent (val)
    local v1 = {kind = "systemMessage"}
    local cards = a1.cards
    local v2 = if type(cards) ~= "table" then nil else cards[1]
    v1.body = if type(v2) ~= "table" then
        a1.content or ""
    else
        if type(v2.alt_text) ~= "string" then
            a1.content or ""
        else
            if v2.alt_text == "" then a1.content or "" else v2.alt_text
    v1.variant = if not isPartySystemMessage(a1) then
        if not FFlagEnableExperienceInviteCard then
            "default"
        else
            if not hasExperienceInviteComponent(a1) then "default" else "experienceInvite"
    else
        "party"

    return v1
end

return function(a1) -- Line: 118; upvalues: classifySystemMessage (val)
    if a1.type ~= "system" and a1.sender_user_id ~= nil then
        local sender_user_id = a1.sender_user_id
        local v1 = {}
        local replies_to = a1.replies_to

        if type(replies_to) == "table" and replies_to.sender_user_id ~= nil then
            table.insert(
                v1,
                {
                    kind = "replyHeader",
                    senderUserId = sender_user_id,
                    repliedToUserId = replies_to.sender_user_id,
                }
            )
        end

        local status = a1.status
        local v2 = true

        if status ~= "Moderated" then
            v2 = status == "Failed"
        end

        if a1.visibility ~= "hidden" then
            table.insert(
                v1,
                {
                    kind = "userText",
                    senderUserId = sender_user_id,
                    body = a1.content or "",
                    moderated = v2,
                    messageId = a1.id,
                }
            )
        else
            table.insert(
                v1,
                {kind = "hiddenUser", senderUserId = sender_user_id}
            )
        end

        if v2 then
            table.insert(
                v1,
                {kind = "moderationNotice"}
            )
        end

        return v1
    end

    return {(classifySystemMessage(a1))}
end