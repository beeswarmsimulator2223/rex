-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.GameJoinCard.GameJoinCard.Components.Actions.TextKeys
-- Decompile time: 0.84 ms

local Parent = script:FindFirstAncestor("GameJoinCard").Parent
local UserCtaAction = require(Parent.UserCtaCommon).Enums.UserCtaAction
local SharedFlags = require(Parent.SharedFlags)
local FFlagJoinabilityCTAContextCopy = SharedFlags.FFlagJoinabilityCTAContextCopy
local FFlagJoinabilityCTARefactor = SharedFlags.FFlagJoinabilityCTARefactor
local v1 = {[UserCtaAction.JoinExperience] = "Feature.Profile.Action.JoinGame"}
local v2 = if not FFlagJoinabilityCTAContextCopy then
    if not FFlagJoinabilityCTARefactor then nil else "Feature.Profile.Action.JoinGame"
else
    "Feature.ExperienceDetails.PlayButtonText.Play"
v1[UserCtaAction.PlayExperience] = v2
v1[UserCtaAction.Chat] = "Feature.Profile.Action.Chat"
v1[UserCtaAction.ViewProfile] = "Feature.Profile.Action.ViewProfile"
v1[UserCtaAction.UnlockExperience] = "Feature.ExperienceDetails.PlayButtonText.Unlock"

return v1