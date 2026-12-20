-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.BuildExperience.BuildExperience.Components.AgentCard.AgentCard
-- Decompile time: 2.69 ms

local Parent = script:FindFirstAncestor("BuildExperience").Parent
local Foundation = require(Parent.Foundation)
local React = require(Parent.React)
local Text = Foundation.Text
local View = Foundation.View

return function(a1) -- Line: 20; upvalues: React (val), Text (val), View (val); types: a1: table
    local v1 = a1.testId or "agent-card"
    local v2 = {
        Header = React.createElement(
            Text,
            {
                LayoutOrder = 1,
                tag = "size-full-0 auto-y text-title-medium text-align-x-left text-truncate-end content-emphasis",
                Text = a1.title,
            }
        ),
        Content = React.createElement(
            Text,
            {
                LayoutOrder = 2,
                RichText = true,
                Text = a1.textContent,
                tag = if not a1.fitToContent then
                    "size-full-2000 text-body-medium text-wrap text-align-x-left text-align-y-top text-truncate-end content-emphasis"
                else
                    "size-full-0 auto-y text-body-medium text-wrap text-align-x-left content-emphasis",
                testId = ("%*-text-content"):format(v1),
            }
        ),
        Children = React.createElement(React.Fragment, nil, a1.children),
    }
    local createElement_3 = React.createElement
    local v3 = {
        LayoutOrder = a1.layoutOrder,
        tag = {
            ["col size-full-0 auto-y padding-large stroke-standard stroke-default radius-large"] = true,
            ["gap-large"] = a1.footer ~= nil,
            ["gap-xxsmall"] = a1.footer == nil,
        },
        testId = v1,
    }
    local v4 = {}
    local v5 = if a1.footer == nil then
        React.createElement(React.Fragment, nil, v2)
    else
        React.createElement(
            View,
            {LayoutOrder = 1, tag = "col gap-xxsmall size-full-0 auto-y"},
            v2
        )
    v4.Body = v5
    v4.Footer = if a1.footer == nil then
        nil
    else
        React.createElement(
            View,
            {LayoutOrder = 2, tag = "col size-full-0 auto-y"},
            {Content = a1.footer}
        )

    return createElement_3(View, v3, v4)
end