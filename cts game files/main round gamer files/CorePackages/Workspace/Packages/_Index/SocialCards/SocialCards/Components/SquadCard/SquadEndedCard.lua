-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.SocialCards.SocialCards.Components.SquadCard.SquadEndedCard
-- Decompile time: 7.22 ms

local Parent = script:FindFirstAncestor("SocialCards").Parent
local Foundation = require(Parent.Foundation)
local React = require(Parent.React)
local SquadExternalContractProvider = require(Parent.SquadsCore.SquadExternalContractProvider)
local SharedFlags = require(Parent.SharedFlags)
local useCurrentSquadId = require(Parent.SquadsCore.Hooks).useCurrentSquadId
local useCurrentSquadParentChannelId = require(Parent.SquadsCore.Hooks).useCurrentSquadParentChannelId
local useDispatch = require(Parent.RoactUtils).Hooks.RoactRodux.useDispatch
local useLocalization = require(Parent.Localization).Hooks.useLocalization
local useNavigation = require(Parent.Navigation).useNavigation
local leaveSquad = require(Parent.SquadsCore.Thunks).leaveSquad
local SquadButtonClickIntentionEnum = require(Parent.Squads.Enums).SquadButtonClickIntentionEnum
local SquadButtonSourceEnum = require(Parent.Squads.Enums).SquadButtonSourceEnum
local EventNames = require(Parent.SquadsCore.EventNames)
local SquadExternalContractContext = SquadExternalContractProvider.SquadExternalContractContext
local SquadPromptType = require(Parent.SquadsCore.Enums).SquadPromptType
local useTokens = Foundation.Hooks.useTokens
local FFlagPartyDevAPIToRespectThirdPartySettingsEnabled = SharedFlags.FFlagPartyDevAPIToRespectThirdPartySettingsEnabled
local useCanAccessParty = require(Parent.Squads.useCanAccessParty)

return function(a1)
    -- Line: 33
    -- upvalues: useDispatch (val), useLocalization (val), useNavigation (val), useTokens (val), useCurrentSquadId (val)
    -- upvalues: useCurrentSquadParentChannelId (val), React (val), SquadExternalContractContext (val)
    -- upvalues: useCanAccessParty (val), FFlagPartyDevAPIToRespectThirdPartySettingsEnabled (val)
    -- upvalues: SquadButtonClickIntentionEnum (val), EventNames (val), SquadButtonSourceEnum (val), Foundation (val)
    -- upvalues: leaveSquad (val), SquadPromptType (val)
    -- types: a1: table
    local u2 = useDispatch()
    local v1 = useLocalization({
        partyEnded = "Feature.Squads.Label.PartyEndedText",
        tapToStartNewParty = "Feature.Squads.Action.TapToStartNewParty",
    })
    local u7 = useNavigation()
    local v2 = useTokens()
    local u11 = useCurrentSquadId()
    local u13 = useCurrentSquadParentChannelId()
    local u17 = React.useContext(SquadExternalContractContext)
    local u20 = u17.useParentChannelHasGroupUp(a1.conversationId)
    local v3 = useCanAccessParty()
    local v4 = u17.useParentChannelHasSquadAccess(a1.conversationId)
    local v5 = v3 and v4
    local u30 = if not FFlagPartyDevAPIToRespectThirdPartySettingsEnabled then
        true
    else
        u17.useIsChatEnabled()
    local useMemo = React.useMemo
    local v6 = {u13, a1.conversationId}
    local u39 = useMemo(
        function() -- Line: 56; upvalues: u13 (val), a1 (val)
            return u13 == a1.conversationId
        end,
        v6
    )
    local v7 = {u39, u20}
    local u47 = React.useMemo(
        function() -- Line: 60; upvalues: u39 (val), SquadButtonClickIntentionEnum (upval), u20 (val)
            if u39 then
                return SquadButtonClickIntentionEnum.View
            end

            if u20 then
                return SquadButtonClickIntentionEnum.Join
            end

            return SquadButtonClickIntentionEnum.Create
        end,
        v7
    )
    local useCallback = React.useCallback
    local v8 = {u47, u11, a1.conversationId, a1.squadLocation, u17.fireSquadAnalytics}
    local u59 = useCallback(
        function()
            -- Line: 72
            -- upvalues: u17 (val), EventNames (upval), a1 (val), SquadButtonSourceEnum (upval), u11 (val), u47 (val)
            u17.fireSquadAnalytics(
                EventNames.EnterSquadButtonPressed,
                {
                    conversationId = a1.conversationId,
                    squadButtonSource = SquadButtonSourceEnum.PartyEndedCard,
                    squadId = u11,
                    squadLocation = a1.squadLocation,
                    userIntention = u47,
                }
            )
        end,
        v8
    )

    return React.createElement(
        Foundation.View,
        {
            AutomaticSize = Enum.AutomaticSize.Y,
            Size = UDim2.fromScale(1, 0),
            backgroundStyle = v2.Color.Shift.Shift_200,
            cornerRadius = UDim.new(0, v2.Radius.Large),
            layout = {
                FillDirection = Enum.FillDirection.Vertical,
                Padding = UDim.new(0, v2.Gap.XSmall),
                SortOrder = Enum.SortOrder.LayoutOrder,
            },
            selection = {Selectable = true},
            onActivated = if not v5 then
                nil
            else
                function()
                    -- Line: 104
                    -- upvalues: u59 (val), u11 (val), a1 (val), u13 (val), u2 (val), leaveSquad (upval)
                    -- upvalues: SquadPromptType (upval), u17 (val), u7 (val)
                    -- upvalues: FFlagPartyDevAPIToRespectThirdPartySettingsEnabled (upval), u30 (val)
                    u59()

                    if u11 and a1.conversationId ~= u13 then
                        local v1 = if not FFlagPartyDevAPIToRespectThirdPartySettingsEnabled then true else u30
                        u2(
                            leaveSquad(
                                SquadPromptType.JoinAnotherSquad,
                                u17.setSquadPrompt,
                                function() -- Line: 112; upvalues: u7 (upval), a1 (upval)
                                    u7.navigate(
                                        "SquadLobby",
                                        {conversationId = a1.conversationId}
                                    )
                                end,
                                u17.squadLocation,
                                v1
                            )
                        )

                        return
                    end

                    u7.navigate(
                        "SquadLobby",
                        {conversationId = a1.conversationId}
                    )
                end,
            padding = {
                bottom = UDim.new(0, v2.Padding.Medium),
                left = UDim.new(0, v2.Padding.Large),
                right = UDim.new(0, v2.Padding.Large),
                top = UDim.new(0, v2.Padding.Medium),
            },
        },
        {
            Title = React.createElement(
                Foundation.Text,
                {
                    LayoutOrder = 1,
                    AutomaticSize = Enum.AutomaticSize.XY,
                    backgroundStyle = v2.Color.None,
                    fontStyle = v2.Typography.TitleMedium,
                    Text = v1.partyEnded,
                    textStyle = v2.Color.Content.Emphasis,
                    TextTruncate = Enum.TextTruncate.AtEnd,
                }
            ),
            Status = if not v5 then
                nil
            else
                React.createElement(
                    Foundation.Text,
                    {
                        LayoutOrder = 2,
                        AutomaticSize = Enum.AutomaticSize.XY,
                        backgroundStyle = v2.Color.None,
                        fontStyle = v2.Typography.LabelSmall,
                        Text = v1.tapToStartNewParty,
                        textStyle = v2.Color.Content.Muted,
                        TextTruncate = Enum.TextTruncate.AtEnd,
                    }
                ),
        }
    )
end