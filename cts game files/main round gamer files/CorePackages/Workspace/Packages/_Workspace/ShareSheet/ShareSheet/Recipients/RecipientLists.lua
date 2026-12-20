-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.ShareSheet.ShareSheet.Recipients.RecipientLists
-- Decompile time: 0.50 ms

local ShareSheet = script:FindFirstAncestor("ShareSheet")
require(ShareSheet.Types)

local RecipientSource = require(script.Parent.RecipientSource)

return {
    [RecipientSource.RecipientSource.ChatInbox] = require(ShareSheet.Recipients.Sources.createChatInboxRecipientList),
    [RecipientSource.RecipientSource.OneToOneFriends] = require(ShareSheet.Recipients.Sources.createOneToOneFriendsRecipientList),
    [RecipientSource.RecipientSource.SchoolInviteCandidates] = require(ShareSheet.Recipients.Sources.createSchoolInviteCandidatesRecipientList),
}