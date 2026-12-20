-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AppChat.AppChat.Components.ChatConversation.Utils.messageSortPredicate
-- Decompile time: 2.42 ms

local function v1(a1) -- Line: 3
    local v1 = false

    if a1.order ~= nil then
        v1 = not a1.moderated and not a1.failed
    end

    return v1
end

return function(a1, a2) -- Line: 7
    if a1.order and a2.order then
        return a1.order < a2.order
    end

    local v1 = false

    if a1.order ~= nil then
        v1 = not a1.moderated and not a1.failed
    end

    if not v1 then
        v1 = false

        if a2.order ~= nil then
            v1 = not a2.moderated and not a2.failed
        end

        if not v1 then
            local sent = a1.sent and a1.sent:GetUnixTimestamp()
            local sent_2 = a2.sent and a2.sent:GetUnixTimestamp()

            if sent and sent_2 and sent ~= sent_2 then
                return sent < sent_2
            end

            if a1.id and a2.id and a1.id ~= a2.id then
                return a2.id < a1.id
            end

            local v2 = true

            if a2.moderated ~= true then
                v2 = a2.failed == true
            end

            return v2
        end
    end

    v1 = false

    if a2.order ~= nil then
        v1 = not a2.moderated and not a2.failed
    end

    return v1
end