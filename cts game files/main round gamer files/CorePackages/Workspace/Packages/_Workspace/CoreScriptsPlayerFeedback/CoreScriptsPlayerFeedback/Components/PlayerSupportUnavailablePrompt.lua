-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.CoreScriptsPlayerFeedback.CoreScriptsPlayerFeedback.Components.PlayerSupportUnavailablePrompt
-- Decompile time: 8.65 ms

local CoreScriptsPlayerFeedback = script:FindFirstAncestor("CoreScriptsPlayerFeedback")
local Parent = CoreScriptsPlayerFeedback.Parent
local React = require(Parent.React)
local Foundation = require(Parent.Foundation)
local Dialog = Foundation.Dialog
local Icon = Foundation.Icon
local Text = Foundation.Text
local View = Foundation.View
local IconSize = Foundation.Enums.IconSize
local ButtonVariant = Foundation.Enums.ButtonVariant
local useTokens = Foundation.Hooks.useTokens
local BuilderIcons = require(Parent.BuilderIcons)
local IconVariant = BuilderIcons.IconVariant
local useLocalization = require(Parent.Localization).Hooks.useLocalization
local useEscapeDismiss = require(CoreScriptsPlayerFeedback.Hooks.useEscapeDismiss)
local FFlagPlayerSupportPromptEventIngest = require(CoreScriptsPlayerFeedback.Flags.FFlagPlayerSupportPromptEventIngest)
local PlayerSupportPromptTelemetry = require(CoreScriptsPlayerFeedback.Telemetry.PlayerSupportPromptTelemetry)
local u43 = {
    TICKET_CREATION_TEXT_FILTER_ERROR = {titleKey = "TextFilterTitle", bodyKey = "TextFilterBody", hasReportLink = true},
    TICKET_CREATION_GIBBERISH_ERROR = {titleKey = "TextFilterTitle", bodyKey = "GibberishBody"},
    TICKET_CREATION_ELIGIBILITY_FAILURE_REASON_UNDER13 = {titleKey = "Under13Title", bodyKey = "Under13Body"},
    TICKET_CREATION_ELIGIBILITY_FAILURE_REASON_NOT_RECENTLY_VISITED = {titleKey = "NotRecentlyVisitedTitle", bodyKey = "NotRecentlyVisitedBody"},
    TICKET_CREATION_ELIGIBILITY_FAILURE_REASON_OPEN_TICKET_LIMIT_REACHED = {titleKey = "OpenTicketLimitTitle", bodyKey = "OpenTicketLimitBody"},
    RateLimited = {titleKey = "RateLimitedTitle", bodyKey = "RateLimitedBody"},
}
local u50 = {titleKey = "DefaultTitle", bodyKey = "DefaultBody"}

local function openAbuseReportPage() -- Line: 105
    pcall(function() -- Line: 106
        local RobloxGui = game:GetService("CoreGui"):FindFirstChild("RobloxGui")
        local Modules = RobloxGui and RobloxGui:FindFirstChild("Modules") or nil
        local Settings = Modules and Modules:FindFirstChild("Settings") or nil
        local SettingsHub = Settings and Settings:FindFirstChild("SettingsHub") or nil

        if not SettingsHub then
            return
        end

        local v1 = require(SettingsHub)
        v1:SetVisibility(true, false, v1.Instance.ReportAbusePage)
    end)
end

