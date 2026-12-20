-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.BuildExperience.BuildExperience.Components.Chat.ChatCaptureGallery.ChatCaptureEmptyState
-- Decompile time: 3.02 ms

local BuildExperience = script:FindFirstAncestor("BuildExperience")
local Parent = BuildExperience.Parent
local Foundation = require(Parent.Foundation)
local React = require(Parent.React)
local ChatCaptureToolbarIllustration = require(script.Parent.ChatCaptureToolbarIllustration)
local FFlagBuildExperienceChatCaptureStepRichText = require(BuildExperience.Flags.FFlagBuildExperienceChatCaptureStepRichText)
local Text = Foundation.Text
local View = Foundation.View

local function renderStep(a1, a2)
    -- Line: 20
    -- upvalues: React (val), View (val), Text (val), FFlagBuildExperienceChatCaptureStepRichText (val)
    -- types: a1: number, a2: string
    return React.createElement(
        View,
        {
            tag = "row align-y-center gap-small size-full-0 auto-y",
            LayoutOrder = a1,
            testId = ("ChatCaptureEmptyState.Step.%*"):format(a1),
        },
        {
            Number = React.createElement(
                View,
                {
                    LayoutOrder = 1,
                    tag = "row align-x-center align-y-center size-600-600 radius-circle bg-shift-200",
                },
                {
                    Label = React.createElement(
                        Text,
                        {
                            tag = "auto-xy text-caption-medium content-emphasis",
                            Text = tostring(a1),
                        }
                    ),
                }
            ),
            Text = React.createElement(
                Text,
                {
                    LayoutOrder = 2,
                    tag = "fill auto-y text-body-medium text-wrap text-align-x-left content-default",
                    RichText = if not FFlagBuildExperienceChatCaptureStepRichText then nil else true,
                    Text = a2,
                }
            ),
        }
    )
end

return function(a1)
    -- Line: 44
    -- upvalues: renderStep (val), React (val), View (val), Text (val), ChatCaptureToolbarIllustration (val)
    -- types: a1: table
    local v1
    local v2 = {}

    for i, j in a1.howToSteps do
        v1 = ("Step-%*"):format(i)
        v2[v1] = (renderStep(i, j))
    end

    return React.createElement(
        View,
        {
            tag = "col gap-large size-full-0 auto-y padding-bottom-medium",
            testId = "ChatCaptureEmptyState",
        },
        {
            Header = React.createElement(
                View,
                {LayoutOrder = 1, tag = "col align-x-center gap-xsmall size-full-0 auto-y"},
                {
                    Title = React.createElement(
                        Text,
                        {
                            LayoutOrder = 1,
                            tag = "size-full-0 auto-y text-heading-small text-wrap text-align-x-center content-emphasis",
                            Text = a1.emptyText,
                        }
                    ),
                    Description = React.createElement(
                        Text,
                        {
                            LayoutOrder = 2,
                            tag = "size-full-0 auto-y text-body-medium text-wrap text-align-x-center content-muted",
                            Text = a1.descriptionText,
                        }
                    ),
                }
            ),
            Illustration = React.createElement(
                ChatCaptureToolbarIllustration,
                {LayoutOrder = 2, layout = a1.toolbarLayout}
            ),
            Steps = React.createElement(
                View,
                {LayoutOrder = 3, tag = "col gap-medium size-full-0 auto-y"},
                v2
            ),
        }
    )
end