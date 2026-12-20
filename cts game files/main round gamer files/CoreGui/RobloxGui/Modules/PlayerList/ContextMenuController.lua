-- Script path: game:GetService("CoreGui").RobloxGui.Modules.PlayerList.ContextMenuController
-- Decompile time: 12.99 ms

local CorePackages = game:GetService("CorePackages")
local CoreGui = game:GetService("CoreGui")
local Players = game:GetService("Players")
local GuiService = game:GetService("GuiService")
local RbxAnalyticsService = game:GetService("RbxAnalyticsService")
local RobloxGui = CoreGui:WaitForChild("RobloxGui")
local BlockingUtility = require(CorePackages.Workspace.Packages.BlockingUtility)
local RobloxTranslator = require(CorePackages.Workspace.Packages.RobloxTranslator)
local RequestFriendship = require(script.Parent.Thunks.RequestFriendship)
local PlayerList = require(CorePackages.Workspace.Packages.PlayerList)
local PlayerListVisibilityStore = PlayerList.PlayerListVisibilityStore
local PlayerContextualMenuStore = PlayerList.PlayerContextualMenuStore
local builderIcon = PlayerList.builderIcon
local buildMenuHeader = PlayerContextualMenuStore.buildMenuHeader
local LocalPlayer = Players.LocalPlayer
local u57 = builderIcon("person-plus")
local u60 = builderIcon("person-trash-can")
local u63 = builderIcon("circle-slash")
local u66 = builderIcon("speech-bubble-exclamation")
local u69 = builderIcon("magnifying-glass-plus")

local function translate(a1, a2) -- Line: 45; upvalues: RobloxTranslator (val); types: a1: string, a2: string
    local success, err = pcall(function() -- Line: 46; upvalues: RobloxTranslator (upval), a1 (val)
        return RobloxTranslator:FormatByKey(a1)
    end)

    if success and err and err ~= "" then
        return err
    end

    return a2
end

local function getFriendLabelAndIcon(a1) -- Line: 55; upvalues: RobloxTranslator (val), u60 (val), u57 (val)
    if a1 == Enum.FriendStatus.Friend then
        local u2 = "InGame.PlayerDropDown.Unfriend"
        local success, err = pcall(function() -- Line: 46; upvalues: RobloxTranslator (upval), u2 (val)
            return RobloxTranslator:FormatByKey(u2)
        end)

        return if not success then
            "Unfriend"
        else
            if not err then "Unfriend" else if err == "" then "Unfriend" else err, u60
    end

    if a1 == Enum.FriendStatus.FriendRequestSent then
        local u12 = "InGame.PlayerDropDown.CancelRequest"
        local success_2, err_2 = pcall(function() -- Line: 46; upvalues: RobloxTranslator (upval), u12 (val)
            return RobloxTranslator:FormatByKey(u12)
        end)

        return if not success_2 then
            "Cancel request"
        else
            if not err_2 then "Cancel request" else if err_2 == "" then "Cancel request" else err_2, u57
    end

    if a1 == Enum.FriendStatus.FriendRequestReceived then
        local u22 = "InGame.PlayerDropDown.Accept"
        local success_3, err_3 = pcall(function() -- Line: 46; upvalues: RobloxTranslator (upval), u22 (val)
            return RobloxTranslator:FormatByKey(u22)
        end)

        return if not success_3 then
            "Accept request"
        else
            if not err_3 then "Accept request" else if err_3 == "" then "Accept request" else err_3, u57
    end

    local u31 = "InGame.PlayerDropDown.Action.ConnectionRequest"
    local success_4, err_4 = pcall(function() -- Line: 46; upvalues: RobloxTranslator (upval), u31 (val)
        return RobloxTranslator:FormatByKey(u31)
    end)

    return if not success_4 then
        "Friend request"
    else
        if not err_4 then "Friend request" else if err_4 == "" then "Friend request" else err_4, u57
end

local function getFriendTelemetryAction(a1) -- Line: 69
    if a1 == Enum.FriendStatus.Friend then
        return "friend_remove"
    end

    if a1 == Enum.FriendStatus.FriendRequestSent then
        return "friend_cancel"
    end

    if a1 == Enum.FriendStatus.FriendRequestReceived then
        return "friend_accept"
    end

    return "friend_send"
end

local function openReportDialog(a1) -- Line: 80; upvalues: RobloxGui (val); types: a1: userdata
    if require(RobloxGui.Modules.isNewInGameMenuEnabled)() then
        require(RobloxGui.Modules.InGameMenuInit).openReportDialog(a1, "PlayerListReskin")
        return
    end

    require(RobloxGui.Modules.Settings.Pages.ReportAbuseMenuContainerPage):ReportPlayer(a1, "PlayerListReskin")
end