return (React.memo(function(a1)
    -- Line: 120
    -- upvalues: useTokens (val), useLocalization (val), u43 (val), u50 (val), FFlagPlayerSupportPromptEventIngest (val)
    -- upvalues: React (val), PlayerSupportPromptTelemetry (val), useEscapeDismiss (val), Dialog (val), View (val)
    -- upvalues: Icon (val), BuilderIcons (val), IconSize (val), IconVariant (val), Text (val), ButtonVariant (val)
    -- types: a1: table
    local v1
    local v2 = useTokens()
    local v3 = useLocalization({
        BackButton = "CoreScripts.FeedbackPrompt.PlayerSupportPrompt.BackButton",
        Under13Title = "CoreScripts.FeedbackPrompt.PlayerSupportPrompt.Unavailable.Under13.Title",
        Under13Body = "CoreScripts.FeedbackPrompt.PlayerSupportPrompt.Unavailable.Under13.Body",
        NotRecentlyVisitedTitle = "CoreScripts.FeedbackPrompt.PlayerSupportPrompt.Unavailable.NotRecentlyVisited.Title",
        NotRecentlyVisitedBody = "CoreScripts.FeedbackPrompt.PlayerSupportPrompt.Unavailable.NotRecentlyVisited.Body",
        OpenTicketLimitTitle = "CoreScripts.FeedbackPrompt.PlayerSupportPrompt.Unavailable.OpenTicketLimit.Title",
        OpenTicketLimitBody = "CoreScripts.FeedbackPrompt.PlayerSupportPrompt.Unavailable.OpenTicketLimit.Body",
        RateLimitedTitle = "CoreScripts.FeedbackPrompt.PlayerSupportPrompt.Unavailable.RateLimited.Title",
        RateLimitedBody = "CoreScripts.FeedbackPrompt.PlayerSupportPrompt.Unavailable.RateLimited.Body",
        DefaultTitle = "CoreScripts.FeedbackPrompt.PlayerSupportPrompt.Unavailable.Default.Title",
        DefaultBody = "CoreScripts.FeedbackPrompt.PlayerSupportPrompt.Unavailable.Default.Body",
        TextFilterTitle = "CoreScripts.FeedbackPrompt.PlayerSupportPrompt.Unavailable.TextFilter.Title",
        TextFilterBody = "CoreScripts.FeedbackPrompt.PlayerSupportPrompt.Unavailable.TextFilter.Body",
        GibberishBody = "CoreScripts.FeedbackPrompt.PlayerSupportPrompt.Unavailable.Gibberish.Body",
        TextFilterLink = "CoreScripts.FeedbackPrompt.PlayerSupportPrompt.ReportAbuse.Link",
    })
    local v4 = u43[a1.reason or ""] or u50
    local v5 = {
        title = v3[v4.titleKey],
        body = v3[v4.bodyKey],
        hasReportLink = v4.hasReportLink,
    }
    local u21 = a1.reason or ""

    if FFlagPlayerSupportPromptEventIngest then
        v1 = {u21}
        React.useEffect(
            function() -- Line: 151; upvalues: PlayerSupportPromptTelemetry (upval), u21 (val)
                PlayerSupportPromptTelemetry.logUnavailableShown(u21)
            end,
            v1
        )
    end

    local useCallback = React.useCallback
    v1 = if not FFlagPlayerSupportPromptEventIngest then
        {a1.closePrompt, a1.openPlayerSupportPrompt}
    else
        {a1.closePrompt, a1.openPlayerSupportPrompt, u21}
    local v6 = useCallback(
        function()
            -- Line: 159
            -- upvalues: FFlagPlayerSupportPromptEventIngest (upval), a1 (val), PlayerSupportPromptTelemetry (upval)
            -- upvalues: u21 (val)
            if FFlagPlayerSupportPromptEventIngest and a1.openPlayerSupportPrompt then
                PlayerSupportPromptTelemetry.log({
                    action = PlayerSupportPromptTelemetry.Action.RejectionRetry,
                    reason = u21,
                })
            end

            a1.closePrompt()

            if a1.openPlayerSupportPrompt then
                a1.openPlayerSupportPrompt()
            end
        end,
        v1
    )
    local useCallback_2 = React.useCallback
    local v7 = if not FFlagPlayerSupportPromptEventIngest then
        {a1.closePrompt}
    else
        {a1.closePrompt, u21}
    local v8 = useCallback_2(
        function()
            -- Line: 179
            -- upvalues: FFlagPlayerSupportPromptEventIngest (upval), PlayerSupportPromptTelemetry (upval), u21 (val)
            -- upvalues: a1 (val)
            if FFlagPlayerSupportPromptEventIngest then
                PlayerSupportPromptTelemetry.log({
                    action = PlayerSupportPromptTelemetry.Action.ReportAbuseClicked,
                    reason = u21,
                })
            end

            a1.closePrompt()

            pcall(function() -- Line: 106
                local RobloxGui = game:GetService("CoreGui"):FindFirstChild("RobloxGui")
                local Modules = RobloxGui and RobloxGui:FindFirstChild("Modules") or nil
                local Settings = Modules and Modules:FindFirstChild("Settings") or nil
                local SettingsHub = Settings and Settings:FindFirstChild("SettingsHub") or nil

                if not SettingsHub then
                    return
                end

                local v1 = require(SettingsHub)
                v1:SetVisibility(true, false, v1.Instance.ReportAbusePage)
            end)
        end,
        v7
    )

    useEscapeDismiss("PlayerSupportUnavailableCancel", v6)

    return React.createElement(
        Dialog.Root,
        {hasBackdrop = true},
        {
            Content = React.createElement(
                Dialog.Content,
                {LayoutOrder = 1},
                {
                    Body = React.createElement(
                        View,
                        {
                            tag = "col gap-large size-full-0 auto-y",
                            padding = {top = UDim.new(0, v2.Size.Size_500)},
                        },
                        {
                            TitleRow = React.createElement(
                                View,
                                {tag = "row items-center gap-small auto-y", LayoutOrder = 1},
                                {
                                    AlertIcon = React.createElement(
                                        Icon,
                                        {
                                            LayoutOrder = 1,
                                            name = BuilderIcons.Icon.TriangleExclamation,
                                            size = IconSize.Large,
                                            variant = IconVariant.Filled,
                                            style = v2.Color.System.Alert,
                                        }
                                    ),
                                    TitleText = React.createElement(
                                        Text,
                                        {
                                            tag = "auto-xy text-heading-small text-align-x-left",
                                            LayoutOrder = 2,
                                            Text = v5.title,
                                            TextYAlignment = Enum.TextYAlignment.Center,
                                            textStyle = v2.Color.Content.Emphasis,
                                        }
                                    ),
                                }
                            ),
                            Paragraph = React.createElement(
                                Text,
                                {
                                    tag = "size-full-0 auto-y text-body-medium text-wrap text-align-x-left",
                                    LayoutOrder = 2,
                                    Text = v5.body,
                                    textStyle = v2.Color.Content.Default,
                                }
                            ),
                            LinkRow = if not v5.hasReportLink then
                                nil
                            else
                                React.createElement(
                                    Text,
                                    {
                                        RichText = true,
                                        tag = "size-full-0 auto-y text-body-medium text-wrap text-align-x-left",
                                        LayoutOrder = 3,
                                        Text = v3.TextFilterLink,
                                        onActivated = v8,
                                        selection = {Selectable = true},
                                        textStyle = v2.Color.Content.Default,
                                    }
                                ),
                        }
                    ),
                }
            ),
            Actions = React.createElement(
                Dialog.Actions,
                {
                    LayoutOrder = 2,
                    actions = {
                        {
                            text = v3.BackButton,
                            variant = ButtonVariant.Emphasis,
                            onActivated = v6,
                        },
                    },
                }
            ),
        }
    )
end))