-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.GamePlayButton.GamePlayButton.PlayButtonReferralSource
-- Decompile time: 0.59 ms

local Parent = (script:FindFirstAncestor("GamePlayButton")).Parent
return {
    ExperienceDetailsLink = "ExperienceDetailsLink",
    ExperienceAffiliateLink = "ExperienceAffiliateLink",
    PlayWithReward = if not require(Parent.SharedFlags).FFlagEnablePlayWithRewardComponent then
        nil
    else
        "PlayWithReward",
}