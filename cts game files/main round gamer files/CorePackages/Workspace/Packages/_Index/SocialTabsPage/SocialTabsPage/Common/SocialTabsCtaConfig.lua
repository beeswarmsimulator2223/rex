-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.SocialTabsPage.SocialTabsPage.Common.SocialTabsCtaConfig
-- Decompile time: 4.30 ms

local SocialTabsPage = script:FindFirstAncestor("SocialTabsPage")
local Parent = SocialTabsPage.Parent
local FriendsNetworking = require(Parent.FriendsNetworking)
local SocialCommon = require(Parent.SocialCommon)
local RobloxAppEnums = require(Parent.RobloxAppEnums)
local UserList = require(Parent.UserList)
local AppPage = RobloxAppEnums.AppPage
local CtaSurfaces = UserList.Enums.CtaSurfaces
local ClientCtaActions = UserList.Enums.ClientCtaActions
local FriendshipOriginSourceType = FriendsNetworking.Enums.FriendshipOriginSourceType
local ChatEntryPointNames = SocialCommon.Enums.ChatEntryPointNames
local FFlagSocialTabsSelfRowViewCta = require(SocialTabsPage.Flags.FFlagSocialTabsSelfRowViewCta)
local FFlagSocialTabsViewOnlyRowCta = require(SocialTabsPage.Flags.FFlagSocialTabsViewOnlyRowCta)
local u35 = {primaryCtaMinWidth = 64, primaryCtaMaxWidth = 90}
u35.friendshipOriginSourceType = FriendshipOriginSourceType.SocialTabsPage.rawValue()
u35.chatEntryPoint = ChatEntryPointNames.SocialTabsPage
u35.clientActions = if not FFlagSocialTabsViewOnlyRowCta then nil else {ClientCtaActions.ViewProfile}
u35.showSelfProfileCta = if not FFlagSocialTabsSelfRowViewCta then nil else true

local function forTab(a1) -- Line: 38; upvalues: u35 (val), CtaSurfaces (val); types: a1: string
    local v1 = table.clone(u35)
    v1.analytics = {surface = CtaSurfaces.SocialTabsPage, subpage = a1}

    return v1
end

local v1 = {friendshipOriginSourceType = u35.friendshipOriginSourceType}
local v2 = {}
local SocialTabsFriends = AppPage.SocialTabsFriends
local v3 = table.clone(u35)
v3.analytics = {surface = CtaSurfaces.SocialTabsPage, subpage = SocialTabsFriends}
v2.Friends = v3
local SocialTabsMutuals = AppPage.SocialTabsMutuals
v3 = table.clone(u35)
v3.analytics = {surface = CtaSurfaces.SocialTabsPage, subpage = SocialTabsMutuals}
v2.Mutuals = v3
v2.RowSelection = v1

return v2