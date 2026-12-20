-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.UserProfiles.UserProfiles.TestUtils.writeProfileDataToCache
-- Decompile time: 10.35 ms

local UserProfiles = script:FindFirstAncestor("UserProfiles")
local Parent = UserProfiles.Parent
local Queries = require(UserProfiles.Common.Queries)
local Cryo = require(Parent.Cryo)

require(Parent.ApolloClient)

return function(a1, a2, a3) -- Line: 15; upvalues: Queries (val), Cryo (val); types: a2: table, a3: table?
    local query = if not a3 then
        Queries.userProfilesAllNamesByUserIds
    else
        if not a3.query then Queries.userProfilesAllNamesByUserIds else a3.query

    for i, j in a2 do
        a1:writeQuery({
            variables = {userIds = i},
            query = query,
            data = {
                userProfiles = {
                    {
                        __typename = "UserProfile",
                        platformProfileId = "",
                        id = i,
                        names = Cryo.Dictionary.join(
                            {
                                __typename = "Names",
                                alias = "",
                                contactName = "",
                                displayName = "",
                                username = "",
                                platformName = "",
                            },
                            j
                        ),
                    },
                },
            },
        })
    end
end