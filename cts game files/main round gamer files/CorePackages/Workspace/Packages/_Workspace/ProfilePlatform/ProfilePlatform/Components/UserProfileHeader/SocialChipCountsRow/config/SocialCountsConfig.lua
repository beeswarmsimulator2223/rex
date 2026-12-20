-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.ProfilePlatform.ProfilePlatform.Components.UserProfileHeader.SocialChipCountsRow.config.SocialCountsConfig
-- Decompile time: 3.08 ms

local ProfilePlatform = script:FindFirstAncestor("ProfilePlatform")
local Parent = ProfilePlatform.Parent
local Foundation = require(Parent.Foundation)
local TextKeys = require(ProfilePlatform.Common.TextKeys)
local SocialCountEnableKeys = require(ProfilePlatform.Common.Enums).SocialCountEnableKeys
local AvatarGroupType = Foundation.Enums.AvatarGroupType
local FFlagEnableSocialTabsPage = (require(Parent.SharedFlags)).FFlagEnableSocialTabsPage

return {
    RowConfig = {
        mutualFriendsCount = {
            layoutOrder = 1,
            textKey = TextKeys.MutualsText,
            singleTextKey = TextKeys.MutualText,
            enabledKey = SocialCountEnableKeys.IsMutualFriendsCountEnabled,
            getIsDisabled = function(a1, a2, a3) -- Line: 29; types: a1: boolean, a2: boolean, a3: boolean
                if not a3 then
                    return true
                end

                return false
            end,
            getLeading = function(a1) -- Line: 35; upvalues: AvatarGroupType (val); types: a1: table
                local v1 = {
                    table.unpack(a1.mutualFriendIds, 1, (math.min(2, #a1.mutualFriendIds))),
                }

                if v1 and #v1 > 0 then
                    return {
                        type = "AvatarGroup",
                        props = {max = 2, avatars = v1, type = AvatarGroupType.Stacked},
                    }
                end

                return nil
            end,
        },
        friendsCount = {
            layoutOrder = 2,
            textKey = TextKeys.Friends,
            singleTextKey = TextKeys.Friend,
            enabledKey = SocialCountEnableKeys.IsFriendsCountEnabled,
            getIsDisabled = function(a1, a2, a3)
                -- Line: 56
                -- upvalues: FFlagEnableSocialTabsPage (val)
                -- types: a1: boolean, a2: boolean, a3: boolean
                if not a3 then
                    return true
                end

                if FFlagEnableSocialTabsPage or a2 then
                    return false
                end

                return not a1
            end,
        },
        followersCount = {
            layoutOrder = 3,
            textKey = TextKeys.Followers,
            singleTextKey = TextKeys.Follower,
            enabledKey = SocialCountEnableKeys.IsFollowersCountEnabled,
            getIsDisabled = function(a1, a2, a3) -- Line: 75; types: a1: boolean, a2: boolean, a3: boolean
                if not a3 then
                    return true
                end

                return not a1
            end,
        },
        followingsCount = {
            layoutOrder = 4,
            textKey = TextKeys.Following,
            singleTextKey = TextKeys.Following,
            enabledKey = SocialCountEnableKeys.IsFollowingsCountEnabled,
            getIsDisabled = function(a1, a2, a3) -- Line: 87; types: a1: boolean, a2: boolean, a3: boolean
                if not a3 then
                    return true
                end

                return not a1
            end,
        },
    },
}