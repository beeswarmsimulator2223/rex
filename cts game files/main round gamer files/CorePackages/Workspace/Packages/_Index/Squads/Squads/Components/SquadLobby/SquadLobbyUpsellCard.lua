-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.Squads.Squads.Components.SquadLobby.SquadLobbyUpsellCard
-- Decompile time: 11.04 ms

local Squads = script:FindFirstAncestor("Squads")
local Parent = Squads.Parent
local FFlagSquadsEnableFoundationTestIds = require(Squads.Flags.FFlagSquadsEnableFoundationTestIds)
local Responsive = require(Parent.Responsive)
local useLocalUserId = require(Parent.RobloxAppHooks).useLocalUserId
local dependencies = require(Squads.dependencies)
local Foundation = dependencies.Foundation
local React = dependencies.React
local NetworkingSquads = dependencies.NetworkingSquads
local NetworkStatus = dependencies.RoduxNetworking.Enum.NetworkStatus
local useEffectOnce = dependencies.Hooks.useEffectOnce
local useDispatch = dependencies.Hooks.useDispatch
local useSelector = dependencies.Hooks.useSelector
local useTokens = Foundation.Hooks.useTokens
local useCurrentSquadSelector = dependencies.Hooks.useCurrentSquadSelector
local useLocalization = dependencies.Hooks.useLocalization
local reinviteToSquad = require(Parent.SquadsCore.Thunks).reinviteToSquad
local EventNames = require(Parent.SquadsCore.EventNames)
local SquadExternalContractContext = require(Parent.SquadsCore.SquadExternalContractProvider).SquadExternalContractContext
local useCurrentSquadId = require(Parent.SquadsCore.Hooks).useCurrentSquadId
local AvatarGroup = Foundation.AvatarGroup
local AvatarGroupType = Foundation.Enums.AvatarGroupType
local InputSize = Foundation.Enums.InputSize
local NoResponseInviteAgainOrAddOthersEnum = require(Squads.Enums.NoResponseInviteAgainOrAddOthersEnum)
local SquadInvitePageNavSourceEnum = require(Squads.Enums.SquadInvitePageNavSourceEnum)

