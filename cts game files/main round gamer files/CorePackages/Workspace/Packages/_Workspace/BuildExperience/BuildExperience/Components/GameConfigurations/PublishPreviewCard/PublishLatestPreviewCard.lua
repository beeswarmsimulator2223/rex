-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.BuildExperience.BuildExperience.Components.GameConfigurations.PublishPreviewCard.PublishLatestPreviewCard
-- Decompile time: 2.93 ms

local BuildExperience = script:FindFirstAncestor("BuildExperience")
local Parent = BuildExperience.Parent
local Foundation = require(Parent.Foundation)
local React = require(Parent.React)

require(BuildExperience.Chat.chatTypes)

local PublishExperienceTitle = require(script.Parent.PublishExperienceTitle)
local View = Foundation.View

return function(a1) -- Line: 21; upvalues: React (val), View (val), PublishExperienceTitle (val); types: a1: table
    local v1 = a1.testId or "publish-latest-preview-card"
    return React.createElement(
        View,
        {
            tag = "col size-full-0 auto-y padding-top-xxsmall",
            LayoutOrder = a1.layoutOrder,
            testId = v1,
        },
        {
            Card = React.createElement(
                View,
                {
                    LayoutOrder = 1,
                    tag = "col size-full-0 auto-y stroke-standard stroke-default radius-large clip",
                },
                {
                    Content = React.createElement(
                        View,
                        {LayoutOrder = 1, tag = "col size-full-0 auto-y padding-large"},
                        {
                            Title = React.createElement(
                                PublishExperienceTitle,
                                {
                                    layoutOrder = 1,
                                    target = a1.target,
                                    isCreatorVerified = a1.isCreatorVerified,
                                    testId = ("%*-title"):format(v1),
                                }
                            ),
                        }
                    ),
                }
            ),
        }
    )
end