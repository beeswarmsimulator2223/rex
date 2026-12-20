-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AccountUpgrade.AccountUpgrade.Components.MarketingConsentCheckbox
-- Decompile time: 3.58 ms

local Parent = script:FindFirstAncestor("AccountUpgrade").Parent
local React = require(Parent.React)
local Foundation = require(Parent.Foundation)
local View = Foundation.View
local Text = Foundation.Text
local Checkbox = Foundation.Checkbox
local InputSize = Foundation.Enums.InputSize
local StateLayerAffordance = Foundation.Enums.StateLayerAffordance

return function(a1)
    -- Line: 29
    -- upvalues: InputSize (val), React (val), View (val), Checkbox (val), Text (val), StateLayerAffordance (val)
    -- types: a1: table
    local v1 = true

    if a1.size ~= InputSize.Small then
        v1 = a1.size == InputSize.XSmall
    end

    local v2 = a1.smallGap == true
    local onToggled = a1.onToggled
    local isDisabled = a1.isDisabled

    return React.createElement(
        View,
        {
            testId = "AccountUpgradeMarketingConsent",
            tag = {
                ["row align-y-top size-full-0 auto-y"] = true,
                ["gap-small"] = v2,
                ["gap-medium"] = not v2,
            },
            LayoutOrder = a1.LayoutOrder,
        },
        {
            Box = React.createElement(
                Checkbox,
                {
                    label = "",
                    LayoutOrder = 1,
                    testId = "AccountUpgradeMarketingConsentBox",
                    isChecked = a1.isChecked,
                    isDisabled = isDisabled,
                    onActivated = React.useCallback(
                        function(a1) -- Line: 34; upvalues: onToggled (val); types: a1: boolean
                            onToggled()
                        end,
                        {onToggled}
                    ),
                    size = a1.size,
                }
            ),
            Text = React.createElement(
                View,
                {
                    LayoutOrder = 2,
                    testId = "AccountUpgradeMarketingConsentText",
                    tag = {["fill size-full-0 auto-y"] = true, ["padding-top-xxsmall"] = v1},
                    GroupTransparency = if not isDisabled then 0 else 0.5,
                },
                {
                    Text = React.createElement(
                        Text,
                        {
                            Text = a1.text,
                            tag = {
                                ["size-full-0 auto-y text-wrap text-align-x-left content-emphasis"] = true,
                                ["text-body-small"] = v1,
                                ["text-body-medium"] = not v1,
                            },
                            onActivated = React.useCallback(
                                function() -- Line: 37; upvalues: isDisabled (val), onToggled (val)
                                    if not isDisabled then
                                        onToggled()
                                    end
                                end,
                                {onToggled, isDisabled}
                            ),
                            isDisabled = isDisabled,
                            stateLayer = {affordance = StateLayerAffordance.None},
                            selection = {Selectable = false},
                        }
                    ),
                }
            ),
        }
    )
end