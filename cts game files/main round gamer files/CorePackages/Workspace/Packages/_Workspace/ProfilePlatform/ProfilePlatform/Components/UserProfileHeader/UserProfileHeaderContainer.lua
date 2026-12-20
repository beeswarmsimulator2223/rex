-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.ProfilePlatform.ProfilePlatform.Components.UserProfileHeader.UserProfileHeaderContainer
-- Decompile time: 23.64 ms

local ProfilePlatform = script:FindFirstAncestor("ProfilePlatform")
local Parent = ProfilePlatform.Parent
local React = require(Parent.React)
local UserLib = require(Parent.UserLib)
local Navigation = require(Parent.Navigation)
local RoactUtils = require(Parent.RoactUtils)
local SetAlias = require(Parent.SetAlias)
local NetworkingUsers = require(ProfilePlatform.Networking.NetworkingUsers)
local useEffectOnce = RoactUtils.Hooks.useEffectOnce
local Constants = UserLib.Utils.Constants
local getRbxthumbWithTypeSizeAndOptions = UserLib.Utils.getRbxthumbWithTypeSizeAndOptions
local useNavigation = Navigation.useNavigation

require(ProfilePlatform.Contexts.ProfileWrapperContext)

local useDispatch = RoactUtils.Hooks.RoactRodux.useDispatch
local SocialStopwatch = require(Parent.SocialStopwatch)
local Constants_2 = require(ProfilePlatform.Common.Constants)
local Enums = require(ProfilePlatform.Common.Enums)
local useProfileAnalyticsContext = require(ProfilePlatform.Contexts.useProfileAnalyticsContext)
local EventNames = require(ProfilePlatform.Analytics.EventNames)
local useProfileJsonComponent = require(ProfilePlatform.Hooks.useProfileJsonComponent)
local useProfileWrapperContext = require(ProfilePlatform.Contexts.useProfileWrapperContext)
local UserProfileHeader = require(ProfilePlatform.Components.UserProfileHeader.UserProfileHeader)
local FFlagMoveInExperienceModeToEditProfile = require(Parent.SharedFlags).FFlagMoveInExperienceModeToEditProfile
local Enums_2 = require(Parent.EditProfile.Enums)
local UserProfiles = require(Parent.UserProfiles)
local useUserProfilesFetch = UserProfiles.Hooks.useUserProfilesFetch

local function v1(a1, a2, a3) -- Line: 66; types: a1: table, a3: boolean?
    local v1 = a1.names.primaryName or ""

    if a2.profileUserNickname and a3 and a2.profileUserNickname ~= "" then
        return a2.profileUserNickname .. " (" .. v1 .. ")"
    end

    return v1
end

