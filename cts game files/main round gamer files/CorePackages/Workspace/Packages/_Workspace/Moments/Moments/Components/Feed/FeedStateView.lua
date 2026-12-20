-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.Moments.Moments.Components.Feed.FeedStateView
-- Decompile time: 8.01 ms

local Moments = script:FindFirstAncestor("Moments")
local Parent = Moments.Parent
local Foundation = require(Parent.Foundation)
local Localization = require(Parent.Localization)
local MomentsCommon = require(Parent.MomentsCommon)
local React = require(Parent.React)
local FocusNavigationUtils = require(Parent.FocusNavigationUtils)
local useLocalization = Localization.Hooks.useLocalization
local useTokens = Foundation.Hooks.useTokens

require(script.Parent.FeedTypes)

local FeedMessageView = require(script.Parent.FeedMessageView)
local FFlagMomentsContextualMenuFocusNavigation = require(Moments.Flags.FFlagMomentsContextualMenuFocusNavigation)
local FFlagMomentsFeedErrorStateRedesign = require(Moments.Flags.FFlagMomentsFeedErrorStateRedesign)
local FFlagMomentsParentTimeLimit = MomentsCommon.Flags.FFlagMomentsParentTimeLimit
local FocusRoot = FocusNavigationUtils.FocusRoot
local FocusNavigableSurfaceIdentifierEnum = FocusNavigationUtils.FocusNavigableSurfaceIdentifierEnum
local Button = Foundation.Button
local Text = Foundation.Text
local View = Foundation.View
local IconName = Foundation.Enums.IconName
local u52 = {
    somethingWentWrong = "CommonUI.Messages.Response.SomethingWentWrong",
    retryLabel = "Feature.Moments.Action.Retry",
}
local u53 = {failedTitle = "Feature.Moments.Label.FeedFailedToLoad", failedMessage = "Feature.Moments.Label.Error"}
local u54 = {retryLabel = "Feature.Moments.Action.Retry"}

local function CenteredOverlay(a1)
    -- Line: 85
    -- upvalues: React (val), FocusRoot (val), FocusNavigableSurfaceIdentifierEnum (val)
    -- upvalues: FFlagMomentsContextualMenuFocusNavigation (val), View (val)
    -- types: a1: table
    return React.createElement(
        FocusRoot,
        {
            isAutoFocusRoot = true,
            surfaceIdentifier = FocusNavigableSurfaceIdentifierEnum.CentralOverlay,
            isFocusable = if not FFlagMomentsContextualMenuFocusNavigation then nil else a1.isFocusable,
            frameProps = if a1.zIndex == nil then nil else {ZIndex = a1.zIndex},
        },
        {
            Content = React.createElement(
                View,
                {
                    tag = "col align-x-center align-y-center gap-medium size-full padding-xlarge bg-surface-0",
                },
                a1.children
            ),
        }
    )
end

local function FeedErrorMessage(a1)
    -- Line: 100
    -- upvalues: useTokens (val), useLocalization (val), u52 (val), React (val), Localization (val)
    -- upvalues: FeedMessageView (val), IconName (val)
    -- types: a1: table
    local v1 = useTokens()
    local v2 = useLocalization(u52)
    local u10 = React.useContext(Localization.LocalizationRoactContext)
    local v3 = "Moments couldn't load"

    if u10 ~= nil then
        local success, err = pcall(function() -- Line: 108; upvalues: u10 (val)
            return u10:Format("Feature.Moments.Label.FeedCouldNotLoad")
        end)

        if success
            and typeof(err) == "string"
            and err ~= ""
            and err ~= "Feature.Moments.Label.FeedCouldNotLoad" then
            v3 = err
        end
    end

    return React.createElement(
        FeedMessageView,
        {
            tilted = false,
            testId = "--moments-feed-error",
            iconName = IconName.TriangleExclamation,
            iconSize = v1.Size.Size_1600,
            title = v3,
            description = v2.somethingWentWrong,
            primaryAction = {
                testId = "--moments-feed-error--retry",
                text = v2.retryLabel,
                onActivated = a1.onRetry,
            },
        }
    )
