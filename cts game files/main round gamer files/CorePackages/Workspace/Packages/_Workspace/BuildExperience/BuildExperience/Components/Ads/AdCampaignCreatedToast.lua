-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.BuildExperience.BuildExperience.Components.Ads.AdCampaignCreatedToast
-- Decompile time: 2.19 ms

local Parent = script:FindFirstAncestor("BuildExperience").Parent
local Foundation = require(Parent.Foundation)
local React = require(Parent.React)
local ReactRoblox = require(Parent.ReactRoblox)
local Text = Foundation.Text
local View = Foundation.View

return function(a1)
    -- Line: 31
    -- upvalues: Foundation (val), React (val), ReactRoblox (val), View (val), Text (val)
    -- types: a1: table
    local v1 = Foundation.Hooks.useOverlay()
    local v2 = Foundation.Hooks.useTokens()
    local useEffect = React.useEffect
    local v3 = {a1.onClose}

    useEffect(
        function() -- Line: 35; upvalues: a1 (val)
            local u4 = task.delay(5, a1.onClose)
            return function() -- Line: 37; upvalues: u4 (val)
                task.cancel(u4)
            end
        end,
        v3
    )

    if v1 == nil then
        return nil
    end

    local v4 = a1.testId or "AdCampaignCreatedToast"
    local v5 = false

    if a1.actionText ~= nil then
        v5 = a1.onActionActivated ~= nil
    end

    return ReactRoblox.createPortal(
        React.createElement(
            View,
            {
                ZIndex = 999,
                tag = "row align-y-center gap-medium anchor-bottom-center auto-xy padding-x-large padding-y-xsmall radius-medium bg-system-contrast",
                Position = UDim2.new(0.5, 0, 1, -v2.Padding.XLarge),
                testId = v4,
            },
            {
                Title = React.createElement(
                    Text,
                    {
                        LayoutOrder = 1,
                        tag = "auto-xy padding-y-small text-body-medium content-inverse-emphasis",
                        Text = a1.title,
                    }
                ),
                Action = if not v5 then
                    nil
                else
                    React.createElement(
                        View,
                        {
                            LayoutOrder = 2,
                            tag = "auto-xy",
                            onActivated = a1.onActionActivated,
                            testId = ("%*.Action"):format(v4),
                        },
                        {
                            Label = React.createElement(
                                Text,
                                {
                                    RichText = true,
                                    tag = "auto-xy text-body-medium content-inverse-emphasis",
                                    Text = ("<u>%*</u>"):format(a1.actionText),
                                }
                            ),
                        }
                    ),
            }
        ),
        v1
    )
end