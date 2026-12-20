-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.ShareSheet.ShareSheet.Types
-- Decompile time: 0.64 ms

local ShareSheet = script:FindFirstAncestor("ShareSheet")
local Parent = ShareSheet.Parent

require(Parent.AppChat.GetConversationListStore)
require(ShareSheet.Recipients.ListRecipientsStatus)
require(ShareSheet.Recipients.Recipient)
require(Parent.Signals)

return {}