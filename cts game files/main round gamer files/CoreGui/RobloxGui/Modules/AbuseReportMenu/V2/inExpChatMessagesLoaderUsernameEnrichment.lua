-- Script path: game:GetService("CoreGui").RobloxGui.Modules.AbuseReportMenu.V2.inExpChatMessagesLoaderUsernameEnrichment
-- Decompile time: 3.43 ms

local CorePackages = game:GetService("CorePackages")
local Promise = require(CorePackages.Packages.Promise)
local UserProfileStore = (require(CorePackages.Workspace.Packages.UserProfiles)).Stores.UserProfileStore

local function collectUserIdsMissingUsername(a1) -- Line: 8
    local meta, userId, username, v1, v2
    local v3 = {}
    local v4 = {}
    local v5 = nil
    local v6 = nil

    for i, j in a1, v5, v6 do
        v2 = nil
        v1 = nil

        for k, n in j.items, v2, v1 do
            meta = n.meta
            userId = meta and meta.userId
            username = meta and meta.username

            if userId and userId ~= "0" then
                if not username then
                    if not v3[userId] then
                        v3[userId] = true
                        table.insert(v4, userId)
                    end
                elseif username == "" and not v3[userId] then
                    v3[userId] = true
                    table.insert(v4, userId)
                end
            end
        end
    end

    return v4
end

local function enrichGroupsWithProfileUsernames(a1, a2) -- Line: 27
    local meta, v1, v2, v3, v4
    local v5 = {}

    for i, j in a2 do
        v3 = j.names.getUsername(false)

        if v3 and #v3 > 0 then
            v5[j.userId] = v3
        end
    end

    local v6 = nil
    local v7 = nil

    for k, n in a1, v6, v7 do
        v4 = nil
        v1 = nil

        for m, i5 in n.items, v4, v1 do
            meta = i5.meta

            if meta then
                if not meta.username or meta.username == "" then
                    v2 = v5[meta.userId]

                    if v2 then
                        meta.username = v2
                    end
                end
            end
        end
    end
end

return {
    collectUserIdsMissingUsername = collectUserIdsMissingUsername,
    enrichGroupsWithProfileUsernames = enrichGroupsWithProfileUsernames,
    enrichMissingUsernames = function(a1)
        -- Line: 50
        -- upvalues: collectUserIdsMissingUsername (val), Promise (val), UserProfileStore (val)
        -- upvalues: enrichGroupsWithProfileUsernames (val)
        local u3 = collectUserIdsMissingUsername(a1)

        if #u3 == 0 then
            return Promise.resolve(a1)
        end

        return Promise.new(function(a1_2)
            -- Line: 56
            -- upvalues: UserProfileStore (upval), u3 (val), enrichGroupsWithProfileUsernames (upval), a1 (val)
            (UserProfileStore.get()).fetchNamesByUserIds(
                u3,
                function(a1_3) -- Line: 57; upvalues: enrichGroupsWithProfileUsernames (upval), a1 (upval), a1_2 (val)
                    if a1_3.status == "success" and a1_3.data then
                        enrichGroupsWithProfileUsernames(a1, a1_3.data)
                        a1_2(a1)

                        return
                    end

                    if a1_3.status == "failed" then
                        a1_2(a1)
                    end
                end
            )
        end)
    end,
}