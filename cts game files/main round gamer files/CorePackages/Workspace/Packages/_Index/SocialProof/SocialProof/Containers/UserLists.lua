-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.SocialProof.SocialProof.Containers.UserLists
-- Decompile time: 0.75 ms

local FriendsOwnedUserList = require(script.FriendsOwnedUserList)
local SocialProofVerticalUserListSheet = require(script.SocialProofVerticalUserListSheet)
local Parent = (script:FindFirstAncestor("SocialProof")).Parent

return {
    FriendsOwnedUserList = FriendsOwnedUserList,
    SocialProofVerticalUserListSheet = if not (require(Parent.SharedFlags)).FFlagEnableSocialProofVerticalUserListSheet then
        nil
    else
        SocialProofVerticalUserListSheet,
}