local function assembleMenuItems(a1)
    -- Line: 99
    -- upvalues: getFriendLabelAndIcon (val), RobloxTranslator (val), u60 (val), u69 (val), u63 (val), u66 (val)
    -- types: a1: table
    local v1
    local v2 = {}

    if not a1.isSelf and not a1.isBlocked then
        local v3
        local v4, v5 = getFriendLabelAndIcon(a1.friendStatus)
        v1 = a1.friendStatus == Enum.FriendStatus.Friend
        local v6 = {
            key = "friend",
            onceGroup = "friending",
            label = v4,
            icon = v5,
            onActivated = a1.actions.onFriend,
        }
        local friendStatus = a1.friendStatus
        v6.telemetryAction = if friendStatus ~= Enum.FriendStatus.Friend then
            if friendStatus ~= Enum.FriendStatus.FriendRequestSent then
                if friendStatus ~= Enum.FriendStatus.FriendRequestReceived then
                    "friend_send"
                else
                    "friend_accept"
            else
                "friend_cancel"
        else
            "friend_remove"
        v6.requiresConfirm = if not v1 then nil else true

        if not v1 then
            v3 = nil
        else
            local u35 = "InGame.PlayerDropDown.ConfirmUnfriend"
            local success, err = pcall(function() -- Line: 46; upvalues: RobloxTranslator (upval), u35 (val)
                return RobloxTranslator:FormatByKey(u35)
            end)
            v3 = if not success then
                "Tap to confirm unfriend"
            else
                if not err then
                    "Tap to confirm unfriend"
                else
                    if err == "" then "Tap to confirm unfriend" else err
        end

        v6.confirmLabel = v3
        table.insert(v2, v6)

        if a1.friendStatus == Enum.FriendStatus.FriendRequestReceived then
            v6 = {key = "decline", telemetryAction = "friend_decline", onceGroup = "friending"}
            local u61 = "InGame.PlayerDropDown.Decline"
            local success_2, err_2 = pcall(function() -- Line: 46; upvalues: RobloxTranslator (upval), u61 (val)
                return RobloxTranslator:FormatByKey(u61)
            end)
            v6.label = if not success_2 then
                "Decline"
            else
                if not err_2 then "Decline" else if err_2 == "" then "Decline" else err_2
            v6.icon = u60
            v6.onActivated = a1.actions.onDecline

            table.insert(v2, v6)
        end
    end

    if a1.inspectMenuEnabled then
        v1 = {key = "examine", telemetryAction = "avatar_examine"}
        local u84 = "InGame.PlayerDropDown.Examine"
        local success_3, err_3 = pcall(function() -- Line: 46; upvalues: RobloxTranslator (upval), u84 (val)
            return RobloxTranslator:FormatByKey(u84)
        end)
        v1.label = if not success_3 then
            "Examine avatar"
        else
            if not err_3 then "Examine avatar" else if err_3 == "" then "Examine avatar" else err_3
        v1.icon = u69
        v1.onActivated = a1.actions.onExamine

        table.insert(v2, v1)
    end

    if not a1.isSelf then
        local v7
        v1 = {key = "block"}

        if not a1.isBlocked then
            local u116 = "InGame.PlayerDropDown.Block"
            local success_5, err_5 = pcall(function() -- Line: 46; upvalues: RobloxTranslator (upval), u116 (val)
                return RobloxTranslator:FormatByKey(u116)
            end)
            v7 = if not success_5 then
                "Block"
            else
                if not err_5 then "Block" else if err_5 == "" then "Block" else err_5
        else
            local u109 = "InGame.PlayerDropDown.UnBlock"
            local success_4, err_4 = pcall(function() -- Line: 46; upvalues: RobloxTranslator (upval), u109 (val)
                return RobloxTranslator:FormatByKey(u109)
            end)
            v7 = if not success_4 then
                "Unblock"
            else
                if not err_4 then "Unblock" else if err_4 == "" then "Unblock" else err_4
        end

        v1.label = v7
        v1.icon = u63
        v1.onActivated = a1.actions.onBlock
        v1.telemetryAction = if not a1.isBlocked then "user_block" else "user_unblock"

        table.insert(v2, v1)

        v1 = {key = "report", telemetryAction = "user_report"}
        local u147 = "InGame.PlayerDropDown.Report"
        local success_6, err_6 = pcall(function() -- Line: 46; upvalues: RobloxTranslator (upval), u147 (val)
            return RobloxTranslator:FormatByKey(u147)
        end)
        v1.label = if not success_6 then
            "Report abuse"
        else
            if not err_6 then "Report abuse" else if err_6 == "" then "Report abuse" else err_6
        v1.icon = u66
        v1.onActivated = a1.actions.onReport

        table.insert(v2, v1)
    end

    return v2
end

