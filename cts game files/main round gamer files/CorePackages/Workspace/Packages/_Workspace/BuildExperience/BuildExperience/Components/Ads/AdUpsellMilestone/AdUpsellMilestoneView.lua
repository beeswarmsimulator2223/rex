-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.BuildExperience.BuildExperience.Components.Ads.AdUpsellMilestone.AdUpsellMilestoneView
-- Decompile time: 1.86 ms

local BuildExperience = script:FindFirstAncestor("BuildExperience")
local Parent = BuildExperience.Parent
local Foundation = require(Parent.Foundation)
local React = require(Parent.React)
local AdUpsellCard = require(BuildExperience.Components.Ads.AdUpsellCard)
local FFlagBuildAgentAdCampaignCard = require(BuildExperience.Flags.FFlagBuildAgentAdCampaignCard)
local FFlagBuildAdUpsellPinned = require(BuildExperience.Flags.FFlagBuildAdUpsellPinned)
local Text = Foundation.Text
local View = Foundation.View

return function(a1)
    -- Line: 25
    -- upvalues: React (val), View (val), FFlagBuildAdUpsellPinned (val), Text (val), AdUpsellCard (val)
    -- upvalues: FFlagBuildAgentAdCampaignCard (val)
    -- types: a1: table
    return React.createElement(
        View,
        {
            LayoutOrder = a1.order,
            tag = {
                ["size-full-0 auto-y"] = FFlagBuildAdUpsellPinned,
                ["col gap-xxlarge size-full-0 auto-y"] = not FFlagBuildAdUpsellPinned,
            },
            testId = ("AdUpsellMilestone.%*"):format(a1.order),
        },
        {
            Congrats = if FFlagBuildAdUpsellPinned then
                nil
            else
                React.createElement(
                    Text,
                    {
                        LayoutOrder = 1,
                        tag = "size-full-0 auto-y text-body-medium text-wrap text-align-x-left content-emphasis",
                        Text = a1.congratsText,
                        testId = ("AdUpsellCongrats.%*"):format(a1.order),
                    }
                ),
            Card = React.createElement(
                AdUpsellCard,
                {
                    LayoutOrder = if not FFlagBuildAdUpsellPinned then 2 else 1,
                    containerRef = a1.cardRef,
                    isCreatePending = a1.isCreatePending,
                    freePromotionsRemaining = if not FFlagBuildAgentAdCampaignCard then nil else a1.freePromotionsRemaining,
                    isCreateDisabled = a1.isCreateDisabled == true,
                    onCreate = a1.onCreate,
                    onDismiss = a1.onDismiss,
                    emphasisOrder = a1.order,
                }
            ),
        }
    )
end