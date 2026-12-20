-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.Moments.Moments.Components.Comments.List.CommentsListFooterView
-- Decompile time: 2.24 ms

local Parent = script:FindFirstAncestor("Moments").Parent
local Foundation = require(Parent.Foundation)
local Localization = require(Parent.Localization)
local React = require(Parent.React)
local useLocalization = Localization.Hooks.useLocalization
local ButtonVariant = Foundation.Enums.ButtonVariant
local InputSize = Foundation.Enums.InputSize
local ProgressShape = Foundation.Enums.ProgressShape
local ProgressSize = Foundation.Enums.ProgressSize
local u25 = {retry = "Feature.Moments.Action.RetryLoadingComments"}

return function(a1)
    -- Line: 25
    -- upvalues: useLocalization (val), u25 (val), React (val), Foundation (val), ProgressShape (val)
    -- upvalues: ProgressSize (val), InputSize (val), ButtonVariant (val)
    -- types: a1: table
    local v1 = useLocalization(u25)

    if a1.status == "Loading" then
        return React.createElement(
            Foundation.View,
            {
                tag = "col align-x-center size-full-0 auto-y padding-y-medium",
                testId = "moments-comments-load-more-loading",
                LayoutOrder = a1.LayoutOrder,
            },
            {
                Spinner = React.createElement(
                    Foundation.Progress,
                    {
                        testId = "moments-comments-load-more-spinner",
                        shape = ProgressShape.Circle,
                        size = ProgressSize.Medium,
                    }
                ),
            }
        )
    end

    if a1.status == "Failed" then
        return React.createElement(
            Foundation.Button,
            {
                testId = "moments-comments-load-more-retry",
                LayoutOrder = a1.LayoutOrder,
                text = v1.retry,
                onActivated = a1.onRetry,
                size = InputSize.Small,
                variant = ButtonVariant.Standard,
            }
        )
    end

    return nil
end