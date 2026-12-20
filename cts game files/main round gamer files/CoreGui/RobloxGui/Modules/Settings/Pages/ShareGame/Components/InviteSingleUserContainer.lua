-- Script path: game:GetService("CoreGui").RobloxGui.Modules.Settings.Pages.ShareGame.Components.InviteSingleUserContainer
-- Decompile time: 14.51 ms

local ContextActionService = game:GetService("ContextActionService")
local CoreGui = game:GetService("CoreGui")
local CorePackages = game:GetService("CorePackages")
local Players = game:GetService("Players")
local HttpRbxApiService = game:GetService("HttpRbxApiService")
local React = require(CorePackages.Packages.React)
local RoactRodux = require(CorePackages.Packages.RoactRodux)
local Modules = CoreGui.RobloxGui.Modules
local renderWithCoreScriptsStyleProvider = require(Modules.Common.renderWithCoreScriptsStyleProvider)
local ShareGame = Modules.Settings.Pages.ShareGame
local COLORS = require(CorePackages.Workspace.Packages.CoreScriptsCommon).Constants.COLORS
local Constants = require(ShareGame.Constants)
local GameInviteEvents = require(CorePackages.Workspace.Packages.GameInvite).GameInviteEvents
local InviteStatus = Constants.InviteStatus
local u62 = require(ShareGame.getTranslator)()
local httpRequest = require(Modules.Common.httpRequest)
local InviteUserIdToPlaceId = require(ShareGame.Thunks.InviteUserIdToPlaceId)
local RetrievalStatus = require(CorePackages.Workspace.Packages.Http).Enum.RetrievalStatus
local InviteUserIdToPlaceIdCustomized = require(ShareGame.Thunks.InviteUserIdToPlaceIdCustomized)
local ThrottleFunctionCall = require(ShareGame.ThrottleFunctionCall)
local SingleUserThumbnail = require(ShareGame.Components.SingleUserThumbnail)
local Signals = require(CorePackages.Packages.Signals)
local SignalsReact = require(CorePackages.Packages.SignalsReact)
local UserProfileStore = require(CorePackages.Workspace.Packages.UserProfiles).Stores.UserProfileStore
local LoadingModal = require(ShareGame.Components.LoadingModal)
local GetFFlagAbuseReportAnalyticsHasLaunchData = require(Modules.Settings.Flags.GetFFlagAbuseReportAnalyticsHasLaunchData)
local GetFFlagEnableNewInviteSendEndpoint = require(Modules.Flags.GetFFlagEnableNewInviteSendEndpoint)
local FFlagFixPromptGameInviteUIMissingDisplayName = require(CorePackages.Workspace.Packages.SharedFlags).FFlagFixPromptGameInviteUIMissingDisplayName
local GetFFlagThrottleInviteSendEndpoint = require(Modules.Flags.GetFFlagThrottleInviteSendEndpoint)
local GetFIntThrottleInviteSendEndpointDelay = require(Modules.Flags.GetFIntThrottleInviteSendEndpointDelay)
local GetFFlagSingleUserInvitePageKeybind = require(Modules.Settings.Flags.GetFFlagSingleUserInvitePageKeybind)
local UIBlox = require(CorePackages.Packages.UIBlox)
local Button = UIBlox.App.Button.Button
local ButtonType = UIBlox.App.Button.Enum.ButtonType
local StyledTextLabel = UIBlox.App.Text.StyledTextLabel
local useStyle = UIBlox.Core.Style.useStyle
local u157 = Color3.fromRGB(41, 41, 41)

