-- Script path: game:GetService("CoreGui").RobloxGui.Modules.Settings.Pages.PlayerProfile.ProfileHeader
-- Decompile time: 3.16 ms

local CorePackages = game:GetService("CorePackages")
local React = require(CorePackages.Packages.React)
local View = (require(CorePackages.Packages.Foundation)).View
local Enums = require(CorePackages.Workspace.Packages.ProfilePlatform.Enums)
local useProfileJsonComponent = require(CorePackages.Workspace.Packages.ProfilePlatform.useProfileJsonComponent)
local ProfileWrapperContext = require(CorePackages.Workspace.Packages.ProfilePlatform.ProfileWrapperContext)
local AvatarHeadshotComponent = require(CorePackages.Workspace.Packages.ProfilePlatform.AvatarHeadshotComponent)
local SocialChipCountsRow = require(CorePackages.Workspace.Packages.ProfilePlatform.SocialChipCountsRow)

local function v1(a1, a2, a3) -- Line: 15; types: a3: boolean?
    local v1 = a1.names.primaryName or ""

    if a2.profileUserNickname and a3 and a2.profileUserNickname ~= "" then
        return a2.profileUserNickname .. " (" .. v1 .. ")"
    end

    return v1
end

return React.memo(function(a1)
    -- Line: 37
    -- upvalues: React (val), ProfileWrapperContext (val), useProfileJsonComponent (val), Enums (val), View (val)
    -- upvalues: AvatarHeadshotComponent (val), SocialChipCountsRow (val)
    -- types: a1: table
    local v1 = React.useContext(ProfileWrapperContext)
    local v2 = useProfileJsonComponent(Enums.Components.UserProfileHeader)
    local v3 = v2.counts ~= nil
    local createElement = React.createElement
    local v4 = {tag = "size-full-0 auto-y col gap-large", LayoutOrder = a1.layoutOrder}
    local v5 = {}
    local createElement_2 = React.createElement
    local v6 = {layoutOrder = 1, userId = a1.profileId}
    local v7 = v2.names.primaryName or ""

    if not v1.profileUserNickname then end

    v6.primaryName = v7
    v6.username = v2.names.username
    v6.isPremium = v2.isPremium
    v6.isVerified = v2.isVerified
    v6.isRobloxAdmin = v2.isRobloxAdmin
    v5.AvatarHeadshotComponent = createElement_2(AvatarHeadshotComponent, v6)
    v5.SocialCountsRow = if not v3 then
        nil
    else
        React.createElement(
            SocialChipCountsRow,
            {layoutOrder = 2, size = UDim2.fromScale(1, 0)}
        )

    return createElement(View, v4, v5)
end)