return {
    buildMenuData = function(a1, a2, a3, a4)
        -- Line: 169
        -- upvalues: LocalPlayer (val), BlockingUtility (val), assembleMenuItems (val), GuiService (val)
        -- upvalues: RbxAnalyticsService (val), RequestFriendship (val), PlayerContextualMenuStore (val)
        -- upvalues: PlayerListVisibilityStore (val), RobloxGui (val), openReportDialog (val), buildMenuHeader (val)
        -- types: a1: userdata, a2: function, a3: boolean?
        local UserId = a1.UserId
        local v1 = false

        if LocalPlayer ~= nil then
            v1 = a1 == LocalPlayer
        end

        local u10 = false
        local Unknown = Enum.FriendStatus.Unknown

        if not v1 then
            pcall(function() -- Line: 181; upvalues: u10 (ref), BlockingUtility (upval), UserId (val)
                u10 = BlockingUtility:IsPlayerBlockedByUserId(UserId)
            end)

            if not u10 then
                if a4 == nil then
                    pcall(function() -- Line: 189; upvalues: Unknown (ref), LocalPlayer (upval), a1 (val)
                        Unknown = LocalPlayer:GetFriendStatus(a1)
                    end)
                else
                    Unknown = a4
                end
            end
        end

        local v2 = assembleMenuItems({
            isSelf = v1,
            isBlocked = u10,
            friendStatus = Unknown,
            inspectMenuEnabled = GuiService:GetInspectMenuEnabled(),
            actions = {
                onFriend = function()
                    -- Line: 203
                    -- upvalues: Unknown (ref), RbxAnalyticsService (upval), LocalPlayer (upval), a1 (val)
                    -- upvalues: RequestFriendship (upval)
                    if Unknown ~= Enum.FriendStatus.Friend
                        and Unknown ~= Enum.FriendStatus.FriendRequestSent then
                        if Unknown == Enum.FriendStatus.FriendRequestReceived then
                            RequestFriendship(a1, true)()
                            return
                        end

                        RequestFriendship(a1)()

                        return
                    end

                    RbxAnalyticsService:TrackEvent("Game", "RevokeFriendship", "PlayerDropDown")
                    LocalPlayer:RevokeFriendship(a1)
                end,
                onDecline = function() -- Line: 213; upvalues: RbxAnalyticsService (upval), LocalPlayer (upval), a1 (val)
                    RbxAnalyticsService:TrackEvent("Game", "DeclineFriendship", "PlayerDropDown")
                    LocalPlayer:RevokeFriendship(a1)
                end,
                onExamine = function()
                    -- Line: 217
                    -- upvalues: a3 (val), PlayerContextualMenuStore (upval), PlayerListVisibilityStore (upval)
                    -- upvalues: GuiService (upval), UserId (val), a2 (val)
                    if a3 then
                        PlayerContextualMenuStore.setSuppressNextDismissRestore(true)
                        PlayerListVisibilityStore.setVisible(false)
                    end

                    GuiService:InspectPlayerFromUserIdWithCtx(UserId, "leaderBoard")
                    a2()
                end,
                onBlock = function()
                    -- Line: 225
                    -- upvalues: a3 (val), u10 (ref), PlayerContextualMenuStore (upval)
                    -- upvalues: PlayerListVisibilityStore (upval), BlockingUtility (upval), a1 (val), RobloxGui (upval)
                    -- upvalues: a2 (val)
                    if a3 and not u10 then
                        PlayerContextualMenuStore.setSuppressNextDismissRestore(true)
                        PlayerListVisibilityStore.setVisible(false)
                    end

                    if not u10 then
                        require(RobloxGui.Modules.Settings.onBlockButtonActivated)(
                            a1,
                            nil,
                            "PlayerListReskin",
                            {}
                        )
                    else
                        coroutine.wrap(function() -- Line: 231; upvalues: BlockingUtility (upval), a1 (upval)
                            BlockingUtility:UnblockPlayerAsync(a1)
                        end)()
                    end

                    a2()
                end,
                onReport = function()
                    -- Line: 240
                    -- upvalues: a3 (val), PlayerContextualMenuStore (upval), PlayerListVisibilityStore (upval)
                    -- upvalues: openReportDialog (upval), a1 (val), a2 (val)
                    if a3 then
                        PlayerContextualMenuStore.setSuppressNextDismissRestore(true)
                        PlayerListVisibilityStore.setVisible(false)
                    end

                    openReportDialog(a1)
                    a2()
                end,
            },
        })

        return {
            player = a1,
            header = buildMenuHeader(a1),
            items = v2,
            telemetry = {isSelf = v1, friendStatus = if not v1 then Unknown.Name else nil},
        }
    end,
    assembleMenuItems = assembleMenuItems,
    getFriendLabelAndIcon = getFriendLabelAndIcon,
}