return function(a1)
    -- Line: 46
    -- upvalues: useDispatch (val), useTokens (val), Responsive (val), useLocalUserId (val), useLocalization (val)
    -- upvalues: useCurrentSquadSelector (val), useCurrentSquadId (val), React (val), NetworkingSquads (val)
    -- upvalues: useSelector (val), SquadExternalContractContext (val), Foundation (val)
    -- upvalues: FFlagSquadsEnableFoundationTestIds (val), AvatarGroup (val), InputSize (val), AvatarGroupType (val)
    -- upvalues: useEffectOnce (val), EventNames (val), NoResponseInviteAgainOrAddOthersEnum (val)
    -- upvalues: reinviteToSquad (val), SquadInvitePageNavSourceEnum (val), NetworkStatus (val)
    -- types: a1: table
    local u2 = useDispatch()
    local u4 = useTokens()
    local u10 = Responsive.useBreakpointXOrSmaller(Responsive.Keys.XSmall)
    local u16 = Responsive.useBreakpointYOrSmaller(Responsive.Keys.XSmall)
    local u18 = useLocalUserId()
    local u21 = useLocalization({
        addOthers = "Feature.Squads.Action.AddOthers",
        upsellText = "Feature.Squads.Description.upsellInviteText",
        inviteText = "Feature.Squads.Action.Invite",
        inviteAgain = "Feature.Squads.Action.InviteAgain",
    })
    local v1 = useCurrentSquadSelector()
    local parentChannelId = if not v1 then
        nil
    else
        if not v1.parentChannelId then nil else v1.parentChannelId
    local u28 = useCurrentSquadId()
    local v2 = {u28}
    local u37 = useSelector(
        (React.useCallback(
            function(a1) -- Line: 66; upvalues: NetworkingSquads (upval), u28 (val)
                return NetworkingSquads.ReinviteToSquad.getStatus(
                    a1,
                    {squadId = u28}
                )
            end,
            v2
        ))
    )
    local u41 = React.useContext(SquadExternalContractContext)
    local u45 = u41.useGetConversationFromId(parentChannelId or "")
    local useMemo = React.useMemo
    local v3 = {u4, u21.upsellText}
    local v4 = useMemo(
        function()
            -- Line: 74
            -- upvalues: React (upval), Foundation (upval), u4 (val), u21 (val)
            -- upvalues: FFlagSquadsEnableFoundationTestIds (upval)
            return React.createElement(
                Foundation.Text,
                {
                    LayoutOrder = 1,
                    TextWrapped = true,
                    AutomaticSize = Enum.AutomaticSize.Y,
                    Size = UDim2.fromScale(1, 0),
                    fontStyle = u4.Typography.BodyLarge,
                    Text = u21.upsellText,
                    textStyle = u4.Color.Content.Default,
                    TextXAlignment = Enum.TextXAlignment.Center,
                    testId = if not FFlagSquadsEnableFoundationTestIds then
                        nil
                    else
                        "--social-squad-lobby-upsell-card--label",
                }
            )
        end,
        v3
    )
    local useMemo_2 = React.useMemo
    local v5 = {u45 and u45.participants, u18, u16, u10}
    local v6 = useMemo_2(
        function()
            -- Line: 88
            -- upvalues: u45 (val), u18 (val), u16 (val), u10 (val), React (upval), AvatarGroup (upval)
            -- upvalues: InputSize (upval), AvatarGroupType (upval), u4 (val)
            -- upvalues: FFlagSquadsEnableFoundationTestIds (upval)
            local v1 = {}

            if u45 and u45.participants then
                for i, v in ipairs(u45.participants) do
                    if v ~= u18 then
                        table.insert(v1, v)
                    end
                end
            end

            if not u16 and not u10 then
                return (React.createElement(
                    AvatarGroup,
                    {
                        max = 4,
                        layoutOrder = 0,
                        avatars = v1,
                        size = InputSize.Medium,
                        type = AvatarGroupType.Stacked,
                        imageBackgroundStyle = {
                            Color3 = u4.Color.OverMedia.OverMedia_300.Color3,
                            Transparency = u4.Color.OverMedia.OverMedia_300.Transparency,
                        },
                        imageBorderStyle = {
                            Color = u4.Color.Surface.Surface_0.Color3,
                            Transparency = u4.Color.Surface.Surface_0.Transparency,
                        },
                        testId = if not FFlagSquadsEnableFoundationTestIds then
                            nil
                        else
                            "--social-squad-lobby-upsell-card--facepile",
                    }
                ))
            end

            return nil
        end,
        v5
    )

    useEffectOnce(
        function()
            -- Line: 118
            -- upvalues: u41 (val), EventNames (upval), NoResponseInviteAgainOrAddOthersEnum (upval)
            -- upvalues: parentChannelId (val)
            u41.fireSquadAnalytics(
                EventNames.NoResponseInviteAgainOrAddOthers,
                {
                    actionType = NoResponseInviteAgainOrAddOthersEnum.Impression,
                    button = NoResponseInviteAgainOrAddOthersEnum.InviteAgain,
                    conversationId = parentChannelId,
                }
            )

            u41.fireSquadAnalytics(
                EventNames.NoResponseInviteAgainOrAddOthers,
                {
                    actionType = NoResponseInviteAgainOrAddOthersEnum.Impression,
                    button = NoResponseInviteAgainOrAddOthersEnum.AddOthers,
                    conversationId = parentChannelId,
                }
            )
        end,
        parentChannelId
    )

    local useCallback_2 = React.useCallback
    local v7 = {u41.fireSquadAnalytics, parentChannelId}
    local u96 = useCallback_2(
        function()
            -- Line: 131
            -- upvalues: u2 (val), reinviteToSquad (upval), u28 (val), u41 (val), EventNames (upval)
            -- upvalues: NoResponseInviteAgainOrAddOthersEnum (upval), parentChannelId (val)
            u2(reinviteToSquad(u28, u41.setSquadPrompt))

            u41.fireSquadAnalytics(
                EventNames.NoResponseInviteAgainOrAddOthers,
                {
                    actionType = NoResponseInviteAgainOrAddOthersEnum.Click,
                    button = NoResponseInviteAgainOrAddOthersEnum.InviteAgain,
                    conversationId = parentChannelId,
                }
            )
        end,
        v7
    )
    local useCallback_3 = React.useCallback
    local v8 = {parentChannelId, u41.fireSquadAnalytics, a1.navigateToSquadInviteFriends}
    local u107 = useCallback_3(
        function()
            -- Line: 142
            -- upvalues: u41 (val), EventNames (upval), NoResponseInviteAgainOrAddOthersEnum (upval)
            -- upvalues: parentChannelId (val), SquadInvitePageNavSourceEnum (upval), a1 (val)
            u41.fireSquadAnalytics(
                EventNames.NoResponseInviteAgainOrAddOthers,
                {
                    actionType = NoResponseInviteAgainOrAddOthersEnum.Click,
                    button = NoResponseInviteAgainOrAddOthersEnum.AddOthers,
                    conversationId = parentChannelId,
                }
            )

            u41.fireSquadAnalytics(
                EventNames.SquadInvitePageNavSource,
                {
                    inviteNavSource = SquadInvitePageNavSourceEnum.SquadLobbyUpsellCardClicked,
                    parentChannelId = parentChannelId,
                }
            )

            a1.navigateToSquadInviteFriends()
        end,
        v8
    )
    local useMemo_3 = React.useMemo
    local v9 = {u96, u21.inviteAgain, u37}
    v7 = useMemo_3(
        function()
            -- Line: 161
            -- upvalues: React (upval), Foundation (upval), u37 (val), NetworkStatus (upval), u96 (val), u21 (val)
            -- upvalues: FFlagSquadsEnableFoundationTestIds (upval)
            return React.createElement(
                Foundation.Button,
                {
                    LayoutOrder = 1,
                    fillBehavior = Foundation.Enums.FillBehavior.Fill,
                    isDisabled = u37 == NetworkStatus.Fetching,
                    onActivated = u96,
                    text = u21.inviteAgain,
                    size = Foundation.Enums.InputSize.Medium,
                    variant = Foundation.Enums.ButtonVariant.Standard,
                    testId = if not FFlagSquadsEnableFoundationTestIds then
                        nil
                    else
                        "--social-squad-lobby-upsell-card--invite-again-button",
                }
            )
        end,
        v9
    )
    local useMemo_4 = React.useMemo
    local v10 = {u107, u21.addOthers}
    v8 = useMemo_4(
        function()
            -- Line: 178
            -- upvalues: React (upval), Foundation (upval), u107 (val), u21 (val)
            -- upvalues: FFlagSquadsEnableFoundationTestIds (upval)
            return React.createElement(
                Foundation.Button,
                {
                    LayoutOrder = 2,
                    fillBehavior = Foundation.Enums.FillBehavior.Fill,
                    onActivated = u107,
                    text = u21.addOthers,
                    size = Foundation.Enums.ButtonSize.Medium,
                    variant = Foundation.Enums.ButtonVariant.Standard,
                    testId = if not FFlagSquadsEnableFoundationTestIds then
                        nil
                    else
                        "--social-squad-lobby-upsell-card--add-others-button",
                }
            )
        end,
        v10
    )
    local createElement = React.createElement
    local v11 = {BackgroundTransparency = 1, Size = a1.size, LayoutOrder = a1.layoutOrder}
    local v12 = {}
    local createElement_2 = React.createElement
    local View = Foundation.View
    local v13 = {AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.fromScale(0.5, 0.5)}
    v13.Size = UDim2.new(1, -2 * u4.Stroke.Standard, 1, -2 * u4.Stroke.Standard)
    v13.cornerRadius = UDim.new(0, u4.Radius.Medium)
    v13.padding = u4.Padding.XXLarge
    local v14 = {
        FillDirection = Enum.FillDirection.Vertical,
        HorizontalAlignment = Enum.HorizontalAlignment.Center,
    }
    v14.Padding = UDim.new(0, if u16 then u4.Padding.Medium else if not u10 then u4.Padding.XXLarge else u4.Padding.Medium)
    v14.SortOrder = Enum.SortOrder.LayoutOrder
    v14.VerticalAlignment = Enum.VerticalAlignment.Center
    v13.layout = v14
    v13.stroke = {
        Color = u4.Color.Stroke.Default.Color3,
        Transparency = u4.Color.Stroke.Default.Transparency,
        Thickness = u4.Stroke.Standard,
    }
    v13.testId = if not FFlagSquadsEnableFoundationTestIds then nil else "--social-squad-lobby-upsell-card"
    v12[1] = createElement_2(
        View,
        v13,
        {
            UpsellInformation = React.createElement(
                Foundation.View,
                {LayoutOrder = 1, tag = "size-full-0 gap-medium align-x-center auto-y col"},
                {UpsellFacepile = v6, UpsellLabel = v4}
            ),
            Buttons = React.createElement(
                Foundation.View,
                {
                    LayoutOrder = 2,
                    tag = {
                        ["size-full-0 gap-small align-x-center flex-fill align-y-center auto-y"] = true,
                        col = u10,
                        row = not u10,
                    },
                },
                {InviteAgainButton = v7, AddOthersButton = v8}
            ),
        }
    )

    return createElement("Frame", v11, v12)
end