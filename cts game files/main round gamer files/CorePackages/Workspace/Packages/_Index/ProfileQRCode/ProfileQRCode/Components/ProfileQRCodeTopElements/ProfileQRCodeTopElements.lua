-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.ProfileQRCode.ProfileQRCode.Components.ProfileQRCodeTopElements.ProfileQRCodeTopElements
-- Decompile time: 12.03 ms

local IXPService = game:GetService("IXPService")
local ProfileQRCode = script:FindFirstAncestor("ProfileQRCode")
local Parent = ProfileQRCode.Parent
local Cryo = require(Parent.Cryo)
local React = require(Parent.React)
local RoactAppExperiment = require(Parent.RoactAppExperiment)
local Localization = require(Parent.Localization)
local UIBlox = require(Parent.UIBlox)
local Toast = UIBlox.App.Dialog.Toast
local EventNames = require(ProfileQRCode.Analytics.EventNames)
local ProfileQRCodeTopBar = require(ProfileQRCode.Components.ProfileQRCodeTopBar)
local QRCodeFriendRequestNotification = require(ProfileQRCode.Components.QRCodeFriendRequestNotification)
local FriendAcceptedSnackbar = require(ProfileQRCode.Components.FriendAcceptedSnackbar)
local TextKeys = require(ProfileQRCode.Common.TextKeys)
local useAcceptFriendUrl = require(ProfileQRCode.Networking.useAcceptFriendUrl)
local useAnalytics = require(ProfileQRCode.Analytics.useAnalytics)
local useGetUsersInfoUrl = require(ProfileQRCode.Networking.useGetUsersInfoUrl)
local useLocalization = Localization.Hooks.useLocalization
local useLocalUserId = require(Parent.RobloxAppHooks).useLocalUserId
local FriendsNetworking = require(Parent.FriendsNetworking)
local Images = UIBlox.App.ImageSet.Images
local SignalREvents = require(ProfileQRCode.Common.SignalREvents)
local getFStringProfileQRCodeFriendRequestAlertsExperimentKey = require(ProfileQRCode.Flags.getFStringProfileQRCodeFriendRequestAlertsExperimentKey)
local getFStringProfileQRCodeFriendRequestAlertsLayer = require(ProfileQRCode.Flags.getFStringProfileQRCodeFriendRequestAlertsLayer)
local FFlagQRCodeFriendRequestNotificationV2 = require(ProfileQRCode.Flags.FFlagQRCodeFriendRequestNotificationV2)
local FFlagQRCodeHideBannerForTrustedFriendRequest = require(ProfileQRCode.Flags.FFlagQRCodeHideBannerForTrustedFriendRequest)
local u93 = Images["icons/actions/friends/friendAdd"]

