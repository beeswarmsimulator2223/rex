-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.Groups.Groups.Components.CoreUI.PromptConnections
-- Decompile time: 22.72 ms

local Groups = script:FindFirstAncestor("Groups")
local Parent = Groups.Parent
local useRoactService = require(Parent.RobloxAppHooks).useRoactService
local RoactNetworking = require(Parent.RoactServiceTags).RoactNetworking
local React = require(Parent.React)
local ReactUtils = require(Parent.ReactUtils)
local UserLib = require(Parent.UserLib)
local getRbxthumbWithTypeSizeAndOptions = UserLib.Utils.getRbxthumbWithTypeSizeAndOptions
local Constants = UserLib.Utils.Constants
local useLocalization = require(Parent.Localization).Hooks.useLocalization
local FFlagAddCommunityDeactivatedToJoinPrompt = require(Parent.SharedFlags).FFlagAddCommunityDeactivatedToJoinPrompt
local useContext = React.useContext
local useEventConnection = ReactUtils.useEventConnection
local Enums = require(Parent.ProfilePlatform.Enums)
local fetchGroupDetails = require(Groups.Common.fetchGroupDetails)
local postJoinGroup = require(Groups.Common.postJoinGroup)
local fetchGroupActions = require(Groups.Common.fetchGroupActions)
local ServiceOverrideContext = require(Groups.Components.CoreUI.ServiceOverrideContext)

require(Groups.Common.Types)

local THUMBNAIL_SIZE = (require(Groups.Common.constants)).THUMBNAIL_SIZE

local function parseMembershipStatusFromActions(a1) -- Line: 40; upvalues: Enums (val); types: a1: table
    local buttons = a1.buttons or {}
    local type = nil
    local disabledReason = nil

    if #buttons > 0 then
        type = buttons[1].type
        disabledReason = buttons[1].disabledReason
    end

    local v1 = true

    if type ~= Enums.ProfileActions.ViewCommunity then
        v1 = type == Enums.ProfileActions.ViewFullProfile
    end

    local v2 = type == Enums.ProfileActions.CancelJoinCommunityRequest
    local v3 = true

    if type ~= Enums.ProfileActions.JoinCommunity then
        v3 = type == Enums.ProfileActions.Follow
    end

    return {
        isAlreadyMember = v1 and not disabledReason,
        hasPendingRequest = v2,
        isEligible = v3 and not disabledReason,
        disabledReason = disabledReason,
    }
end

local function buildGroupJoinPromptData(a1)
    -- Line: 73
    -- upvalues: parseMembershipStatusFromActions (val)
    -- types: a1: table?
    if not a1 then
        return nil
    end

    local components = a1.components or {}
    local CommunityProfileHeader = components.CommunityProfileHeader or {}
    local v1 = parseMembershipStatusFromActions(
        components.Actions or {}
    )

    return {
        groupName = CommunityProfileHeader.name,
        isGroupVerified = CommunityProfileHeader.isVerified,
        ownerName = CommunityProfileHeader.ownerName,
        ownerIsVerified = CommunityProfileHeader.ownerIsVerified,
        ownerUserId = CommunityProfileHeader.ownerUserId,
        membersCount = if not CommunityProfileHeader.counts then
            nil
        else
            CommunityProfileHeader.counts.membersCount,
        isAlreadyMember = v1.isAlreadyMember,
        hasPendingRequest = v1.hasPendingRequest,
        isEligible = v1.isEligible,
        disabledReason = v1.disabledReason,
        hasSocialModules = CommunityProfileHeader.hasSocialModules,
    }
end

