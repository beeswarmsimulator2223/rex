-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.SduiSharedUtilities.SduiSharedUtilities.ui.SduiFeatureErrorUi
-- Decompile time: 1.88 ms

local Parent = script:FindFirstAncestor("SduiSharedUtilities").Parent
local React = require(Parent.React)
local Foundation = require(Parent.Foundation)
local Text = Foundation.Text
local Button = Foundation.Button
local ButtonVariant = Foundation.Enums.ButtonVariant
local ButtonSize = Foundation.Enums.ButtonSize
local useTokens = Foundation.Hooks.useTokens
local useLocalization = (require(Parent.Localization)).Hooks.useLocalization

return function(a1)
    -- Line: 17
    -- upvalues: useTokens (val), useLocalization (val), React (val), Text (val), Button (val), ButtonSize (val)
    -- upvalues: ButtonVariant (val)
    -- types: a1: table
    local v1 = useTokens()
    local v2 = useLocalization({
        errorMessage = "Feature.Toast.NetworkingError.SomethingIsWrong",
        retryButtonText = "InGame.CommonUI.Button.Retry",
    })

    return React.createElement(
        "Frame",
        {
            BackgroundTransparency = 1,
            BorderSizePixel = 0,
            Size = UDim2.new(1, 0, 0, 0),
            AutomaticSize = Enum.AutomaticSize.Y,
        },
        {
            Layout = React.createElement(
                "UIListLayout",
                {
                    SortOrder = Enum.SortOrder.LayoutOrder,
                    FillDirection = Enum.FillDirection.Vertical,
                    HorizontalAlignment = Enum.HorizontalAlignment.Center,
                    VerticalAlignment = Enum.VerticalAlignment.Center,
                    Padding = UDim.new(0, v1.Gap.Large),
                }
            ),
            ErrorText = React.createElement(
                Text,
                {
                    tag = "auto-xy text-body-medium content-default text-align-x-center",
                    LayoutOrder = 1,
                    Text = v2.errorMessage,
                }
            ),
            RetryButton = if not a1.onRetry then
                nil
            else
                React.createElement(
                    Button,
                    {
                        LayoutOrder = 2,
                        text = v2.retryButtonText,
                        onActivated = a1.onRetry,
                        size = ButtonSize.Medium,
                        variant = ButtonVariant.Emphasis,
                    }
                ),
        }
    )
end