return function(a1)
    -- Line: 83
    -- upvalues: useProfileWrapperContext (val), useNavigation (val), useDispatch (val), React (val)
    -- upvalues: useProfileAnalyticsContext (val), getRbxthumbWithTypeSizeAndOptions (val), Constants (val)
    -- upvalues: Constants_2 (val), useProfileJsonComponent (val), Enums (val), useUserProfilesFetch (val)
    -- upvalues: UserProfiles (val), EventNames (val), Enums_2 (val), SocialStopwatch (val), SetAlias (val)
    -- upvalues: useEffectOnce (val), NetworkingUsers (val), FFlagMoveInExperienceModeToEditProfile (val)
    -- upvalues: UserProfileHeader (val)
    -- types: a1: table
    local v1 = useProfileWrapperContext()
    local u4 = useNavigation()
    local u6 = useDispatch()
    local u10 = React.useRef(false)
    local u12 = useProfileAnalyticsContext()
    local profileId = v1.profileId
    local v2 = getRbxthumbWithTypeSizeAndOptions(profileId, Constants.RbxthumbTypes.Avatar, Constants_2.AVATAR_THUMBNAIL_SIZE)
    local u26 = useProfileJsonComponent(Enums.Components.UserProfileHeader)
    local v3 = nil
    local v4 = {
        userIds = {profileId},
        query = UserProfiles.Queries.userProfilesDisplayUserPlatformNamesByUserIds,
    }
    local v5 = useUserProfilesFetch(v4)

    if v5.data then
        v4 = UserProfiles.Selectors.getPlatformNameFromId(v5.data, profileId)

        if v4 and v4 ~= "" then
            v3 = v4
        end
    end

    local useCallback = React.useCallback
    local v6 = {u4, u26.editName, u26.names}
    v4 = useCallback(
        function()
            -- Line: 114
            -- upvalues: u26 (val), Enums (upval), u12 (val), EventNames (upval), u10 (val), u4 (val), Enums_2 (upval)
            -- upvalues: SocialStopwatch (upval), profileId (val), SetAlias (upval)
            if not u26.editName then
                return
            end

            if u26.editName.field ~= Enums.NameTypes.DisplayName then
                SocialStopwatch.Stopwatch.start(SocialStopwatch.Events.CustomizeNameOpened)
                u12.fireAnalyticsEvent(EventNames.SetAliasButton)

                u4.navigate(
                    Enums.Screens.SetAliasModal,
                    {
                        profileUserId = profileId,
                        origin = SetAlias.Analytics.EntryPoints.ProfileCardName,
                    }
                )

                return
            end

            u12.fireAnalyticsEvent(
                EventNames.EditDisplayNameButton,
                {canSetDisplayName = u10.current}
            )

            if u10.current then
                u4.navigate(
                    Enums_2.Screens.EditProfileSubScreen,
                    {
                        screen = Enums_2.Screens.EditDisplayName,
                        initialDisplayName = u26.names.primaryName,
                    }
                )
                return
            end

            u4.navigate(Enums.Screens.EditDisplayNameErrorModal)
        end,
        v6
    )
    local editName = u26.editName
        and u26.editName.field == Enums.NameTypes.DisplayName

    useEffectOnce(
        function() -- Line: 142; upvalues: u6 (val), NetworkingUsers (upval), profileId (val), u10 (val)
            local function v1() -- Line: 143; upvalues: u6 (upval), NetworkingUsers (upval), profileId (upval)
                return u6(NetworkingUsers.GetDisplayNameValidation.API(profileId, "testName"))
            end

            local v2 = profileId

            ;((u6((NetworkingUsers.GetDisplayNameValidation.API(v2, "testName")))):andThen(function()
                -- Line: 148
                -- upvalues: u10 (upval)
                u10.current = true
            end)):catch(function() -- Line: 151; upvalues: u10 (upval)
                u10.current = false
            end)
        end,
        editName
    )

    local v7 = u26.counts ~= nil
    local isInExperienceNameEnabled = nil

    if not FFlagMoveInExperienceModeToEditProfile and u26.userProfileSettings ~= nil then
        isInExperienceNameEnabled = u26.userProfileSettings.isInExperienceNameEnabled
    end

    local createElement = React.createElement
    local v8 = {userThumbnail = v2, layoutOrder = a1.layoutOrder, userId = tonumber(profileId)}
    v8.openEditName = if not u26.editName then nil else v4
    local v9 = u26.names.primaryName or ""

    if not v1.profileUserNickname then end

    v8.primaryName = v9
    v8.username = u26.names.username
    v8.isPremium = u26.isPremium
    v8.isVerified = u26.isVerified
    v8.isRobloxAdmin = u26.isRobloxAdmin
    local editName_2 = u26.editName and u26.editName.isEdited
    v8.isEdited = editName_2
    v8.shouldDisplayUserProfileSettings = if not FFlagMoveInExperienceModeToEditProfile then nil else nil
    v8.isInExperienceNameEnabled = if not FFlagMoveInExperienceModeToEditProfile then
        isInExperienceNameEnabled
    else
        nil
    v8.shouldDisplayCounts = v7
    v8.platformName = v3

    return createElement(UserProfileHeader, v8)
end