end

local function LegacyFailedMessage() -- Line: 131; upvalues: useLocalization (val), u53 (val), React (val), Text (val)
    local v1 = useLocalization(u53)
    return React.createElement(
        React.Fragment,
        nil,
        {
            Title = React.createElement(
                Text,
                {
                    LayoutOrder = 1,
                    tag = "size-full-0 auto-y text-heading-medium text-wrap text-align-x-center content-emphasis",
                    Text = v1.failedTitle,
                }
            ),
            Description = React.createElement(
                Text,
                {
                    LayoutOrder = 2,
                    tag = "size-full-0 auto-y text-body-medium text-wrap text-align-x-center content-default",
                    Text = v1.failedMessage,
                }
            ),
        }
    )
end

local function LoadMoreRetryOverlay(a1)
    -- Line: 148
    -- upvalues: useLocalization (val), u54 (val), React (val), View (val), Button (val), Foundation (val)
    -- types: a1: table
    return React.createElement(
        View,
        {tag = "col align-x-center align-y-bottom size-full padding-large", ZIndex = a1.zIndex},
        {
            RetryButton = React.createElement(
                Button,
                {
                    onActivated = a1.onRetry,
                    size = Foundation.Enums.InputSize.Small,
                    text = (useLocalization(u54)).retryLabel,
                    variant = Foundation.Enums.ButtonVariant.Standard,
                }
            ),
        }
    )
end

return function(a1)
    -- Line: 172
    -- upvalues: FFlagMomentsFeedErrorStateRedesign (val), React (val), CenteredOverlay (val), FeedErrorMessage (val)
    -- upvalues: LegacyFailedMessage (val), Text (val), FFlagMomentsParentTimeLimit (val), View (val)
    -- upvalues: LoadMoreRetryOverlay (val)
    -- types: a1: table
    local status = a1.status

    if FFlagMomentsFeedErrorStateRedesign and status == "Failed" then
        return React.createElement(
            CenteredOverlay,
            {zIndex = a1.zIndex, isFocusable = a1.active},
            {
                Message = React.createElement(
                    FeedErrorMessage,
                    {onRetry = a1.onRetry}
                ),
            }
        )
    end

    if status == "Failed" then
        return React.createElement(
            CenteredOverlay,
            {zIndex = a1.zIndex, isFocusable = a1.active},
            {Message = React.createElement(LegacyFailedMessage)}
        )
    end

    if status == "Empty" and a1.emptyState ~= nil then
        return React.createElement(
            CenteredOverlay,
            {zIndex = a1.zIndex, isFocusable = a1.active},
            {EmptyState = a1.emptyState}
        )
    end

    if status == "Empty" then
        return React.createElement(
            CenteredOverlay,
            {zIndex = a1.zIndex, isFocusable = a1.active},
            {
                Message = React.createElement(
                    Text,
                    {
                        LayoutOrder = 1,
                        tag = "size-full-0 auto-y text-body-large text-wrap text-align-x-center content-emphasis",
                        Text = "No moments yet",
                    }
                ),
                Cta = a1.emptyContent,
            }
        )
    end

    if FFlagMomentsParentTimeLimit and status == "LimitReached" then
        return React.createElement(
            View,
            {
                tag = "col align-x-center align-y-center gap-medium size-full padding-xlarge bg-surface-0",
                ZIndex = a1.zIndex,
            },
            {
                TimeLimit = React.createElement(require(script.Parent.Items.TimeLimit.MomentsTimeLimitContainer)),
            }
        )
    end

    if a1.loadMoreFailed then
        return React.createElement(
            LoadMoreRetryOverlay,
            {onRetry = a1.onRetry, zIndex = a1.zIndex}
        )
    end

    return nil
end