local function u158(a1)
    -- Line: 61
    -- upvalues: useStyle (val), React (val), FFlagFixPromptGameInviteUIMissingDisplayName (val), UserProfileStore (val)
    -- upvalues: Signals (val), SignalsReact (val), Constants (val), GameInviteEvents (val), InviteStatus (val)
    -- upvalues: GetFFlagAbuseReportAnalyticsHasLaunchData (val), Players (val)
    -- upvalues: GetFFlagSingleUserInvitePageKeybind (val), ContextActionService (val)
    -- upvalues: GetFFlagThrottleInviteSendEndpoint (val), ThrottleFunctionCall (val)
    -- upvalues: GetFIntThrottleInviteSendEndpointDelay (val), RetrievalStatus (val), LoadingModal (val), u157 (val)
    -- upvalues: StyledTextLabel (val), u62 (val), COLORS (val), SingleUserThumbnail (val), Button (val)
    -- upvalues: ButtonType (val)
    local u25, v1, v2
    local u5 = a1.friends[tostring(a1.inviteUserId)]
    local u9 = u5

    if u9 then
        u9 = a1.invites[u5.id]
    end

    local v3 = useStyle()
    local v4, u16 = React.useState(false)

    if not FFlagFixPromptGameInviteUIMissingDisplayName then
        u25 = nil
    else
        local useMemo = React.useMemo
        v2 = {a1.inviteUserId}
        u25 = useMemo(
            function() -- Line: 71; upvalues: UserProfileStore (upval), a1 (val)
                return (UserProfileStore.get()).fetchNamesByUserIds({(tostring(a1.inviteUserId))})
            end,
            v2
        )
    end

    if not FFlagFixPromptGameInviteUIMissingDisplayName then
        v1 = nil
    else
        local v5 = {u25}
        v1 = React.useMemo(
            function() -- Line: 77; upvalues: Signals (upval), u25 (val)
                return Signals.createComputed(function(a1) -- Line: 78; upvalues: u25 (upval)
                    local v1 = u25(a1)
                    local data = v1 and v1.data and v1.data[1]
                    local names = data and data.names
                    local v2 = ""

                    if names then
                        v2 = names.getCombinedName(a1)

                        if v2 == "" then
                            v2 = names.getUsername(a1)
                        end
                    end

                    local v3 = {name = v2}
                    local v4 = true

                    if v1 ~= nil then
                        v4 = v1.status == "fetching"
                    end

                    v3.isFetching = v4

                    return v3
                end)
            end,
            v5
        )
    end

    v2 = if not FFlagFixPromptGameInviteUIMissingDisplayName then
        nil
    else
        SignalsReact.useSignalState(v1)
    React.useEffect(
        function() -- Line: 102; upvalues: a1 (val), Constants (upval), GameInviteEvents (upval)
            if a1.promptMessage and a1.analytics then
                a1.analytics:sendEvent(Constants.Triggers.DeveloperSingle, GameInviteEvents.CustomTextShown)
            end
        end,
        {}
    )

    local useCallback = React.useCallback
    local v6 = {a1.closePage, a1.onAfterClosePage}
    local u56 = useCallback(
        function() -- Line: 109; upvalues: a1 (val)
            a1.closePage()

            if a1.onAfterClosePage then
                a1.onAfterClosePage()
            end
        end,
        v6
    )
    local v7 = {u56}
    local u62_2 = React.useCallback(
        function() -- Line: 121; upvalues: a1 (val), Constants (upval), GameInviteEvents (upval), u56 (val)
            a1.analytics:sendEvent(Constants.Triggers.DeveloperSingle, GameInviteEvents.CancelInvite)
            u56()
        end,
        v7
    )
    local useCallback_3 = React.useCallback
    local v8 = {
        a1.inviteUser,
        a1.inviteMessageId,
        a1.launchData,
        a1.analytics,
        u16,
        u9,
        u5,
        u56,
    }
    local u110 = useCallback_3(
        function()
            -- Line: 129
            -- upvalues: u16 (val), a1 (val), u9 (val), InviteStatus (upval), Constants (upval)
            -- upvalues: GameInviteEvents (upval), u5 (val), GetFFlagAbuseReportAnalyticsHasLaunchData (upval)
            -- upvalues: Players (upval), u56 (val)
            u16(true)

            local inviteUser = a1.inviteUser
            local analytics = a1.analytics

            if u9 and u9 ~= InviteStatus.Failed then
                return
            end

            local v1 = false

            if a1.launchData ~= nil then
                v1 = a1.launchData ~= ""
            end

            analytics:sendEvent(
                Constants.Triggers.DeveloperSingle,
                GameInviteEvents.SendInvite,
                {
                    recipient = u5.id,
                    isLaunchDataProvided = if not GetFFlagAbuseReportAnalyticsHasLaunchData() then nil else v1,
                }
            )

            local v2 = inviteUser(tostring(u5.id), analytics, a1.inviteMessageId, a1.launchData)
            local v3 = u56

            v2:andThen(
                function(a1)
                    -- Line: 145
                    -- upvalues: u16 (upval), u5 (upval), Players (upval), analytics (val), u56 (upval)
                    u16(false)

                    if not a1 then
                        return
                    end

                    local v1 = {u5.id}

                    if Players.LocalPlayer and a1.conversationId then
                        analytics:onActivatedInviteSent(Players.LocalPlayer.UserId, a1.conversationId, v1)
                    end

                    u56()
                end,
                v3
            )
        end,
        v8
    )

    if GetFFlagSingleUserInvitePageKeybind() then
        local useEffect_2 = React.useEffect
        local v9 = {a1.isVisible, u110, u62_2}

        useEffect_2(
            function() -- Line: 179; upvalues: a1 (val), ContextActionService (upval), u110 (ref), u62_2 (val)
                if not a1.isVisible then
                    return nil
                end

                local v1 = ContextActionService
                local ButtonA = Enum.KeyCode.ButtonA

                v1:BindCoreAction(
                    "ProductPurchaseConfirmButtonBind",
                    function(a1, a2, a3) -- Line: 181; upvalues: u110 (upval)
                        if a2 == Enum.UserInputState.Begin then
                            u110()
                        end
                    end,
                    false,
                    ButtonA
                )

                v1 = ContextActionService
                local ButtonB = Enum.KeyCode.ButtonB

                v1:BindCoreAction(
                    "ProductPurchaseCancelButtonBind",
                    function(a1, a2, a3) -- Line: 186; upvalues: u62_2 (upval)
                        if a2 == Enum.UserInputState.Begin then
                            u62_2()
                        end
                    end,
                    false,
                    ButtonB
                )

                return function() -- Line: 191; upvalues: ContextActionService (upval)
                    ContextActionService:UnbindCoreAction("ProductPurchaseConfirmButtonBind")
                    ContextActionService:UnbindCoreAction("ProductPurchaseCancelButtonBind")
                end
            end,
            v9
        )
    end

    if GetFFlagThrottleInviteSendEndpoint() then
        u110 = React.useCallback(
            ThrottleFunctionCall(GetFIntThrottleInviteSendEndpointDelay(), u110),
            {u110}
        )
    end

    if not u5 then
        if a1.friendsRetrievalStatus == RetrievalStatus.Done
            or a1.friendsRetrievalStatus == RetrievalStatus.Failed then
            u56()
        end

        return
    end

    if FFlagFixPromptGameInviteUIMissingDisplayName and v2.name == "" and v2.isFetching then
        return (React.createElement(LoadingModal))
    end

    local name = if not FFlagFixPromptGameInviteUIMissingDisplayName then
        u5.displayName
    else
        if v2.name == "" then u5.displayName or "" else v2.name
    v8 = u9 and u9 ~= InviteStatus.Failed
    local createElement_2 = React.createElement
    local v10 = {
        BorderSizePixel = 0,
        BackgroundTransparency = 0.1,
        Size = UDim2.new(1, 0, 0, 0),
        AutomaticSize = Enum.AutomaticSize.Y,
        Position = UDim2.new(0.5, 0, 0.5, 0),
        AnchorPoint = Vector2.new(0.5, 0.5),
        BackgroundColor3 = u157,
    }
    local v11 = {
        SizeConstraint = React.createElement(
            "UISizeConstraint",
            {MaxSize = Vector2.new(442, (1 / 0)), MinSize = Vector2.new(0, 0)}
        ),
        Corner = React.createElement(
            "UICorner",
            {CornerRadius = UDim.new(0, 8)}
        ),
        Padding = React.createElement(
            "UIPadding",
            {
                PaddingLeft = UDim.new(0, 24),
                PaddingRight = UDim.new(0, 24),
                PaddingBottom = UDim.new(0, 24),
            }
        ),
        Header = React.createElement(
            StyledTextLabel,
            {
                fontStyle = v3.Font.Header1,
                colorStyle = v3.Theme.TextEmphasis,
                text = u62:FormatByKey(
                    "Feature.SettingsHub.Heading.InviteUser",
                    {DisplayName = name}
                ),
                size = UDim2.new(1, 0, 0, 48),
                textXAlignment = Enum.TextXAlignment.Center,
            }
        ),
        Divider = React.createElement(
            "Frame",
            {
                BorderSizePixel = 0,
                Position = UDim2.new(0, 0, 0, 48),
                Size = UDim2.new(1, 0, 0, 1),
                BackgroundColor3 = COLORS.GRAPHITE,
            }
        ),
    }
    local createElement_8 = React.createElement
    local v12 = {
        BackgroundTransparency = 1,
        Size = UDim2.new(1, 0, 0, 0),
        AutomaticSize = Enum.AutomaticSize.Y,
        Position = UDim2.new(0, 0, 0, 56),
    }
    local v13 = {
        ListLayout = React.createElement(
            "UIListLayout",
            {
                SortOrder = Enum.SortOrder.LayoutOrder,
                FillDirection = Enum.FillDirection.Vertical,
                HorizontalAlignment = Enum.HorizontalAlignment.Center,
                Padding = UDim.new(0, 24),
            }
        ),
        Thumbnail = React.createElement(
            SingleUserThumbnail,
            {
                layoutOrder = 1,
                square = true,
                backgroundTransparency = 1,
                user = u5,
                size = UDim2.new(0, 95, 0, 95),
            }
        ),
    }
    local createElement_11 = React.createElement
    local v14 = {
        layoutOrder = 2,
        fontStyle = v3.Font.Header2,
        colorStyle = v3.Theme.TextEmphasis,
    }
    local promptMessage = a1.promptMessage
        or u62:FormatByKey(
            "Feature.SettingsHub.Label.DefaultInviteMessage",
            {DisplayName = name}
        )
    v14.text = promptMessage
    v14.textXAlignment = Enum.TextXAlignment.Center
    v14.automaticSize = Enum.AutomaticSize.Y
    v14.size = UDim2.new(1, 0, 0, 0)
    v13.TextBody = createElement_11(StyledTextLabel, v14)
    v13.ButtonWrapper = React.createElement(
        "Frame",
        {LayoutOrder = 3, BackgroundTransparency = 1, Size = UDim2.new(1, 0, 0, 48)},
        {
            CancelButton = React.createElement(
                Button,
                {
                    buttonType = ButtonType.Secondary,
                    size = UDim2.new(0.5, -12, 1, 0),
                    text = u62:FormatByKey("Feature.SettingsHub.Action.Cancel"),
                    onActivated = u62_2,
                    isDisabled = v4,
                }
            ),
            InviteButton = React.createElement(
                Button,
                {
                    buttonType = ButtonType.PrimarySystem,
                    size = UDim2.new(0.5, -12, 1, 0),
                    position = UDim2.new(0.5, 12, 0, 0),
                    text = u62:FormatByKey(if not v8 then "Feature.SettingsHub.Action.InviteFriend" else "Feature.SettingsHub.Label.Invited"),
                    onActivated = u110,
                    isLoading = v4,
                    isDisabled = v8,
                }
            ),
        }
    )
    v11.Wrapper = createElement_8("Frame", v12, v13)

    return (createElement_2("Frame", v10, v11))