return (RoactAppExperiment.connectUserLayer(
    {getFStringProfileQRCodeFriendRequestAlertsLayer()},
    function(a1, a2)
        -- Line: 258
        -- upvalues: getFStringProfileQRCodeFriendRequestAlertsLayer (val)
        -- upvalues: getFStringProfileQRCodeFriendRequestAlertsExperimentKey (val)
        local v1 = a1[getFStringProfileQRCodeFriendRequestAlertsLayer()] or {}
        return {
            profileQRCodeFriendRequestAlertsEnabled = v1[getFStringProfileQRCodeFriendRequestAlertsExperimentKey()],
        }
    end,
    false
)(function(a1)
    -- Line: 54
    -- upvalues: useLocalization (val), TextKeys (val), useAnalytics (val), React (val)
    -- upvalues: FFlagQRCodeFriendRequestNotificationV2 (val), IXPService (val)
    -- upvalues: getFStringProfileQRCodeFriendRequestAlertsLayer (val), Cryo (val), useLocalUserId (val)
    -- upvalues: useGetUsersInfoUrl (val), useAcceptFriendUrl (val), FFlagQRCodeHideBannerForTrustedFriendRequest (val)
    -- upvalues: SignalREvents (val), FriendsNetworking (val), ProfileQRCodeTopBar (val), Toast (val), u93 (val)
    -- upvalues: QRCodeFriendRequestNotification (val), EventNames (val), FriendAcceptedSnackbar (val)
    -- types: a1: table
    local v1 = useLocalization({friendAdded = TextKeys.FriendAdded})
    local u7 = useAnalytics()
    local profileQRCodeFriendRequestAlertsEnabled = a1.profileQRCodeFriendRequestAlertsEnabled
    local robloxEventReceiver = a1.robloxEventReceiver
    local v2, u14 = React.useState(false)
    local v3 = nil
    local u29 = nil
    local v4 = nil
    local u36 = nil
    local v5 = nil
    local u43 = nil
    local v6 = nil

    if FFlagQRCodeFriendRequestNotificationV2 then
        local v7, v8 = React.useState("")
        v3 = v7
        u29 = v8
        v7, v8 = React.useState(false)
        v4 = v7
        u36 = v8
        v7, v8 = React.useState(false)
        v5 = v7
        u43 = v8
        v6 = React.useCallback(
            function() -- Line: 73; upvalues: u43 (ref), u36 (ref)
                u43(false)
                u36(false)
            end,
            {}
        )
    end

    local u54, u55 = React.useReducer(
        function(a1, a2)
            -- Line: 79
            -- upvalues: IXPService (upval), getFStringProfileQRCodeFriendRequestAlertsLayer (upval), Cryo (upval)
            if a2.type == "addItemToQueue" then
                IXPService:LogUserLayerExposure((getFStringProfileQRCodeFriendRequestAlertsLayer()))
                return Cryo.List.join(
                    a1,
                    {a2.newUserId}
                )
            end

            if a2.type == "removeItemFromQueue" then
                return Cryo.List.removeIndex(a1, 1)
            end

            return a1
        end,
        {}
    )
    local u57 = useLocalUserId()
    local u59 = useGetUsersInfoUrl()
    local u61 = useAcceptFriendUrl()
    local u64 = nil

    if FFlagQRCodeFriendRequestNotificationV2 then
        function u64(a1) -- Line: 98; upvalues: u57 (val)
            local v1 = tostring(a1.UserId1)

            if v1 == u57 then
                v1 = tostring(a1.UserId2)
            end

            return v1
        end
    end

    local function friendshipNotificationReceived(a1)
        -- Line: 107
        -- upvalues: FFlagQRCodeHideBannerForTrustedFriendRequest (upval), SignalREvents (upval)
        -- upvalues: FriendsNetworking (upval), u57 (val), u59 (val), u55 (val)
        -- upvalues: FFlagQRCodeFriendRequestNotificationV2 (upval), u64 (ref), u29 (ref), u43 (ref), u36 (ref)
        if FFlagQRCodeHideBannerForTrustedFriendRequest
            and a1.Type == SignalREvents.FriendshipRequested
            and a1.EventArgs.TrustedFriendSource == "QrCrossAge" then
            return
        end

        if a1.Type == SignalREvents.FriendshipRequested
            and a1.EventArgs.SourceType
                == FriendsNetworking.Enums.FriendshipOriginSourceType.QrCode.rawValue() then
            local u28 = tostring(a1.EventArgs.UserId1)

            if u28 == u57 then
                u28 = tostring(a1.EventArgs.UserId2)
            end

            ;(u59(u28)):andThen(function() -- Line: 130; upvalues: u55 (upval), u28 (ref)
                u55({type = "addItemToQueue", newUserId = u28})
            end)

            return
        end

        if a1.Type == SignalREvents.FriendshipCreated and FFlagQRCodeFriendRequestNotificationV2 then
            local u44 = u64(a1.EventArgs)
            ;(u59(u44)):andThen(function()
                -- Line: 136
                -- upvalues: u29 (upval), u44 (val), u43 (upval), u36 (upval), a1 (val)
                u29(u44)
                u43(true)
                u36(a1.EventArgs.IsTrustedFriend)
            end)
        end
    end

    local v9 = {robloxEventReceiver}

    React.useEffect(
        function()
            -- Line: 144
            -- upvalues: robloxEventReceiver (val), SignalREvents (upval), friendshipNotificationReceived (val)
            robloxEventReceiver:observeEvent(
                SignalREvents.FriendshipNotifications,
                function(a1) -- Line: 145; upvalues: friendshipNotificationReceived (upval)
                    friendshipNotificationReceived(a1)
                end
            )
        end,
        v9
    )

    local createElement = React.createElement
    v9 = {BackgroundTransparency = 1, ZIndex = 3, LayoutOrder = 1}
    local v10 = if not FFlagQRCodeFriendRequestNotificationV2 then
        UDim2.new(1, 0, 0, 56)
    else
        UDim2.new(1, 0, 1, 0)
    v9.Size = v10
    v10 = {
        TopBarWrapper = React.createElement(
            "Frame",
            {BackgroundTransparency = 1, ZIndex = 3, Size = UDim2.new(1, 0, 1, 0)},
            {
                Layout = if FFlagQRCodeFriendRequestNotificationV2 then
                    nil
                else
                    React.createElement(
                        "UIListLayout",
                        {
                            FillDirection = Enum.FillDirection.Vertical,
                            HorizontalAlignment = Enum.HorizontalAlignment.Center,
                            VerticalAlignment = Enum.VerticalAlignment.Top,
                            SortOrder = Enum.SortOrder.LayoutOrder,
                        }
                    ),
                TopBar = React.createElement(
                    ProfileQRCodeTopBar,
                    {
                        layoutOrder = 1,
                        appStorageService = a1.appStorageService,
                        onClose = a1.onClose,
                        openQrCodeScanner = a1.openQrCodeScanner,
                    }
                ),
            }
        ),
    }
    v10.FriendAcceptToastFrame = if not profileQRCodeFriendRequestAlertsEnabled
        or not v2 or FFlagQRCodeFriendRequestNotificationV2 then
        nil
    else
        React.createElement(
            "Frame",
            {BackgroundTransparency = 1, ZIndex = 100, Size = UDim2.new(1, 0, 1, 0)},
            {
                FriendAcceptToast = React.createElement(
                    Toast,
                    {
                        duration = 3,
                        show = true,
                        toastContent = {
                            toastTitle = v1.friendAdded,
                            iconImage = u93,
                            onDismissed = function() -- Line: 191; upvalues: u14 (val)
                                u14(false)
                            end,
                        },
                    }
                ),
            }
        )
    v10.FriendsInviteFrame = if not profileQRCodeFriendRequestAlertsEnabled or not (#u54 > 0) or v2 then
        nil
    else
        React.createElement(
            "Frame",
            {
                BackgroundTransparency = 1,
                ZIndex = 100,
                Position = UDim2.new(0, 0, 0, 24),
                Size = UDim2.new(1, 0, 1, 0),
            },
            {
                Padding = React.createElement(
                    "UIPadding",
                    {PaddingRight = UDim.new(0, 28), PaddingLeft = UDim.new(0, 28)}
                ),
                Layout = React.createElement(
                    "UIListLayout",
                    {
                        FillDirection = Enum.FillDirection.Vertical,
                        HorizontalAlignment = Enum.HorizontalAlignment.Center,
                        VerticalAlignment = Enum.VerticalAlignment.Top,
                        SortOrder = Enum.SortOrder.LayoutOrder,
                    }
                ),
                FriendsInvite = React.createElement(
                    QRCodeFriendRequestNotification,
                    {
                        notificationQueueSize = #u54,
                        onAccept = function(a1)
                            -- Line: 222
                            -- upvalues: u61 (val), u57 (val), u55 (val), FFlagQRCodeFriendRequestNotificationV2 (upval)
                            -- upvalues: u14 (val), u7 (val), EventNames (upval), u54 (val)
                            ((u61(u57, a1)):andThen(function()
                                -- Line: 224
                                -- upvalues: u55 (upval), FFlagQRCodeFriendRequestNotificationV2 (upval), u14 (upval)
                                u55({type = "removeItemFromQueue", newUserId = "0"})

                                if not FFlagQRCodeFriendRequestNotificationV2 then
                                    u14(true)
                                end
                            end)):catch(function() -- Line: 230
                            end)

                            u7.fireEvent(
                                EventNames.QRPageFriendRequestBannerAccepted,
                                {qrCodeBannerQueueSize = #u54}
                            )
                        end,
                        onClose = function() -- Line: 235; upvalues: u55 (val), u7 (val), EventNames (upval), u54 (val)
                            u55({type = "removeItemFromQueue", newUserId = "0"})

                            u7.fireEvent(
                                EventNames.QRPageFriendRequestBannerDismissed,
                                {qrCodeBannerQueueSize = #u54}
                            )
                        end,
                        userId = tostring(u54[1]),
                    }
                ),
            }
        )
    v10.FriendAcceptedSnackbar = if not v5 or not FFlagQRCodeFriendRequestNotificationV2 then
        nil
    else
        React.createElement(
            FriendAcceptedSnackbar,
            {acceptedFriendUserId = v3, newFriendIsTrusted = v4, onDismissed = v6}
        )

    return (createElement("Frame", v9, v10))
end))