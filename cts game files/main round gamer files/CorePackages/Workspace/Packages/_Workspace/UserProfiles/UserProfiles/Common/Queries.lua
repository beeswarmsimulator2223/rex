-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.UserProfiles.UserProfiles.Common.Queries
-- Decompile time: 1.70 ms

local Parent = (script:FindFirstAncestor("UserProfiles")).Parent
local queries = require(Parent.ApolloLocalState).queries

return {
    userProfilesCombinedNameByUserIds = queries.userProfilesCombinedNameByUserIds,
    userProfilesCombinedNameAndAliasByUserIds = queries.userProfilesCombinedNameAndAliasByUserIds,
    userProfilesCombinedNameAndUsernameByUserIds = queries.userProfilesCombinedNameAndUsernameByUserIds,
    userProfilesBasicNamesByUserIds = queries.userProfilesBasicNamesByUserIds,
    userProfilesAllNamesByUserIds = queries.userProfilesAllNamesByUserIds,
    userProfilesDisplayNameAndUsernameByUserIds = queries.userProfilesDisplayNameAndUsernameByUserIds,
    userProfilesDisplayUserPlatformNamesByUserIds = queries.userProfilesDisplayUserPlatformNamesByUserIds,
    userProfilesInExperienceNamesByUserIds = queries.userProfilesInExperienceNamesByUserIds,
    userProfilesCombinedAndPlatformByUserIds = queries.userProfilesCombinedAndPlatformByUserIds,
    userProfilesPlatformNamesByUserIds = queries.userProfilesPlatformNamesByUserIds,
    userProfilesPlatformProfileIdsByUserIds = queries.userProfilesPlatformProfileIdsByUserIds,
    userProfilesCombinedNameUsernameAndIsVerifiedByUserIds = queries.userProfilesCombinedNameUsernameAndIsVerifiedByUserIds,
    userProfilesFriendsLandingQueryByUserIds = queries.userProfilesFriendsLandingQueryByUserIds,
}