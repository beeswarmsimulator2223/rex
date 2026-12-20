-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.ApolloLocalState.ApolloLocalState.typePolicies.Query
-- Decompile time: 2.97 ms

local Parent = script:FindFirstAncestor("ApolloLocalState").Parent
require(Parent.ApolloClient)

local Cryo = require(Parent.Cryo)
local mergeListsWithoutDuplicates = require(script.Parent.utils.mergeListsWithoutDuplicates)

return {
    fields = {
        omniFeedItem = {},
        profilesInsightsByUserIds = {
            read = function(a1, a2, a3) -- Line: 12
                local v1
                local v2 = {}

                for k, v in pairs(a3.args.userIds) do
                    v1 = a3:toReference({__typename = "ProfileInsights", targetUserId = v})
                    table.insert(v2, v1)

                    if not a3:canRead(v1) then
                        return nil
                    end
                end

                return v2
            end,
        },
        userProfiles = {
            read = function(a1, a2, a3) -- Line: 34
                local v1
                local v2 = {}

                for i, j in a3.args.userIds do
                    v1 = a3:toReference({__typename = "UserProfile", id = j})
                    table.insert(v2, v1)

                    if not a3:canRead(v1) then
                        return nil
                    end
                end

                return v2
            end,
        },
        allFriendsByUserId = {
            keyArgs = {"userId", "sort"},
            merge = function(a1, a2, a3) -- Line: 57; upvalues: mergeListsWithoutDuplicates (val), Cryo (val)
                if not a2 then
                    return a3
                end

                if a2.nextCursor == a3.curCursor then
                    return Cryo.Dictionary.join(
                        a3,
                        {
                            friends = mergeListsWithoutDuplicates(a2 and a2.friends, a3 and a3.friends, "__ref"),
                        }
                    )
                end

                return a2
            end,
        },
        onlineFriendsByUserId = {
            keyArgs = {"userId", "sort"},
            read = function(a1, a2, a3) -- Line: 80; upvalues: Cryo (val)
                if not a2 then
                    return a2
                end

                return (Cryo.List.filter(
                    a2,
                    function(a1) -- Line: 85; upvalues: a3 (val)
                        local v1 = a3:readField("userPresenceType", (a3:readField("presence", a1)))
                        return v1 and v1 ~= "Offline"
                    end
                ))
            end,
        },
    },
}