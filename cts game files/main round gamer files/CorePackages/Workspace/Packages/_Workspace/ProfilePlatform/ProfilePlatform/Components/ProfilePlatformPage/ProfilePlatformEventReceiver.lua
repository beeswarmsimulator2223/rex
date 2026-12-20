-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.ProfilePlatform.ProfilePlatform.Components.ProfilePlatformPage.ProfilePlatformEventReceiver
-- Decompile time: 25.71 ms

local ProfilePlatform = script:FindFirstAncestor("ProfilePlatform")
local Parent = ProfilePlatform.Parent
local AppNotificationService = (require(Parent.RoactServiceTags)).AppNotificationService
local convertPresenceEnum = require(ProfilePlatform.Utils.convertPresenceEnum)
local PresenceType = require(ProfilePlatform.Rodux.Presence).Enums.PresenceType
local useProfileWrapperContext = require(ProfilePlatform.Contexts.useProfileWrapperContext)
local refreshProfilePlatformUserInfo = require(ProfilePlatform.Networking.refreshProfilePlatformUserInfo)
local refreshProfilePlatformActionInfo = require(ProfilePlatform.Networking.refreshProfilePlatformActionInfo)
local useActionsComponentRequest = require(ProfilePlatform.Hooks.useActionsComponentRequest)
local FFlagProfilePlatformRefreshActionsRespectPolicies = require(ProfilePlatform.Flags.FFlagProfilePlatformRefreshActionsRespectPolicies)
local RobloxEventReceiver = (require(Parent.RealtimeDelivery)).RobloxEventReceiver
local React = require(Parent.React)
local RobloxAppHooks = require(Parent.RobloxAppHooks)
local RoactUtils = require(Parent.RoactUtils)
local useLocalUserId = RobloxAppHooks.useLocalUserId
local useDispatch = RoactUtils.Hooks.RoactRodux.useDispatch
local useRoactService = RobloxAppHooks.useRoactService
local Enums = require(ProfilePlatform.Common.Enums)
local useGetPresenceByUserId = (require(Parent.FriendsCommon)).Hooks.useGetPresenceByUserId
local u67 = {skipFetch = true}

