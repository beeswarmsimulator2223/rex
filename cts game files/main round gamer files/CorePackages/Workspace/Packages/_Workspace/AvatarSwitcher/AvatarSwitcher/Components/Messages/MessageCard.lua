-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AvatarSwitcher.AvatarSwitcher.Components.Messages.MessageCard
-- Decompile time: 3.16 ms

local Parent = script:FindFirstAncestor("AvatarSwitcher").Parent
local React = require(Parent.React)
local Foundation = require(Parent.Foundation)
local useTokens = Foundation.Hooks.useTokens
local FFlagAvatarSwitcherUiFixes = (require(Parent.AvatarExperienceFlags)).FFlagAvatarSwitcherUiFixes

return function(a1)
    -- Line: 20
    -- upvalues: useTokens (val), React (val), Foundation (val), FFlagAvatarSwitcherUiFixes (val)
    -- types: a1: table
    local Size_800 = useTokens().Size.Size_800
    local createElement = React.createElement
    local View = Foundation.View
    local v1 = {
        tag = "col gap-medium stroke-default bg-shift-100 radius-medium padding-large",
        Size = a1.Size,
        AutomaticSize = a1.AutomaticSize,
    }
    local v2 = {}
    local createElement_2 = React.createElement
    local View_2 = Foundation.View
    local v3 = {
        Image = React.createElement(
            Foundation.Image,
            {
                LayoutOrder = 1,
                tag = if a1.icon ~= "Info" then "content-system-warning" else "",
                Image = if a1.icon ~= "Info" then "icons/status/alert" else "icons/actions/info",
                Size = UDim2.fromOffset(Size_800, Size_800),
            }
        ),
        HeaderText = React.createElement(
            Foundation.Text,
            {
                tag = "auto-y text-align-x-left anchor-center-right text-title-medium text-wrap grow",
                LayoutOrder = 2,
                Text = a1.headerText,
            }
        ),
    }
    local onClose = a1.onClose
        and React.createElement(
            Foundation.Image,
            {
                tag = "size-600 radius-small",
                Image = "icons/navigation/close",
                LayoutOrder = 3,
                onActivated = a1.onClose,
            }
        )
    v3.CloseButton = onClose
    v2.Header = createElement_2(
        View_2,
        {tag = "size-full-0 auto-y row align-y-center gap-small"},
        v3
    )
    local contentText = if not FFlagAvatarSwitcherUiFixes then
        React.createElement(
            Foundation.Text,
            {
                tag = " size-full-0 auto-y text-align-x-left text-body-medium text-wrap",
                Text = a1.contentText,
            }
        )
    else
        a1.contentText
            and React.createElement(
                Foundation.Text,
                {
                    tag = " size-full-0 auto-y text-align-x-left text-body-medium text-wrap",
                    Text = a1.contentText,
                }
            )
    v2.ContentText = contentText

    return createElement(View, v1, v2)
end