end

return RoactRodux.connect(
    function(a1) -- Line: 330; upvalues: Players (val)
        local v1 = {friends = a1.Users}
        local LocalPlayer = Players.LocalPlayer
            and a1.Friends.retrievalStatus[tostring(Players.LocalPlayer.UserId)]
        v1.friendsRetrievalStatus = LocalPlayer
        v1.invites = a1.Invites

        return v1
    end,
    function(a1)
        -- Line: 337
        -- upvalues: httpRequest (val), HttpRbxApiService (val), GetFFlagEnableNewInviteSendEndpoint (val)
        -- upvalues: InviteUserIdToPlaceIdCustomized (val), Constants (val), InviteUserIdToPlaceId (val)
        -- types: a1: function
        return {
            inviteUser = function(a1_2, a2, a3, a4)
                -- Line: 339
                -- upvalues: httpRequest (upval), HttpRbxApiService (upval), GetFFlagEnableNewInviteSendEndpoint (upval)
                -- upvalues: a1 (val), InviteUserIdToPlaceIdCustomized (upval), Constants (upval)
                -- upvalues: InviteUserIdToPlaceId (upval)
                -- types: a1_2: string, a3: string?, a4: string?
                local v1 = httpRequest(HttpRbxApiService)
                local v2 = tostring(game.PlaceId)

                if GetFFlagEnableNewInviteSendEndpoint() then
                    return a1(InviteUserIdToPlaceIdCustomized(v1, a1_2, v2, a2, Constants.Triggers.DeveloperSingle, a3, a4))
                end

                return a1(InviteUserIdToPlaceId(v1, a1_2, v2))
            end,
        }
    end
)(function(a1) -- Line: 360; upvalues: renderWithCoreScriptsStyleProvider (val), React (val), u158 (val)
    return renderWithCoreScriptsStyleProvider({SingleUserInvite = React.createElement(u158, a1)})
end)