-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.SocialCards.SocialCards.Components.ExperienceInviteCard.InviteTypes
-- Decompile time: 0.43 ms

local Parent = (script:FindFirstAncestor("SocialCards")).Parent
require(Parent.React)

return {
    InviteCardStatus = table.freeze({Loading = "Loading", Ready = "Ready", Unavailable = "Unavailable"}),
}