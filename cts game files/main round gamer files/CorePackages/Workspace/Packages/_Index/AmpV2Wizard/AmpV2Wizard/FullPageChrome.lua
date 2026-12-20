-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.AmpV2Wizard.AmpV2Wizard.FullPageChrome
-- Decompile time: 6.60 ms

local AmpV2Wizard = script:FindFirstAncestor("AmpV2Wizard")
local Parent = AmpV2Wizard.Parent
local React = require(Parent.React)
local Foundation = require(Parent.Foundation)
local View = Foundation.View
local Text = Foundation.Text
local Divider = Foundation.Divider
local HeaderBar = Foundation.HeaderBar
local IconName = Foundation.Enums.IconName
local FFlagAmpV2WizardFullPageHeaderAlign = require(AmpV2Wizard.FFlagAmpV2WizardFullPageHeaderAlign)
local FFlagLuaAppAddTestIdsForArrow = (require(Parent.SharedFlags)).FFlagLuaAppAddTestIdsForArrow

return function(a1)
    -- Line: 38
    -- upvalues: React (val), HeaderBar (val), IconName (val), Text (val), FFlagLuaAppAddTestIdsForArrow (val)
    -- upvalues: FFlagAmpV2WizardFullPageHeaderAlign (val), View (val), Divider (val)
    -- types: a1: table
    local Leading, createElement_2, v1, v2
    local onBack = a1.onBack
    local onClose = a1.onClose
    local title = a1.title
    local createElement = React.createElement
    local Root = HeaderBar.Root
    local v3 = {}

    if onBack ~= nil then
        createElement_2 = React.createElement
        Leading = HeaderBar.Leading
        v1 = {
            Actions = if onBack == nil then
                nil
            else
                React.createElement(
                    HeaderBar.Actions,
                    {
                        actions = {{id = "back", icon = IconName.ChevronLargeLeft, onActivated = onBack}},
                    }
                ),
        }
        v1.Title = if title == nil or title == "" then
            nil
        else
            React.createElement(
                Text,
                {
                    tag = "auto-xy text-heading-medium content-emphasis",
                    LayoutOrder = 2,
                    testId = if not FFlagLuaAppAddTestIdsForArrow then nil else "amp-v2-wizard-full-page-header-title",
                    Text = title,
                }
            )
        v2 = createElement_2(Leading, nil, v1)
    elseif title == nil or title == "" then
        v2 = nil
    else
        createElement_2 = React.createElement
        Leading = HeaderBar.Leading
        v1 = {
            Actions = if onBack == nil then
                nil
            else
                React.createElement(
                    HeaderBar.Actions,
                    {
                        actions = {{id = "back", icon = IconName.ChevronLargeLeft, onActivated = onBack}},
                    }
                ),
        }
        v1.Title = if title == nil or title == "" then
            nil
        else
            React.createElement(
                Text,
                {
                    tag = "auto-xy text-heading-medium content-emphasis",
                    LayoutOrder = 2,
                    testId = if not FFlagLuaAppAddTestIdsForArrow then nil else "amp-v2-wizard-full-page-header-title",
                    Text = title,
                }
            )
        v2 = createElement_2(Leading, nil, v1)
    end

    v3.Leading = v2
    v3.Trailing = if onClose == nil then
        nil
    else
        React.createElement(
            HeaderBar.Trailing,
            nil,
            {
                Actions = React.createElement(
                    HeaderBar.Actions,
                    {actions = {{id = "close", icon = IconName.X, onActivated = onClose}}}
                ),
            }
        )
    local v4 = createElement(
        Root,
        {LayoutOrder = 1},
        v3
    )

    if FFlagAmpV2WizardFullPageHeaderAlign then
        return React.createElement(
            View,
            {tag = "col align-x-center size-full bg-surface-0", testId = "amp-v2-wizard-full-page"},
            {
                Column = React.createElement(
                    View,
                    {
                        tag = "col fill size-full-0",
                        testId = "amp-v2-wizard-full-page-column",
                        sizeConstraint = {MaxSize = Vector2.new(480, (1 / 0))},
                    },
                    {
                        Header = React.createElement(
                            View,
                            {
                                tag = "size-full-0 auto-y padding-x-small",
                                LayoutOrder = 1,
                                testId = "amp-v2-wizard-full-page-header",
                            },
                            {Bar = v4}
                        ),
                        Content = React.createElement(
                            View,
                            {
                                tag = "col fill size-full-0",
                                LayoutOrder = 2,
                                testId = "amp-v2-wizard-full-page-content",
                            },
                            a1.children
                        ),
                    }
                ),
            }
        )
    end

    return React.createElement(
        View,
        {tag = "col align-x-center size-full bg-surface-0", testId = "amp-v2-wizard-full-page"},
        {
            Header = v4,
            HeaderDivider = React.createElement(
                Divider,
                {LayoutOrder = 2}
            ),
            Content = React.createElement(
                View,
                {
                    tag = "col fill size-full-0",
                    LayoutOrder = 3,
                    sizeConstraint = {MaxSize = Vector2.new(480, (1 / 0))},
                },
                a1.children
            ),
        }
    )
end