-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.BuildExperience.BuildExperience.Components.AgentCard.AgentPlanCard
-- Decompile time: 5.28 ms

local BuildExperience = script:FindFirstAncestor("BuildExperience")
local Parent = BuildExperience.Parent
local Foundation = require(Parent.Foundation)
local Markdown = require(Parent.Markdown)
local React = require(Parent.React)
local useLocalization = require(Parent.Localization).Hooks.useLocalization
local LocalizationStrings = require(BuildExperience.LocalizationStrings)
local AgentCard = require(script.Parent.AgentCard)
local AgentCardActions = require(script.Parent.AgentCardActions)
local getMarkdownRendererProps = require(BuildExperience.utils.getMarkdownRendererProps)
local FFlagBuildExperienceMarkdownCommonMarkProfile = require(BuildExperience.Flags.FFlagBuildExperienceMarkdownCommonMarkProfile)
local ChatCardPriority = require(BuildExperience.Components.Chat.ChatCardEmphasis.ChatCardPriority)
local useChatCardEmphasis = require(BuildExperience.Components.Chat.ChatCardEmphasis.useChatCardEmphasis)
local Button = Foundation.Button
local Sheet = Foundation.Sheet
local Text = Foundation.Text
local View = Foundation.View
local ButtonVariant = Foundation.Enums.ButtonVariant
local FillBehavior = Foundation.Enums.FillBehavior
local InputSize = Foundation.Enums.InputSize
local MarkdownViewer = Markdown.Components.MarkdownViewer

local function AgentPlanSheet(a1)
    -- Line: 47
    -- upvalues: useLocalization (val), LocalizationStrings (val), Foundation (val), React (val)
    -- upvalues: getMarkdownRendererProps (val), Sheet (val), Text (val), View (val), MarkdownViewer (val)
    -- upvalues: FFlagBuildExperienceMarkdownCommonMarkProfile (val)
    -- types: a1: table
    local v1 = useLocalization({overview = LocalizationStrings.AGENT_PLAN_OVERVIEW})
    local u9 = Foundation.Hooks.useTokens()
    local Default = u9.Color.Content.Default

    return React.createElement(
        Sheet.Root,
        {
            defaultSnapPointIndex = 1,
            isOpen = a1.isOpen,
            onClose = a1.onClose,
            snapPoints = {0.5, 1},
            testId = a1.testId,
        },
        {
            Header = React.createElement(
                Sheet.Header,
                nil,
                {
                    Title = React.createElement(
                        Text,
                        {
                            LayoutOrder = 1,
                            tag = "size-full-0 auto-y margin-x-small padding-y-small text-heading-small text-wrap text-align-x-left content-emphasis",
                            Text = a1.title,
                        }
                    ),
                }
            ),
            Content = React.createElement(
                Sheet.Content,
                nil,
                {
                    OverviewAndBody = React.createElement(
                        View,
                        {tag = "col gap-xsmall size-full-0 auto-y margin-x-small padding-bottom-large"},
                        {
                            Overview = React.createElement(
                                Text,
                                {
                                    LayoutOrder = 1,
                                    tag = "size-full-0 auto-y text-title-medium text-wrap text-align-x-left content-default",
                                    Text = v1.overview,
                                }
                            ),
                            Body = React.createElement(
                                MarkdownViewer,
                                {
                                    Markdown = a1.textContent,
                                    WrapperProps = {
                                        LayoutOrder = 2,
                                        tag = "size-full-0 auto-y text-body-medium content-emphasis",
                                        testId = ("%*-text-content"):format(a1.testId),
                                    },
                                    MarkdownRendererProps = React.useMemo(
                                        function()
                                            -- Line: 53
                                            -- upvalues: getMarkdownRendererProps (upval), u9 (val), Default (val)
                                            return getMarkdownRendererProps(u9, Default)
                                        end,
                                        {u9, Default}
                                    ),
                                    ParserProfile = if not FFlagBuildExperienceMarkdownCommonMarkProfile then nil else "CommonMark",
                                }
                            ),
                        }
                    ),
                }
            ),
        }
    )
end

return function(a1)
    -- Line: 102
    -- upvalues: useLocalization (val), LocalizationStrings (val), React (val), useChatCardEmphasis (val)
    -- upvalues: ChatCardPriority (val), AgentCard (val), AgentCardActions (val), Button (val), InputSize (val)
    -- upvalues: ButtonVariant (val), FillBehavior (val), AgentPlanSheet (val)
    -- types: a1: table
    local v1 = useLocalization({
        build = LocalizationStrings.AGENT_PLAN_BUILD,
        view = LocalizationStrings.AGENT_PLAN_VIEW,
    })
    local v2 = a1.testId or "agent-plan-card"
    local v3, u14 = React.useState(false)
    local v4 = useChatCardEmphasis(if a1.isBuildDisabled ~= true then ChatCardPriority.AgentProposal else nil)
    local useCallback = React.useCallback
    local v5 = {a1.isBuildDisabled, a1.onBuild}
    local v6 = useCallback(
        function() -- Line: 112; upvalues: a1 (val)
            if a1.isBuildDisabled == true then
                return
            end

            a1.onBuild()
        end,
        v5
    )
    local v7 = React.useCallback(
        function() -- Line: 119; upvalues: u14 (val)
            u14(true)
        end,
        {}
    )
    v5 = React.useCallback(
        function() -- Line: 123; upvalues: u14 (val)
            u14(false)
        end,
        {}
    )
    local createElement = React.createElement
    local Fragment = React.Fragment
    local v8 = {}
    local createElement_2 = React.createElement
    local v9 = {title = a1.title}
    local summary = a1.summary or a1.textContent
    v9.textContent = summary
    v9.layoutOrder = a1.layoutOrder
    v9.testId = v2
    local v10 = {}
    local createElement_3 = React.createElement
    local v11 = {}
    local createElement_4 = React.createElement
    local v12 = {LayoutOrder = 1, text = v1.build, size = InputSize.Small}
    local SoftEmphasis = if v4 ~= false then ButtonVariant.Emphasis else ButtonVariant.SoftEmphasis
    v12.variant = SoftEmphasis
    v12.fillBehavior = FillBehavior.Fill
    v12.isDisabled = a1.isBuildDisabled == true
    v12.onActivated = v6
    v12.testId = ("%*-build-button"):format(v2)
    v11.Build = createElement_4(Button, v12)
    v11.View = React.createElement(
        Button,
        {
            LayoutOrder = 2,
            text = v1.view,
            size = InputSize.Small,
            variant = ButtonVariant.Standard,
            fillBehavior = FillBehavior.Fill,
            onActivated = v7,
            testId = ("%*-view-button"):format(v2),
        }
    )
    v10.Actions = createElement_3(AgentCardActions, nil, v11)
    v8.Card = createElement_2(AgentCard, v9, v10)
    v8.Sheet = React.createElement(
        AgentPlanSheet,
        {
            title = a1.title,
            textContent = a1.textContent,
            isOpen = v3,
            onClose = v5,
            testId = ("%*-sheet"):format(v2),
        }
    )

    return createElement(Fragment, nil, v8)
end