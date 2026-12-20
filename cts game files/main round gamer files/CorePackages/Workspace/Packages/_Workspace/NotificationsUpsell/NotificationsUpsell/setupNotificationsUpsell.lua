-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.NotificationsUpsell.NotificationsUpsell.setupNotificationsUpsell
-- Decompile time: 7.10 ms

local Parent = script.Parent.Parent
local NotificationModalsManager = require(Parent.NotificationModalsManager)
local NotificationsUpsellModal = require(script.Parent.Components.NotificationsUpsellModal)
local GetGameNameAndDescription = require(Parent.GameDetailRodux).GetGameNameAndDescription
local FFlagLuaAppDefaultHttpRetry = (require(Parent.SharedFlags)).FFlagLuaAppDefaultHttpRetry
local sendEventDeferred = require(Parent.NotificationsCommon).sendEventDeferred
local ModalEventConstants = require(script.Parent.Analytics.ModalEventConstants)
local HttpRequest = require(Parent.HttpRequest)
local u47 = HttpRequest.config({
    requestFunction = HttpRequest.requestFunctions.HttpRbxApi,
    maxRetryCount = if not FFlagLuaAppDefaultHttpRetry then
        nil
    else
        game:DefineFastInt("SetupNotificationsUpsellHttpRetryCount", 4),
})
local u53 = game:DefineFastFlag("NotificationsUpsellDisableBackgroundDismiss", false)

local function openModal(a1)
    -- Line: 22
    -- upvalues: sendEventDeferred (val), ModalEventConstants (val), NotificationModalsManager (val)
    -- upvalues: GetGameNameAndDescription (val), u47 (val), NotificationsUpsellModal (val), u53 (val)
    -- types: a1: string
    local v1
    local v2 = false
    local v3 = nil

    if a1 ~= "0" and a1 ~= "" then
        local v4
        v1, v4 = (GetGameNameAndDescription(u47, a1)):andThen(
            function(a1) -- Line: 36
                return a1 and a1.Name
            end,
            function() -- Line: 38
                return nil
            end
        ):await()
        v2 = v1
        v3 = v4
    end

    v1 = sendEventDeferred
    local ModalContext = ModalEventConstants.ModalContext
    local OptInEventName = ModalEventConstants.OptInEventName
    local v5 = {}
    v5[ModalEventConstants.ActionType] = ModalEventConstants.Opened
    v5[ModalEventConstants.UniverseId] = a1

    v1(ModalContext, OptInEventName, v5)

    NotificationModalsManager.OpenModal(
        "UENUpsell",
        NotificationsUpsellModal,
        {
            CloseCallback = function() -- Line: 23; upvalues: sendEventDeferred (upval), ModalEventConstants (upval), a1 (val)
                game:GetService("ExperienceNotificationService"):InvokeOptInPromptClosed()

                local v1 = sendEventDeferred
                local ModalContext = ModalEventConstants.ModalContext
                local OptInEventName = ModalEventConstants.OptInEventName
                local v2 = {}
                v2[ModalEventConstants.ActionType] = ModalEventConstants.Closed
                v2[ModalEventConstants.UniverseId] = a1

                v1(ModalContext, OptInEventName, v2)
            end,
            Props = {
                CloseModal = function() -- Line: 30; upvalues: NotificationModalsManager (upval)
                    NotificationModalsManager.CloseModal("UENUpsell")
                end,
                ExperienceId = a1,
                ExperienceName = if not v2 then nil else v3,
            },
            DisableBackgroundDismiss = if not u53 then nil else true,
        }
    )
end

return function() -- Line: 59; upvalues: openModal (val)
    (game:GetService("ExperienceNotificationService")).PromptOptInRequested:Connect(function()
        -- Line: 60
        -- upvalues: openModal (upval)
        openModal((tostring(game.GameId)))
    end)
end