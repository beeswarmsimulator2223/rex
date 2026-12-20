-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.BuildExperience.BuildExperience.Components.Ads.CreateAdCampaignSheet.FundedErrorDialog.useFundedErrorDialogViewModel
-- Decompile time: 2.33 ms

local Parent = script:FindFirstAncestor("BuildExperience").Parent
local FocusNavigationUtils = require(Parent.FocusNavigationUtils)
local InputHandlers = require(Parent.InputHandlers)
local React = require(Parent.React)
local ReactFocusNavigation = require(Parent.ReactFocusNavigation)

require(script.Parent.FundedErrorDialogView)

local FocusNavigableSurfaceIdentifierEnum = FocusNavigationUtils.FocusNavigableSurfaceIdentifierEnum
local FocusNavigationEventNameEnum = FocusNavigationUtils.FocusNavigationEventNameEnum
local useFocusRoot = FocusNavigationUtils.useFocusRoot
local useDefaultFocusBehavior = ReactFocusNavigation.useDefaultFocusBehavior
local u27 = {}
u27[Enum.KeyCode.ButtonB] = FocusNavigationEventNameEnum.NavigateBack
u27[Enum.KeyCode.Escape] = FocusNavigationEventNameEnum.NavigateBack

return function(a1)
    -- Line: 31
    -- upvalues: React (val), FocusNavigationEventNameEnum (val), InputHandlers (val), useFocusRoot (val)
    -- upvalues: FocusNavigableSurfaceIdentifierEnum (val), u27 (val), useDefaultFocusBehavior (val)
    -- types: a1: table
    local v1
    local onDismiss = a1.onDismiss
    local v2 = {onDismiss}
    v2, v1 = useDefaultFocusBehavior(
        (useFocusRoot({
            isAutoFocusRoot = true,
            shouldRestoreFocus = false,
            surfaceIdentifier = FocusNavigableSurfaceIdentifierEnum.PopUp,
            eventMap = u27,
            eventHandlers = React.useMemo(
                function()
                    -- Line: 33
                    -- upvalues: FocusNavigationEventNameEnum (upval), InputHandlers (upval), onDismiss (val)
                    local v1 = {}
                    v1[FocusNavigationEventNameEnum.NavigateBack] = {
                        handler = InputHandlers.onRelease(function(a1) -- Line: 37; upvalues: onDismiss (upval)
                            onDismiss()
                            a1:cancel()
                        end),
                    }

                    return v1
                end,
                v2
            ),
        }))
    )

    return {
        title = a1.title,
        description = a1.description,
        retryText = a1.retryText,
        isRetryPending = a1.isRetryPending,
        dialogRef = v1,
        retryRef = v2,
        onRetry = a1.onRetry,
        onDismiss = onDismiss,
    }
end