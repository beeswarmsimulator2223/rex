-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AppChat.AppChat.App.Thunks.ChatFriendshipCreated
-- Decompile time: 4.81 ms

local UserService = game:GetService("UserService")
local Parent = script:FindFirstAncestor("AppChat").Parent
local AppChatNetworking = require(Parent.AppChatNetworking)
local Promise = require(Parent.Promise)
local UserLib = require(Parent.UserLib)
local USER_CAROUSEL_HEAD_SHOT = UserLib.Utils.AvatarThumbnailRequests.USER_CAROUSEL_HEAD_SHOT
local GetConversationMetadata = AppChatNetworking.rodux.GetConversationMetadata
local PreloadUsersThumbnail = UserLib.Thunks.PreloadUsersThumbnail
local UpdateUsers = UserLib.Thunks.UpdateUsers
local UserModel = UserLib.Models.UserModel

local function AddNewFriend(a1, a2, a3)
    -- Line: 20
    -- upvalues: UserService (val), UserModel (val), UpdateUsers (val), PreloadUsersThumbnail (val)
    -- upvalues: USER_CAROUSEL_HEAD_SHOT (val), GetConversationMetadata (val), Promise (val)
    -- types: a2: string
    local UserService_2

    if not a3 then
        UserService_2 = UserService
    else
        UserService_2 = a3.UserService

        if not UserService_2 then
            UserService_2 = UserService
        end
    end

    local success, err = pcall(function() -- Line: 24; upvalues: UserService_2 (val), a2 (val)
        return UserService_2:GetUserInfosByUserIdsAsync({(tonumber(a2))})[1]
    end)

    if not success then
        return
    end

    if err and err.Username and err.DisplayName then
        a1:dispatch(
            (UpdateUsers({
                (UserModel.fromDataTable({
                    isFriend = true,
                    friendRank = 0,
                    id = a2,
                    name = err.Username,
                    displayName = err.DisplayName,
                    hasVerifiedBadge = err.HasVerifiedBadge,
                })),
            }))
        )

        local v1 = {
            (a1:dispatch(
                (PreloadUsersThumbnail(
                    {a2},
                    USER_CAROUSEL_HEAD_SHOT,
                    nil
                ))
            )),
        }
        a1:dispatch((GetConversationMetadata.API()))
        Promise.all(v1)
    end
end

return function(a1) -- Line: 63; upvalues: AddNewFriend (val); types: a1: string
    return function(a1_2, a2) -- Line: 64; upvalues: AddNewFriend (upval), a1 (val)
        AddNewFriend(a1_2, a1, a2)
    end
end