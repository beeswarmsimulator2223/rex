-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.ProfilePlatform.ProfilePlatform.Components.UserProfileHeader.SocialCountsItem
-- Decompile time: 4.91 ms

local Parent = script:FindFirstAncestor("ProfilePlatform").Parent
local React = require(Parent.React)
local Interactable = require(Parent.UIBlox).Core.Control.Interactable
local Foundation = require(Parent.Foundation)
local Text = Foundation.Text
local useTokens = Foundation.Hooks.useTokens

local function NOOP() -- Line: 19
end

return function(a1)
    -- Line: 21
    -- upvalues: useTokens (val), React (val), Interactable (val), NOOP (val), Text (val)
    -- types: a1: table
    local v1 = useTokens()
    local v2 = not a1.isDisabled and a1.count ~= "0"
    local Emphasis = v2 and v1.Color.Content.Emphasis or v1.Color.Content.Muted
    local createElement = React.createElement
    local v3 = {
        Size = UDim2.fromScale(0.25, 0),
        BackgroundTransparency = 1,
        AutomaticSize = Enum.AutomaticSize.Y,
    }
    local Activated = React.Event.Activated
    v3[Activated] = if not v2 then NOOP else a1.onActivated
    v3.onStateChanged = NOOP
    v3.LayoutOrder = a1.layoutOrder
    v3.Active = v2

    return createElement(
        Interactable,
        v3,
        {
            UIListLayout = React.createElement(
                "UIListLayout",
                {
                    FillDirection = Enum.FillDirection.Vertical,
                    HorizontalAlignment = Enum.HorizontalAlignment.Left,
                    SortOrder = Enum.SortOrder.LayoutOrder,
                }
            ),
            Count = React.createElement(
                Text,
                {
                    tag = "text-align-y-bottom auto-xy",
                    LayoutOrder = 1,
                    Text = a1.count,
                    fontStyle = v1.Typography.HeadingSmall,
                    textStyle = Emphasis,
                }
            ),
            Text = React.createElement(
                Text,
                {
                    tag = "text-align-y-top auto-xy",
                    LayoutOrder = 2,
                    Text = a1.text,
                    fontStyle = v1.Typography.CaptionMedium,
                    textStyle = Emphasis,
                }
            ),
        }
    )
end