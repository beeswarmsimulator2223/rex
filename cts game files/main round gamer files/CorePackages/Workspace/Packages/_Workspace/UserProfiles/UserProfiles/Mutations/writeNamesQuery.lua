-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.UserProfiles.UserProfiles.Mutations.writeNamesQuery
-- Decompile time: 3.42 ms

local Parent = (script:FindFirstAncestor("UserProfiles")).Parent
require(Parent.ApolloClient)

return function(a1) -- Line: 7; types: a1: table
    local client = a1.client
    local query = a1.query
    local userId = a1.userId
    local names = a1.names

    client:writeQuery({
        variables = {userIds = {userId}},
        query = query,
        data = {
            userProfiles = {
                {
                    __typename = "UserProfile",
                    id = userId,
                    names = {
                        __typename = "Names",
                        combinedName = if names.alias == "" then
                            if names.contactName == "" then
                                if names.displayName == "" then
                                    names.username
                                else
                                    names.displayName
                            else
                                names.contactName
                        else
                            names.alias,
                        alias = names.alias,
                        contactName = names.contactName,
                        displayName = names.displayName,
                        username = names.username,
                    },
                },
            },
        },
    })
end