-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.SocialContextToasts.SocialContextToasts.ToastRoot
-- Decompile time: 7.79 ms

local SocialContextToasts = script:FindFirstAncestor("SocialContextToasts")
local Parent = SocialContextToasts.Parent
local ToastWrapper = require(SocialContextToasts.ToastWrapper)
local useSelector = require(Parent.RoactUtils).Hooks.RoactRodux.useSelector
local React = require(Parent.React)
local ToastTypes = require(SocialContextToasts.Enums.ToastTypes)
local ButtonType = require(Parent.UIBlox).App.Button.Enum.ButtonType
local Cryo = require(Parent.Cryo)
local GetFFlagEnableReferredPlayerJoinRemoteEvent = (require(Parent.SharedFlags)).GetFFlagEnableReferredPlayerJoinRemoteEvent

return function(a1)
    -- Line: 42
    -- upvalues: useSelector (val), Cryo (val), ToastTypes (val), React (val), ToastWrapper (val), ButtonType (val)
    -- upvalues: GetFFlagEnableReferredPlayerJoinRemoteEvent (val)
    local v1 = useSelector(function(a1) -- Line: 43
        return a1.ToastContent
    end)
    local v2 = Cryo.Dictionary.join(
        a1.analyticsProps,
        {toastType = v1.toastType}
    )

    if v1.toastType == ToastTypes.None then
        return nil
    end

    if v1.toastType == ToastTypes.YouJoinedFriends then
        local v3 = nil
        local userList = v1.userList

        if #userList == 1 then
            v3 = {
                label = {
                    "Feature.SocialContextToast.Message.YouJoinedOneFriend",
                    FRIEND_NAME = userList[1].name,
                },
            }
        elseif #userList == 2 then
            v3 = {
                label = {
                    "Feature.SocialContextToast.Message.YouJoinedTwoFriends",
                    FRIEND_NAME_ONE = userList[1].name,
                    FRIEND_NAME_TWO = userList[2].name,
                },
            }
        elseif #userList > 2 then
            v3 = {
                label = {
                    "Feature.SocialContextToast.Message.YouJoinedManyFriends",
                    FRIEND_NAME = userList[1].name,
                    FRIEND_COUNT = #userList - 1,
                },
            }
        end

        local v4 = {}

        for i, j in userList do
            table.insert(v4, userList[i].userId)
        end

        return React.createElement(
            ToastWrapper,
            {toastStrings = v3, userIdList = v4, analyticsProps = v2}
        )
    end

    if v1.toastType == ToastTypes.FriendJoinedYou then
        return React.createElement(
            ToastWrapper,
            {
                toastStrings = {
                    label = {
                        "Feature.SocialContextToast.Message.FriendJoinedYou",
                        FRIEND_NAME = v1.joinerName,
                    },
                },
                userIdList = {v1.joinerUserId},
                analyticsProps = v2,
            }
        )
    end

    if v1.toastType == ToastTypes.FriendInNonRootPlace then
        return React.createElement(
            ToastWrapper,
            {
                toastStrings = {
                    label = {
                        "Feature.SocialContextToast.Message.FriendInNonRootPlace",
                        FRIEND_NAME = v1.joinerName,
                    },
                },
                userIdList = {v1.joinerUserId},
                analyticsProps = v2,
            }
        )
    end

    if v1.toastType == ToastTypes.FollowYourFriend then
        return React.createElement(
            ToastWrapper,
            {
                toastStrings = {
                    button = "Feature.SocialContextToast.Action.JoinFriend",
                    label = {
                        "Feature.SocialContextToast.Message.FollowedFriendInOtherUniverse",
                        FRIEND_NAME = v1.joinerName,
                        EXPERIENCE_NAME = v1.experienceName,
                    },
                },
                userIdList = {v1.joinerUserId},
                onActivated = v1.onActivated,
                buttonType = ButtonType.PrimaryContextual,
                analyticsProps = v2,
            }
        )
    end

    if v1.toastType == ToastTypes.InviteBack then
        return React.createElement(
            ToastWrapper,
            {
                areUsersActive = false,
                toastStrings = {
                    button = "Feature.SocialContextToast.Action.InviteBack",
                    label = {
                        "Feature.SocialContextToast.Message.FollowedFriendNotInGame",
                        FRIEND_NAME = v1.joinerName,
                    },
                },
                userIdList = {v1.joinerUserId},
                onActivated = v1.onActivated,
                analyticsProps = v2,
            }
        )
    end

    if v1.toastType == ToastTypes.InviteSuccess then
        return React.createElement(
            ToastWrapper,
            {
                toastStrings = {label = "Feature.SocialContextToast.Message.InvitationConfirmation"},
                analyticsProps = v2,
            }
        )
    end

    if v1.toastType == ToastTypes.InviteFailure then
        return React.createElement(
            ToastWrapper,
            {
                toastStrings = {label = "Feature.SocialContextToast.Message.InvitationFailure"},
                analyticsProps = v2,
            }
        )
    end

    if GetFFlagEnableReferredPlayerJoinRemoteEvent() and v1.toastType == ToastTypes.InviteeJoinedYou then
        return React.createElement(
            ToastWrapper,
            {
                toastStrings = {
                    label = {
                        "Feature.SocialContextToast.Message.InviteeJoinedYou",
                        INVITEE_NAME = v1.joinerName,
                    },
                },
                userIdList = {v1.joinerUserId},
                analyticsProps = v2,
            }
        )
    end

    return nil
end