return function(a1)
    -- Line: 99
    -- upvalues: useRoactService (val), RoactNetworking (val), useContext (val), ServiceOverrideContext (val)
    -- upvalues: useLocalization (val), FFlagAddCommunityDeactivatedToJoinPrompt (val), React (val), postJoinGroup (val)
    -- upvalues: fetchGroupActions (val), parseMembershipStatusFromActions (val)
    -- upvalues: getRbxthumbWithTypeSizeAndOptions (val), Constants (val), THUMBNAIL_SIZE (val), fetchGroupDetails (val)
    -- upvalues: buildGroupJoinPromptData (val), useEventConnection (val)
    -- types: a1: table
    local u3 = useRoactService(RoactNetworking)
    local v1 = useContext(ServiceOverrideContext)
    local groupService = v1.groupService
    local guiService = v1.guiService
    local u17 = useLocalization({
        notificationJoined = "Feature.Groups.Notification.Joined",
        notificationFollowing = "Feature.Groups.Notification.Following",
        notificationJoinRequestPending = "Feature.Groups.Notification.JoinRequestPending",
        notificationFailedToLoad = "Feature.Groups.Notification.FailedToLoad",
        notificationFailedToJoin = "Feature.Groups.Notification.FailedToJoin",
        notificationFailedToFollow = "Feature.Groups.Notification.FailedToFollow",
        notificationGroupDoesNotExist = "Feature.Groups.Notification.GroupDoesNotExist",
        notificationGroupModerated = "Feature.Groups.Notification.GroupModerated",
        notificationGroupDeactivated = if not FFlagAddCommunityDeactivatedToJoinPrompt then
            nil
        else
            "Feature.Groups.Notification.GroupDeactivated",
    })
    local u21 = React.useRef(nil)

    local function closePrompt() -- Line: 129; upvalues: u21 (val), a1 (val)
        u21.current = nil
        a1.closePrompt()
    end

    local useCallback = React.useCallback
    local v2 = {groupService, guiService, a1.closePrompt}
    local u33 = useCallback(
        function(a1_2, a2, a3)
            -- Line: 136
            -- upvalues: groupService (val), guiService (val), u21 (val), a1 (val)
            -- types: a1_2: number, a2: string, a3: string?
            groupService:PromptJoinCompleted(a1_2, false, Enum.GroupMembershipStatus.None, a2)
            guiService:SendNotification({Icon = "rbxasset://textures/ui/ErrorIcon.png", Title = a3})

            u21.current = nil
            a1.closePrompt()
        end,
        v2
    )
    local v3 = {u33}
    local u39 = React.useCallback(
        function(a1, a2, a3, a4)
            -- Line: 154
            -- upvalues: u17 (val), u33 (val)
            -- types: a1: number, a2: boolean, a3: string, a4: boolean?
            u33(a1, a3, if not a4 then if not a2 then u17.notificationFailedToFollow else u17.notificationFailedToJoin else u17.notificationFailedToLoad)
        end,
        v3
    )
    local useCallback_3 = React.useCallback
    local v4 = {u3, u39, u17, groupService, guiService, a1.closePrompt}
    local u51 = useCallback_3(
        function(a1_2, a2)
            -- Line: 169
            -- upvalues: postJoinGroup (upval), u3 (val), fetchGroupActions (upval), u39 (val)
            -- upvalues: parseMembershipStatusFromActions (upval), u17 (val), groupService (val), u21 (val), a1 (val)
            -- upvalues: getRbxthumbWithTypeSizeAndOptions (upval), Constants (upval), THUMBNAIL_SIZE (upval)
            -- upvalues: guiService (val)
            -- types: a1_2: number
            return function()
                -- Line: 170
                -- upvalues: a2 (val), postJoinGroup (upval), u3 (upval), a1_2 (val), fetchGroupActions (upval)
                -- upvalues: u39 (upval), parseMembershipStatusFromActions (upval), u17 (upval), groupService (upval)
                -- upvalues: u21 (upval), a1 (upval), getRbxthumbWithTypeSizeAndOptions (upval), Constants (upval)
                -- upvalues: THUMBNAIL_SIZE (upval), guiService (upval)
                local hasSocialModules = if not a2 then
                    true
                else
                    if a2.hasSocialModules == nil then true else a2.hasSocialModules
                local u10 = a2 and a2.groupName or ""

                ;(postJoinGroup(u3, a1_2)):andThen(
                    function()
                        -- Line: 178
                        -- upvalues: fetchGroupActions (upval), u3 (upval), a1_2 (upval), u39 (upval)
                        -- upvalues: hasSocialModules (val), parseMembershipStatusFromActions (upval), u17 (upval)
                        -- upvalues: groupService (upval), u21 (upval), a1 (upval), u10 (val)
                        -- upvalues: getRbxthumbWithTypeSizeAndOptions (upval), Constants (upval)
                        -- upvalues: THUMBNAIL_SIZE (upval), guiService (upval)
                        return (fetchGroupActions(u3, a1_2)):andThen(
                            function(a1_3)
                                -- Line: 179
                                -- upvalues: u39 (upval), a1_2 (upval), hasSocialModules (upval)
                                -- upvalues: parseMembershipStatusFromActions (upval), u17 (upval), groupService (upval)
                                -- upvalues: u21 (upval), a1 (upval), u10 (upval)
                                -- upvalues: getRbxthumbWithTypeSizeAndOptions (upval), Constants (upval)
                                -- upvalues: THUMBNAIL_SIZE (upval), guiService (upval)
                                local Joined, notificationJoined, v1, v2

                                if a1_3.errors then
                                    u39(a1_2, hasSocialModules, "Network error on join prompt: Some group components failed to load", false)
                                    return
                                end

                                local components = a1_3.components or {}
                                local Actions = components.Actions or {}
                                local v3 = parseMembershipStatusFromActions(Actions)

                                if v3.isAlreadyMember then
                                    Joined = Enum.GroupMembershipStatus.Joined
                                    notificationJoined = if not hasSocialModules then
                                        u17.notificationFollowing
                                    else
                                        u17.notificationJoined

                                    groupService:PromptJoinCompleted(a1_2, true, Joined, "")

                                    u21.current = nil
                                    a1.closePrompt()

                                    v1 = string.gsub(notificationJoined, "{groupName}", u10)
                                    v2 = getRbxthumbWithTypeSizeAndOptions(tostring(a1_2), Constants.RbxthumbTypes.GroupIcon, THUMBNAIL_SIZE)

                                    guiService:SendNotification({Title = v1, Icon = v2})

                                    return
                                end

                                if not v3.hasPendingRequest then
                                    u39(a1_2, hasSocialModules, "Unexpected membership status after join prompt", false)
                                    return
                                end

                                Joined = Enum.GroupMembershipStatus.JoinRequestPending
                                notificationJoined = u17.notificationJoinRequestPending

                                groupService:PromptJoinCompleted(a1_2, true, Joined, "")

                                u21.current = nil
                                a1.closePrompt()

                                v1 = string.gsub(notificationJoined, "{groupName}", u10)
                                v2 = getRbxthumbWithTypeSizeAndOptions(tostring(a1_2), Constants.RbxthumbTypes.GroupIcon, THUMBNAIL_SIZE)

                                guiService:SendNotification({Title = v1, Icon = v2})
                            end,
                            function(a1) -- Line: 233; upvalues: u39 (upval), a1_2 (upval), hasSocialModules (upval)
                                u39(a1_2, hasSocialModules, "Network error on join prompt: " .. a1.StatusMessage, false)
                            end
                        )
                    end,
                    function(a1) -- Line: 241; upvalues: u39 (upval), a1_2 (upval), hasSocialModules (val)
                        u39(a1_2, hasSocialModules, "Network error on join prompt: " .. a1.StatusMessage, false)
                    end
                )
            end
        end,
        v4
    )
    local useCallback_4 = React.useCallback
    local v5 = {groupService, a1.closePrompt}
    local u58 = useCallback_4(
        function(a1_2, a2) -- Line: 253; upvalues: groupService (val), u21 (val), a1 (val); types: a1_2: number
            return function()
                -- Line: 254
                -- upvalues: a2 (val), groupService (upval), a1_2 (val), u21 (upval), a1 (upval)
                local v1 = if not a2 then false else not not a2.isAlreadyMember
                local v2 = if not a2 then false else not not a2.hasPendingRequest
                local AlreadyMember = if not v1 then
                    if not v2 then
                        Enum.GroupMembershipStatus.None
                    else
                        Enum.GroupMembershipStatus.JoinRequestPending
                else
                    Enum.GroupMembershipStatus.AlreadyMember

                groupService:PromptJoinCompleted(a1_2, true, AlreadyMember, "")

                u21.current = nil
                a1.closePrompt()
            end
        end,
        v5
    )
    local useCallback_5 = React.useCallback
    local v6 = {a1.openGroupJoinPrompt, u3, u17, u51, u58, u33, u39}

    useEventConnection(
        groupService.ShowJoinPrompt,
        (useCallback_5(
            function(a1_2)
                -- Line: 282
                -- upvalues: u21 (val), u51 (val), u58 (val), a1 (val), fetchGroupDetails (upval), u3 (val)
                -- upvalues: FFlagAddCommunityDeactivatedToJoinPrompt (upval), u39 (val), u33 (val), u17 (val)
                -- upvalues: buildGroupJoinPromptData (upval)
                -- types: a1_2: number
                local u1 = {}
                u21.current = u1
                local v1 = {onJoin = u51(a1_2, nil), onClose = u58(a1_2, nil)}

                a1.openGroupJoinPrompt(a1_2, nil, v1)

                ;(fetchGroupDetails(u3, a1_2)):andThen(
                    function(a1_3)
                        -- Line: 298
                        -- upvalues: u21 (upval), u1 (val), FFlagAddCommunityDeactivatedToJoinPrompt (upval)
                        -- upvalues: u39 (upval), a1_2 (val), u33 (upval), u17 (upval), buildGroupJoinPromptData (upval)
                        -- upvalues: u51 (upval), u58 (upval), a1 (upval)
                        if u21.current ~= u1 then
                            return
                        end

                        local components = a1_3.components or {}
                        local v1 = next(components) ~= nil
                        local v2 = components.CommunityLocked ~= nil
                        local v3 = a1_3.errors ~= nil
                        local v4 = FFlagAddCommunityDeactivatedToJoinPrompt
                            and components.CommunityDeactivated ~= nil
                        local CommunityProfileHeader = components.CommunityProfileHeader or {}
                        local hasSocialModules = if CommunityProfileHeader.hasSocialModules == nil then
                            true
                        else
                            CommunityProfileHeader.hasSocialModules

                        if v3 then
                            if u21.current ~= u1 then
                                return
                            end

                            u39(a1_2, hasSocialModules, "Network error on join prompt: Some group components failed to load", true)

                            return
                        end

                        if not v1 then
                            if u21.current ~= u1 then
                                return
                            end

                            u33(a1_2, "Group does not exist", u17.notificationGroupDoesNotExist)

                            return
                        end

                        if v4 then
                            if u21.current ~= u1 then
                                return
                            end

                            u33(a1_2, "Group is deactivated", u17.notificationGroupDeactivated)

                            return
                        end

                        if v2 then
                            if u21.current ~= u1 then
                                return
                            end

                            u33(a1_2, "Group is currently moderated", u17.notificationGroupModerated)

                            return
                        end

                        if u21.current ~= u1 then
                            return
                        end

                        local v5 = buildGroupJoinPromptData(a1_3)
                        local v6 = {onJoin = u51(a1_2, v5), onClose = u58(a1_2, v5)}

                        a1.openGroupJoinPrompt(a1_2, v5, v6)
                    end,
                    function(a1) -- Line: 357; upvalues: u21 (upval), u1 (val), u33 (upval), a1_2 (val), u17 (upval)
                        if u21.current ~= u1 then
                            return
                        end

                        u33(a1_2, "Network error on join prompt: " .. a1.StatusMessage, u17.notificationFailedToLoad)
                    end
                )
            end,
            v6
        ))
    )

    return React.createElement(
        React.Fragment,
        {},
        {}
    )
end