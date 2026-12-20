-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.BuildExperience.BuildExperience.Components.Chat.AnswersCardView
-- Decompile time: 3.19 ms

local Parent = script:FindFirstAncestor("BuildExperience").Parent
local React = require(Parent.React)
local Foundation = require(Parent.Foundation)

return function(a1) -- Line: 24; upvalues: React (val), Foundation (val); types: a1: table
    local View_3, View_5, createElement_4, createElement_7, v1, v2, v3, v4, v5, v6, v7
    local v8 = {}
    local v9 = nil
    local v10 = nil
    local v11 = a1

    for i, j in a1.rows, v9, v10 do
        v5 = {}
        v7 = nil
        v1 = nil

        for k, n in j.answers, v7, v1 do
            v3 = ("Answer%*"):format(k)
            createElement_7 = React.createElement
            View_5 = Foundation.View
            v4 = {
                Title = React.createElement(
                    Foundation.Text,
                    {
                        LayoutOrder = 1,
                        tag = "size-full-0 auto-y text-body-medium text-wrap text-align-x-left content-emphasis",
                        Text = n.title,
                    }
                ),
                Description = if n.description == nil then
                    nil
                else
                    React.createElement(
                        Foundation.Text,
                        {
                            LayoutOrder = 2,
                            tag = "size-full-0 auto-y text-body-medium text-wrap text-align-x-left content-default",
                            Text = n.description,
                        }
                    ),
            }
            v5[v3] = (createElement_7(
                View_5,
                {tag = "col gap-xsmall size-full-0 auto-y", LayoutOrder = k},
                v4
            ))
        end

        v6 = ("Answer%*"):format(i)
        createElement_4 = React.createElement
        View_3 = Foundation.View
        v2 = {
            Divider = React.createElement(
                Foundation.Divider,
                {LayoutOrder = 1}
            ),
            Content = React.createElement(
                Foundation.View,
                {LayoutOrder = 2, tag = "col gap-xsmall size-full-0 auto-y padding-large"},
                {
                    Question = React.createElement(
                        Foundation.Text,
                        {
                            LayoutOrder = 1,
                            tag = "size-full-0 auto-y text-body-medium text-wrap text-align-x-left content-muted",
                            Text = j.question,
                        }
                    ),
                    Answers = React.createElement(
                        Foundation.View,
                        {LayoutOrder = 2, tag = "col gap-small size-full-0 auto-y"},
                        v5
                    ),
                }
            ),
        }
        v8[v6] = (createElement_4(
            View_3,
            {tag = "col size-full-0 auto-y", LayoutOrder = i},
            v2
        ))
    end

    return React.createElement(
        Foundation.View,
        {
            tag = "stroke-standard stroke-default radius-large",
            testId = "AnswersCard",
            LayoutOrder = v11.LayoutOrder,
            Size = v11.Size,
        },
        {
            Content = React.createElement(
                Foundation.View,
                {
                    tag = "col size-full-0 auto-y",
                    testId = "AnswersCard.Content",
                    onAbsoluteSizeChanged = v11.onContentSizeChanged,
                },
                {
                    Header = React.createElement(
                        Foundation.Text,
                        {
                            LayoutOrder = 1,
                            tag = "size-full-0 auto-y padding-large text-title-small text-align-x-left content-emphasis",
                            Text = v11.headerText,
                        }
                    ),
                    Answers = React.createElement(
                        Foundation.View,
                        {LayoutOrder = 2, tag = "col size-full-0 auto-y"},
                        v8
                    ),
                }
            ),
        }
    )
end