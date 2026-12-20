-- Script path: game:GetService("CoreGui").RobloxGui.Modules.Settings.Components.Blocking.BlockingModalContainer
-- Decompile time: 2.88 ms

local CorePackages = game:GetService("CorePackages")
local Modules = game:GetService("CoreGui").RobloxGui.Modules
local React = require(CorePackages.Packages.React)
local useLocalization = require(CorePackages.Workspace.Packages.Localization).Hooks.useLocalization
local BlockingUtility = require(CorePackages.Workspace.Packages.BlockingUtility)
local isNewInGameMenuEnabled = require(Modules.isNewInGameMenuEnabled)
local Toast = require(CorePackages.Packages.UIBlox).App.Dialog.Toast
local ActionModal = require(script.Parent.ActionModal)

return function(a1)
    -- Line: 30
    -- upvalues: BlockingUtility (val), React (val), isNewInGameMenuEnabled (val), Modules (val), useLocalization (val)
    -- upvalues: Toast (val), ActionModal (val)
    -- types: a1: table
    local player = a1.player
    local closeModal = a1.closeModal
    local blockingUtility = a1.blockingUtility

    if not blockingUtility then
        blockingUtility = BlockingUtility
    end

    local analytics = a1.analytics
    local source = a1.source
    local onBlockingSuccess = a1.onBlockingSuccess
    local v1, u16 = React.useState(Vector2.new(1000, 1000))
    local v2, u21 = React.useState(false)
    local v3 = {closeModal, player, analytics, source, onBlockingSuccess}
    local u34 = React.useCallback(
        function()
            -- Line: 42
            -- upvalues: blockingUtility (val), player (val), analytics (val), source (val), onBlockingSuccess (val)
            -- upvalues: closeModal (val), u21 (val)
            if not blockingUtility:BlockPlayerAsync(player) then
                u21(true)
                return
            end

            analytics:action(
                "SettingsHub",
                "blockUser",
                {blockeeUserId = player.UserId, source = source}
            )

            if onBlockingSuccess then
                onBlockingSuccess()
            end

            closeModal()
        end,
        v3
    )
    local v4 = {u34, player, source}
    local v5 = React.useCallback(
        function()
            -- Line: 59
            -- upvalues: u34 (val), source (val), isNewInGameMenuEnabled (upval), Modules (upval), player (val)
            u34()

            local v1 = source or "BlockingModal"

            if isNewInGameMenuEnabled() then
                require(Modules.InGameMenuInit).openReportDialog(player, v1)
                return
            end

            require(Modules.Settings.Pages.ReportAbuseMenuContainerPage):ReportPlayer(player, v1)
        end,
        v4
    )
    v3 = useLocalization({
        bodyKey = "Feature.BlockingModal.Message.BlockConfirmation.FriendsRename",
        cancelTextKey = "Feature.BlockingModal.Action.Cancel",
        blockTextKey = "Feature.BlockingModal.Action.Block",
        blockAndReportTextKey = "Feature.BlockingModal.Action.BlockAndReport",
        blockingFailed = "Feature.Toast.NetworkingError.SomethingIsWrong",
        titleKey = {"Feature.BlockingModal.Heading.BlockUser", DisplayName = player.DisplayName},
    })

    if v2 then
        return React.createElement(
            Toast,
            {
                duration = 3,
                show = v2,
                toastContent = {toastTitle = v3.blockingFailed, onDismissed = closeModal},
            }
        )
    end

    local createElement_2 = React.createElement
    local v6 = {Size = UDim2.new(1, 0, 1, 0), BackgroundTransparency = 1, ZIndex = 2}

    v6[React.Change.AbsoluteSize] = function(a1) -- Line: 100; upvalues: u16 (val)
        u16(a1.AbsoluteSize)
    end

    return createElement_2(
        "Frame",
        v6,
        {
            BlockingModal = React.createElement(
                ActionModal,
                {
                    screenSize = v1,
                    title = v3.titleKey,
                    body = v3.bodyKey,
                    blockText = v3.blockTextKey,
                    blockAndReportText = v3.blockAndReportTextKey,
                    cancelText = v3.cancelTextKey,
                    cancel = closeModal,
                    block = u34,
                    blockAndReport = v5,
                }
            ),
        }
    )
end