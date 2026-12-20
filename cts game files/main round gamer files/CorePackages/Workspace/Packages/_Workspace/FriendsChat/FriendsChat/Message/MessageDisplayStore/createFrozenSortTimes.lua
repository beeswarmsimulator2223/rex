-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.FriendsChat.FriendsChat.Message.MessageDisplayStore.createFrozenSortTimes
-- Decompile time: 2.40 ms

local Parent = (script:FindFirstAncestor("FriendsChat")).Parent
local GetConversationMessageStore = require(Parent.AppChat.GetConversationMessageStore)

local function messageSortTime(a1) -- Line: 10
    local created_at

    if (if not a1 then nil else a1.created_at) == nil then
        return (1 / 0)
    end

    local v1 = DateTime.fromIsoDate(created_at)

    if v1 then
        return v1.UnixTimestampMillis
    end

    local v2 = tonumber(created_at)

    if v2 then
        return v2 * 1000
    end

    return (1 / 0)
end

return function(a1) -- Line: 43; upvalues: GetConversationMessageStore (val); types: a1: table?
    local u1 = {}
    local now = if a1 == nil then nil else a1.now

    return function(a1, a2)
        -- Line: 47
        -- upvalues: u1 (val), GetConversationMessageStore (upval), now (val)
        -- types: a1: string
        local UnixTimestampMillis
        local v1 = u1[a1]

        if v1 ~= nil then
            return v1
        end

        local v2 = GetConversationMessageStore(a2).getMessage(a1, a2)

        if v2 == nil then
            return (1 / 0)
        end

        local created_at = if not v2 then nil else v2.created_at

        if created_at ~= nil then
            local v3 = DateTime.fromIsoDate(created_at)

            if not v3 then
                local v4 = tonumber(created_at)
                UnixTimestampMillis = if not v4 then (1 / 0) else v4 * 1000
            else
                UnixTimestampMillis = v3.UnixTimestampMillis
            end
        else
            UnixTimestampMillis = (1 / 0)
        end

        if UnixTimestampMillis == (1 / 0) and now ~= nil then
            UnixTimestampMillis = now()
        end

        u1[a1] = UnixTimestampMillis

        return UnixTimestampMillis
    end
end