-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.Squads.Squads.Components.SquadLobby.SquadLobbyLuckyRecommendationRow
-- Decompile time: 6.83 ms

local HttpService = game:GetService("HttpService")
local Squads = script:FindFirstAncestor("Squads")
local Parent = Squads.Parent
local FFlagSquadsEnableFoundationTestIds = require(Squads.Flags.FFlagSquadsEnableFoundationTestIds)
local dependencies = require(Squads.dependencies)
local React = dependencies.React
local Foundation = dependencies.Foundation
local useEffectOnce = dependencies.Hooks.useEffectOnce
local useLocalization = dependencies.Hooks.useLocalization
local Icon = Foundation.Icon
local Text = Foundation.Text
local View = Foundation.View
local IconSize = Foundation.Enums.IconSize
local useTokens = Foundation.Hooks.useTokens
local useLocalUserId = require(Parent.RobloxAppHooks).useLocalUserId
local SquadExternalContractContext = require(Parent.SquadsCore.SquadExternalContractProvider).SquadExternalContractContext
local useCurrentSquadMembers = require(Parent.SquadsCore.Hooks).useCurrentSquadMembers
local EventNames = require(Parent.SquadsCore.EventNames)
local SquadLobbyLuckyRecommendationModal = require(script.Parent.SquadLobbyLuckyRecommendationModal)

return function(a1)
    -- Line: 32
    -- upvalues: useTokens (val), React (val), useLocalization (val), useLocalUserId (val)
    -- upvalues: SquadExternalContractContext (val), useCurrentSquadMembers (val), useEffectOnce (val), EventNames (val)
    -- upvalues: HttpService (val), View (val), FFlagSquadsEnableFoundationTestIds (val), Text (val), Icon (val)
    -- upvalues: IconSize (val), SquadLobbyLuckyRecommendationModal (val)
    -- types: a1: table
    local v1 = useTokens()
    local v2, u7 = React.useState(false)
    local v3 = useLocalization({
        title = "Feature.Squads.Label.LuckyRecommendationRow",
        body = "Feature.Squads.Description.LuckyRecommendationRow",
    })
    local u15 = tonumber((useLocalUserId())) or 0
    local u19 = React.useContext(SquadExternalContractContext)
    local v4 = useCurrentSquadMembers()
    local u25 = React.useRef(v4)
    u25.current = v4
    local u29 = React.useRef("")

    useEffectOnce(
        function() -- Line: 48; upvalues: u19 (val), EventNames (upval), u15 (val)
            u19.fireSquadAnalytics(
                EventNames.LuckyRecommendationRowImpression,
                {localUserId = u15, clientTimestamp = os.time()}
            )
        end,
        true
    )

    return React.createElement(
        React.Fragment,
        nil,
        {
            Row = React.createElement(
                View,
                {tag = "size-full-0 auto-y padding-x-xlarge"},
                {
                    Card = React.createElement(
                        View,
                        {
                            tag = "row align-y-center gap-medium size-full-0 auto-y stroke-standard stroke-position-inner stroke-default radius-medium bg-surface-0 gui-object-defaults",
                            padding = {
                                left = UDim.new(0, v1.Padding.XLarge),
                                right = UDim.new(0, v1.Padding.Medium),
                                top = UDim.new(0, v1.Padding.Large),
                                bottom = UDim.new(0, v1.Padding.Large),
                            },
                            onActivated = React.useCallback(
                                function()
                                    -- Line: 55
                                    -- upvalues: HttpService (upval), u29 (val), u25 (val), u19 (val)
                                    -- upvalues: EventNames (upval), u15 (val), u7 (val)
                                    local v1 = HttpService:GenerateGUID(false)
                                    u29.current = v1
                                    local current = u25.current

                                    u19.fireSquadAnalytics(
                                        EventNames.LuckyRecommendationInvoked,
                                        {
                                            luckyRecommendationSessionId = v1,
                                            localUserId = u15,
                                            squadMemberCount = if not current then 0 else #current,
                                            clientTimestamp = os.time(),
                                        }
                                    )

                                    u7(true)
                                end,
                                {u15, u19}
                            ),
                            testId = if not FFlagSquadsEnableFoundationTestIds then
                                nil
                            else
                                "--social-squad-lobby-lucky-recommendation-row",
                        },
                        {
                            Content = React.createElement(
                                View,
                                {tag = "col fill gap-xsmall auto-y", LayoutOrder = 1},
                                {
                                    Title = React.createElement(
                                        Text,
                                        {
                                            tag = "size-full-0 auto-y text-title-medium text-no-wrap text-align-x-left text-truncate-end content-emphasis",
                                            LayoutOrder = 1,
                                            Text = v3.title,
                                            testId = if not FFlagSquadsEnableFoundationTestIds then
                                                nil
                                            else
                                                "--social-squad-lobby-lucky-recommendation-row--title",
                                        }
                                    ),
                                    Body = React.createElement(
                                        Text,
                                        {
                                            tag = "size-full-0 auto-y text-body-medium text-no-wrap text-align-x-left text-truncate-end content-default",
                                            LayoutOrder = 2,
                                            Text = v3.body,
                                            testId = if not FFlagSquadsEnableFoundationTestIds then
                                                nil
                                            else
                                                "--social-squad-lobby-lucky-recommendation-row--body",
                                        }
                                    ),
                                }
                            ),
                            Chevron = React.createElement(
                                Icon,
                                {
                                    LayoutOrder = 2,
                                    name = "chevron-large-right",
                                    size = IconSize.Small,
                                }
                            ),
                        }
                    ),
                }
            ),
            Modal = if not v2 then
                nil
            else
                React.createElement(
                    SquadLobbyLuckyRecommendationModal,
                    {
                        onClose = React.useCallback(
                            function() -- Line: 68; upvalues: u7 (val)
                                u7(false)
                            end,
                            {}
                        ),
                        sessionId = u29.current,
                    }
                ),
        }
    )
end