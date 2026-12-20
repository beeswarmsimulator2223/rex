-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.UserRelationshipModals.UserRelationshipModals.TestHelpers.mockLocalization
-- Decompile time: 1.54 ms

local Parent = (script:FindFirstAncestor("UserRelationshipModals")).Parent
local Signal = (require(Parent.AppCommonLib)).Signal

return {
    Format = function(a1, a2) -- Line: 8; types: a2: string
        if a2 ~= "InGame.FriendPlayerPrompt.Title.SendFriendRequest"
            and a2 ~= "InGame.FriendPlayerPrompt.Title.SendFriendRequest.FriendsRename" then
            if a2 == "InGame.FriendPlayerPrompt.Action.Send" then
                return "Send"
            end

            if a2 == "Feature.Friends.Action.FriendRequestSent" then
                return "Friend Request Sent"
            end

            if a2 == "CommonUI.Messages.Response.SomethingWentWrong" then
                return "Something Went Wrong"
            end

            return a2
        end

        return "Send Friend Request"
    end,
    GetLocale = function() -- Line: 26
        return "en-us"
    end,
    changed = Signal.new(),
}