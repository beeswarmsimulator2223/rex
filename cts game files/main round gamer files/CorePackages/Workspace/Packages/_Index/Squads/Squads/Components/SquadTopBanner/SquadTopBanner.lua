-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.Squads.Squads.Components.SquadTopBanner.SquadTopBanner
-- Decompile time: 9.69 ms

local Squads = script:FindFirstAncestor("Squads")
local Parent = Squads.Parent
local getStandardSizeAvatarHeadShotRbxthumb = require(Parent.UserLib).Utils.getStandardSizeAvatarHeadShotRbxthumb
local useLocalUserId = require(Parent.RobloxAppHooks).useLocalUserId
local Cryo = require(Parent.Cryo)
local UserProfiles = require(Parent.UserProfiles)
local HorizontalFacepileGroup = require(Squads.Common.HorizontalFacepileGroup)
local dependencies = require(Squads.dependencies)
local FFlagIntroduceTopBannerPartyStates = require(Squads.Flags.FFlagIntroduceTopBannerPartyStates)
local FFlagSquadsEnableFoundationTestIds = require(Squads.Flags.FFlagSquadsEnableFoundationTestIds)

require(Squads.Enums.SquadActivityEnum)

local Foundation = dependencies.Foundation
local React = dependencies.React
local SharedFlags = dependencies.SharedFlags
local SquadCoordinationUIChangesExperimentation = dependencies.SocialExperiments.SquadCoordinationUIChangesExperimentation
local useLocalization = dependencies.Hooks.useLocalization
local Constants = require(Parent.SquadsCore.Constants)
local SquadExternalContractContext = require(Parent.SquadsCore.SquadExternalContractProvider).SquadExternalContractContext
local useCurrentSquadParentChannelId = require(Parent.SquadsCore.Hooks).useCurrentSquadParentChannelId
local useTokens = Foundation.Hooks.useTokens
local View = Foundation.View
local FFlagDebugAppChatEnableDomLocators = SharedFlags.FFlagDebugAppChatEnableDomLocators

if not FFlagDebugAppChatEnableDomLocators then
    FFlagDebugAppChatEnableDomLocators = SharedFlags.FFlagLuaAppAddTestIdsForArrow
end

local GetFFlagEnableCrossExpVoice = SharedFlags.GetFFlagEnableCrossExpVoice
local useLastActiveParticipant = nil

if GetFFlagEnableCrossExpVoice() then
    useLastActiveParticipant = require(Parent.CrossExperienceVoice).Hooks.useLastActiveParticipant
end