return function()
    -- Line: 33
    -- upvalues: useProfileWrapperContext (val), useRoactService (val), AppNotificationService (val), React (val)
    -- upvalues: RobloxEventReceiver (val), useDispatch (val), useLocalUserId (val)
    -- upvalues: FFlagProfilePlatformRefreshActionsRespectPolicies (val), useActionsComponentRequest (val)
    -- upvalues: useGetPresenceByUserId (val), u67 (val), convertPresenceEnum (val), PresenceType (val), Enums (val)
    -- upvalues: refreshProfilePlatformActionInfo (val), refreshProfilePlatformUserInfo (val)
    local v1 = useProfileWrapperContext()
    local u4 = useRoactService(AppNotificationService)
    local v2 = {u4}
    local u10 = React.useMemo(
        function() -- Line: 36; upvalues: RobloxEventReceiver (upval), u4 (val)
            return RobloxEventReceiver.new(u4)
        end,
        v2
    )
    local u12 = useDispatch()
    local u14 = useLocalUserId()
    local profileId = v1.profileId
    local profileType = v1.profileType
    local u20 = if not FFlagProfilePlatformRefreshActionsRespectPolicies then
        nil
    else
        useActionsComponentRequest()
    local v3 = useGetPresenceByUserId(profileId, u67)
    local u45 = convertPresenceEnum(if not v3 then PresenceType.Offline else v3.userPresenceType, if not v3 or v3.universeId == "" then nil else tonumber(v3.universeId))
    local u49 = React.useRef(u45)
    local v4 = {
        u45,
        u12,
        profileId,
        profileType,
        if not FFlagProfilePlatformRefreshActionsRespectPolicies then nil else u20,
    }

    React.useEffect(
        function()
            -- Line: 54
            -- upvalues: profileType (val), Enums (upval), u49 (val), u45 (ref), u12 (val)
            -- upvalues: refreshProfilePlatformActionInfo (upval), profileId (val), u20 (val)
            if profileType ~= Enums.ProfileTypes.User then
                return
            end

            if u49.current ~= u45 then
                if u49.current == Enums.PresenceTypes.InGame
                    or u45 == Enums.PresenceTypes.InGame then
                    u12(refreshProfilePlatformActionInfo(profileId, u20))
                end

                u49.current = u45
            end
        end,
        v4
    )

    v4 = {u10, u12, profileId, profileType}
    React.useEffect(
        function()
            -- Line: 75
            -- upvalues: profileType (val), Enums (upval), u10 (val), profileId (val), u12 (val)
            -- upvalues: refreshProfilePlatformUserInfo (upval)
            if profileType ~= Enums.ProfileTypes.User then
                return
            end

            local u9 = u10:observeEvent(
                "UserProfileNotifications",
                function(a1)
                    -- Line: 80
                    -- upvalues: profileId (upval), Enums (upval), u12 (upval), refreshProfilePlatformUserInfo (upval)
                    local v1 = tostring(a1.VieweeUserId)
                    local Type = a1.Type

                    if profileId == v1 then
                        if Type == Enums.NameTypes.DisplayName
                            or Type == Enums.NameTypes.Alias
                            or Type == Enums.NameTypes.Username then
                            u12(refreshProfilePlatformUserInfo(v1))
                        end
                    end
                end
            )

            return function() -- Line: 95; upvalues: u9 (val)
                u9:disconnect()
            end
        end,
        v4
    )

    v4 = {
        u10,
        u12,
        profileId,
        u14,
        profileType,
        if not FFlagProfilePlatformRefreshActionsRespectPolicies then nil else u20,
    }
    React.useEffect(
        function()
            -- Line: 105
            -- upvalues: profileType (val), Enums (upval), u10 (val), u14 (val), profileId (val), u12 (val)
            -- upvalues: refreshProfilePlatformActionInfo (upval), u20 (val)
            if profileType ~= Enums.ProfileTypes.User then
                return
            end

            local u9 = u10:observeEvent(
                "FriendshipNotifications",
                function(a1)
                    -- Line: 110
                    -- upvalues: u14 (upval), profileId (upval), u12 (upval), refreshProfilePlatformActionInfo (upval)
                    -- upvalues: u20 (upval)
                    local v1 = if (tostring(u14)) ~= tostring(a1.EventArgs.UserId1) then
                        tostring(a1.EventArgs.UserId1)
                    else
                        tostring(a1.EventArgs.UserId2)

                    if profileId == v1 then
                        u12(refreshProfilePlatformActionInfo(profileId, u20))
                    end
                end
            )

            return function() -- Line: 120; upvalues: u9 (val)
                u9:disconnect()
            end
        end,
        v4
    )

    v4 = {
        u10,
        u12,
        profileId,
        u14,
        profileType,
        if not FFlagProfilePlatformRefreshActionsRespectPolicies then nil else u20,
    }
    React.useEffect(
        function()
            -- Line: 131
            -- upvalues: profileType (val), Enums (upval), u10 (val), u14 (val), profileId (val), u12 (val)
            -- upvalues: refreshProfilePlatformActionInfo (upval), u20 (val)
            if profileType ~= Enums.ProfileTypes.User then
                return
            end

            local u9 = u10:observeEvent(
                "TrustedConnectionNotifications",
                function(a1)
                    -- Line: 136
                    -- upvalues: u14 (upval), profileId (upval), u12 (upval), refreshProfilePlatformActionInfo (upval)
                    -- upvalues: u20 (upval)
                    local v1 = if (tostring(u14)) ~= tostring(a1.Actor) then
                        tostring(a1.Actor)
                    else
                        tostring(a1.Target)

                    if profileId == v1 then
                        u12(refreshProfilePlatformActionInfo(profileId, u20))
                    end
                end
            )

            return function() -- Line: 146; upvalues: u9 (val)
                u9:disconnect()
            end
        end,
        v4
    )
end