function SquadTopBanner(a1)
    -- Line: 58
    -- upvalues: React (val), SquadCoordinationUIChangesExperimentation (val), FFlagIntroduceTopBannerPartyStates (val)
    -- upvalues: GetFFlagEnableCrossExpVoice (val), useLastActiveParticipant (ref), useTokens (val)
    -- upvalues: useCurrentSquadParentChannelId (val), SquadExternalContractContext (val), useLocalUserId (val)
    -- upvalues: Constants (val), UserProfiles (val), useLocalization (val), Cryo (val)
    -- upvalues: getStandardSizeAvatarHeadShotRbxthumb (val), Foundation (val), FFlagDebugAppChatEnableDomLocators (val)
    -- upvalues: FFlagSquadsEnableFoundationTestIds (val), View (val), HorizontalFacepileGroup (val)
    -- types: a1: table
    local v1
    React.useEffect(
        function() -- Line: 59; upvalues: SquadCoordinationUIChangesExperimentation (upval)
            SquadCoordinationUIChangesExperimentation.logExposure()
        end,
        {}
    )

    local v2 = if not FFlagIntroduceTopBannerPartyStates then
        nil
    else
        if not GetFFlagEnableCrossExpVoice() then nil else useLastActiveParticipant()
    local userId = v2 and v2.userId or nil
    local v3 = useTokens()
    local v4 = if not FFlagIntroduceTopBannerPartyStates then useCurrentSquadParentChannelId() else nil
    local v5 = if not FFlagIntroduceTopBannerPartyStates then
        React.useContext(SquadExternalContractContext)
    else
        nil
    local v6 = not FFlagIntroduceTopBannerPartyStates and v5.useParentChannelTitleSelector(v4 or "")
        or ""
    local u37 = useLocalUserId()
    local u80 = nil
    local useMemo = React.useMemo
    local v7 = {a1.parentChannelParticipants, a1.parentChannelType, u37}
    local v8 = useMemo(
        function() -- Line: 84; upvalues: a1 (val), Constants (upval), u37 (val)
            if a1.parentChannelType == Constants.CONVERSATION_CHANNEL_ONE_TO_ONE_TYPE
                and a1.parentChannelParticipants then
                for i, v in ipairs(a1.parentChannelParticipants) do
                    if v ~= u37 then
                        return v
                    end
                end
            end

            return ""
        end,
        v7
    )
    local v9 = UserProfiles.Hooks.useUserProfilesFetch({
        userIds = not (v8 == "") and {v8} or {},
        query = UserProfiles.Queries.userProfilesCombinedNameByUserIds,
    })

    if v9.data then
        u80 = UserProfiles.Selectors.getCombinedNameFromId(v9.data, v8 or "") or ""
    end

    v7 = not a1.parentChannelType

    if not v7 then
        v7 = false

        if a1.parentChannelType == Constants.CONVERSATION_CHANNEL_ONE_TO_ONE_TYPE then
            v7 = false

            if v8 ~= "" then
                v7 = not u80
            end
        end
    end

    local u97 = v7
    v7 = nil
    local v10 = nil

    if FFlagIntroduceTopBannerPartyStates then
        local u103 = useLocalization({
            waitingForOthers = "Feature.Squads.Label.WaitingForOthers",
            numberInTheParty = "Feature.Squads.Label.PartyCountStatus",
            loading = "Feature.Squads.Label.Loading",
            waitingForCombinedName = "Feature.Squads.Label.WaitingForCombinedName",
        })
        local useMemo_2 = React.useMemo
        v1 = {u97, u103, u80, a1.parentChannelType, a1.squadMemberList}
        v7 = useMemo_2(
            function() -- Line: 125; upvalues: u97 (ref), u103 (val), a1 (val), Constants (upval), u80 (ref)
                if u97 then
                    return u103.loading
                end

                if a1.parentChannelType == Constants.CONVERSATION_CHANNEL_ONE_TO_ONE_TYPE
                    and u80
                    and #a1.squadMemberList < 2 then
                    return u103.waitingForCombinedName:gsub(
                        "{(.-)}",
                        {combinedName = u80}
                    )
                end

                if a1.parentChannelType == Constants.CONVERSATION_CHANNEL_GROUP_TYPE
                    and #a1.squadMemberList < 2 then
                    return u103.waitingForOthers
                end

                return u103.numberInTheParty:gsub(
                    "{(.-)}",
                    {partyCount = tostring(#a1.squadMemberList)}
                )
            end,
            v1
        )
        local useCallback = React.useCallback
        v1 = {a1.squadMemberList}
        local u126 = useCallback(
            function() -- Line: 151; upvalues: u37 (val), a1 (val)
                local v1 = {}

                if u37 ~= "-1" and a1.squadMemberList then
                    for i, v in ipairs(a1.squadMemberList) do
                        if (tostring(v)) ~= u37 then
                            table.insert(v1, (tostring(v)))
                        end
                    end

                    table.insert(v1, u37)

                    return v1
                end

                return v1
            end,
            v1
        )
        local v11 = {u126}
        v10 = React.useMemo(
            function() -- Line: 169; upvalues: u126 (val), Cryo (upval), getStandardSizeAvatarHeadShotRbxthumb (upval)
                return Cryo.List.map(
                    u126(),
                    function(a1) -- Line: 172; upvalues: getStandardSizeAvatarHeadShotRbxthumb (upval)
                        return getStandardSizeAvatarHeadShotRbxthumb(a1)
                    end
                )
            end,
            v11
        )
    end

    local createElement = React.createElement
    local View_2 = Foundation.View
    local v12 = {Size = UDim2.new(1, 0, 1, 0), backgroundStyle = v3.Color.None}
    v12.testId = if not FFlagDebugAppChatEnableDomLocators then nil else Constants.SQUAD_TOP_BANNER_TEST_ID
    v12.layout = {
        FillDirection = Enum.FillDirection.Horizontal,
        HorizontalAlignment = Enum.HorizontalAlignment.Left,
        Padding = UDim.new(0, v3.Gap.Small),
        VerticalAlignment = Enum.VerticalAlignment.Center,
    }
    v1 = {}
    v1.Icon = if FFlagIntroduceTopBannerPartyStates then
        nil
    else
        React.createElement(
            "Frame",
            {BackgroundTransparency = 1, LayoutOrder = 1, Size = UDim2.fromOffset(20, 20)},
            {
                React.createElement(
                    Foundation.Icon,
                    {
                        size = 28,
                        name = "three-people",
                        AnchorPoint = Vector2.new(0.5, 0.5),
                        Position = UDim2.fromScale(0.5, 0.5),
                        style = v3.Color.Extended.Gray.Gray_100,
                        testId = if not FFlagSquadsEnableFoundationTestIds then nil else "--social-squad-top-banner--icon",
                    }
                ),
            }
        )
    v1.HorizontalFacepileGroup = if not FFlagIntroduceTopBannerPartyStates then
        nil
    else
        React.createElement(
            View,
            {tag = "auto-xy", BackgroundTransparency = 1, LayoutOrder = 1},
            {
                React.createElement(
                    HorizontalFacepileGroup,
                    {
                        avatarSize = v3.Size.Size_600,
                        images = v10,
                        testId = if not FFlagSquadsEnableFoundationTestIds then
                            nil
                        else
                            "--social-squad-top-banner--facepile",
                    }
                ),
            }
        )
    v1.Title = React.createElement(
        Foundation.Text,
        {
            LayoutOrder = 2,
            AutomaticSize = Enum.AutomaticSize.XY,
            textStyle = v3.Color.Extended.Gray.Gray_100,
            fontStyle = v3.Typography.TitleMedium,
            backgroundStyle = v3.Color.None,
            Text = if not FFlagIntroduceTopBannerPartyStates then v6 else v7,
            TextTruncate = Enum.TextTruncate.AtEnd,
            TextXAlignment = Enum.TextXAlignment.Left,
            testId = if not FFlagSquadsEnableFoundationTestIds then nil else "--social-squad-top-banner--title",
        },
        {
            UIFlexItem = React.createElement(
                "UIFlexItem",
                {FlexMode = Enum.UIFlexMode.Fill}
            ),
        }
    )
    v1.Avatar = if FFlagIntroduceTopBannerPartyStates or not userId then
        nil
    else
        React.createElement(
            Foundation.Image,
            {
                LayoutOrder = 3,
                Size = UDim2.fromOffset(24, 24),
                backgroundStyle = v3.Color.Extended.Gray.Gray_700,
                cornerRadius = UDim.new(0, v3.Radius.Circle),
                Image = getStandardSizeAvatarHeadShotRbxthumb((tostring(userId))),
                testId = if not FFlagSquadsEnableFoundationTestIds then
                    nil
                else
                    "--social-squad-top-banner--last-active-avatar",
            }
        )

    return (createElement(View_2, v12, v1))
end

return (React.memo(SquadTopBanner))