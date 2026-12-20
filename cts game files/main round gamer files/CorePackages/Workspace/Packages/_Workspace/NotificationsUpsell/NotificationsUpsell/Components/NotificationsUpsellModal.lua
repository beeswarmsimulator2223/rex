-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.NotificationsUpsell.NotificationsUpsell.Components.NotificationsUpsellModal
-- Decompile time: 25.89 ms

local GuiService = game:GetService("GuiService")
local UserInputService = game:GetService("UserInputService")
local Parent = script.Parent.Parent.Parent
local Players = game:GetService("Players")
local FFlagLuaAppDefaultHttpRetry = (require(Parent.SharedFlags)).FFlagLuaAppDefaultHttpRetry
local React = require(Parent.React)
local ReactRoblox = require(Parent.ReactRoblox)
local UIBlox = require(Parent.UIBlox)
local Images = UIBlox.App.ImageSet.Images
local NotificationModalsManager = require(Parent.NotificationModalsManager)
local useState = React.useState
local useCallback = React.useCallback
local useEffect = React.useEffect
local useRef = React.useRef
local useLocalization = require(Parent.Localization).Hooks.useLocalization
local u52 = game:DefineFastFlag("EnableConsoleAutoFocusForUEN1", false)
local InteractiveAlert = UIBlox.App.Dialog.Alert.InteractiveAlert
local ButtonType = UIBlox.App.Button.Enum.ButtonType
local HttpRequest = require(Parent.HttpRequest)
local u78 = HttpRequest.config({
    requestFunction = HttpRequest.requestFunctions.HttpRbxApi,
    maxRetryCount = if not FFlagLuaAppDefaultHttpRetry then
        nil
    else
        game:DefineFastInt("NotificationsUpsellModalHttpRetryCount", 4),
})
local FollowingsPostFollow = require(script.Parent.Parent.Requests.FollowingsPostFollow)
local sendEventDeferred = require(Parent.NotificationsCommon).sendEventDeferred
local ModalEventConstants = require(script.Parent.Parent.Analytics.ModalEventConstants)
local RichTextEscape = require(script.Parent.Parent.Util.RichTextEscape)

return function(a1)
    -- Line: 39
    -- upvalues: useLocalization (val), useCallback (val), sendEventDeferred (val), ModalEventConstants (val)
    -- upvalues: Players (val), FollowingsPostFollow (val), u78 (val), NotificationModalsManager (val), Images (val)
    -- upvalues: useState (val), useRef (val), u52 (val), useEffect (val), UserInputService (val), GuiService (val)
    -- upvalues: React (val), ReactRoblox (val), InteractiveAlert (val), RichTextEscape (val), ButtonType (val)
    local u23
    local u3 = useLocalization({
        Cancel = "CommonUI.Controls.Action.Cancel",
        Yes = "CommonUI.Controls.Action.Yes",
        Heading = "Feature.Notifications.Heading.TurnOnNotifications",
        ReceiveUpdates = "Feature.Notifications.Label.ReceiveActivityUpdates",
        ReceiveUpdatesForExperience = "Feature.Notifications.Label.GetUpdatesFromExperience",
        NotificationsEnabledForExperience = "Feature.Notifications.Response.NotificationsEnabledForExperience",
        NotificationsEnabled = "Feature.Notifications.Response.NotificationsEnabled",
        SomethingWentWrong = "Feature.Call.Error.Description.Generic",
    })
    local v1 = {a1.CloseModal, a1.ExperienceId}
    local v2 = useCallback(
        function() -- Line: 52; upvalues: sendEventDeferred (upval), ModalEventConstants (upval), a1 (val)
            local v1 = sendEventDeferred
            local ModalContext = ModalEventConstants.ModalContext
            local OptInEventName = ModalEventConstants.OptInEventName
            local v2 = {}
            v2[ModalEventConstants.ActionType] = ModalEventConstants.Clicked
            v2[ModalEventConstants.Button] = ModalEventConstants.Cancel
            v2[ModalEventConstants.UniverseId] = a1.ExperienceId

            v1(ModalContext, OptInEventName, v2)
            a1.CloseModal()
        end,
        v1
    )
    local v3 = {a1.CloseModal, a1.ExperienceId, u3}
    local v4 = useCallback(
        function()
            -- Line: 61
            -- upvalues: sendEventDeferred (upval), ModalEventConstants (upval), a1 (val), Players (upval)
            -- upvalues: FollowingsPostFollow (upval), u78 (upval), NotificationModalsManager (upval), Images (upval)
            -- upvalues: u3 (val)
            local v1 = sendEventDeferred
            local ModalContext = ModalEventConstants.ModalContext
            local OptInEventName = ModalEventConstants.OptInEventName
            local v2 = {}
            v2[ModalEventConstants.ActionType] = ModalEventConstants.Clicked
            v2[ModalEventConstants.Button] = ModalEventConstants.Confirm
            v2[ModalEventConstants.UniverseId] = a1.ExperienceId

            v1(ModalContext, OptInEventName, v2)

            local LocalPlayer = Players and Players.LocalPlayer

            if a1.ExperienceId ~= "0" and LocalPlayer then
                local v3 = sendEventDeferred
                local ModalContext_2 = ModalEventConstants.ModalContext
                local OptInEventName_2 = ModalEventConstants.OptInEventName
                local v4 = {}
                v4[ModalEventConstants.ActionType] = ModalEventConstants.BackendRequested
                v4[ModalEventConstants.UniverseId] = a1.ExperienceId

                v3(ModalContext_2, OptInEventName_2, v4)

                ;(FollowingsPostFollow(u78, tostring(LocalPlayer.UserId), (tostring(a1.ExperienceId)))):andThen(
                    function()
                        -- Line: 74
                        -- upvalues: sendEventDeferred (upval), ModalEventConstants (upval), a1 (upval)
                        -- upvalues: NotificationModalsManager (upval), Images (upval), u3 (upval)
                        local v1 = sendEventDeferred
                        local ModalContext = ModalEventConstants.ModalContext
                        local OptInEventName = ModalEventConstants.OptInEventName
                        local v2 = {}
                        v2[ModalEventConstants.ActionType] = ModalEventConstants.BackendSuccess
                        v2[ModalEventConstants.UniverseId] = a1.ExperienceId

                        v1(ModalContext, OptInEventName, v2)

                        local SetUIBloxToast = NotificationModalsManager.SetUIBloxToast
                        local v3 = {iconImage = Images["icons/common/notificationOn"]}
                        local NotificationsEnabled = if not a1.ExperienceName then
                            u3.NotificationsEnabled
                        else
                            u3.NotificationsEnabledForExperience:gsub("{experienceName}", a1.ExperienceName)
                        v3.toastTitle = NotificationsEnabled

                        SetUIBloxToast(v3)
                    end,
                    function()
                        -- Line: 89
                        -- upvalues: sendEventDeferred (upval), ModalEventConstants (upval), a1 (upval)
                        -- upvalues: NotificationModalsManager (upval), Images (upval), u3 (upval)
                        local v1 = sendEventDeferred
                        local ModalContext = ModalEventConstants.ModalContext
                        local OptInEventName = ModalEventConstants.OptInEventName
                        local v2 = {}
                        v2[ModalEventConstants.ActionType] = ModalEventConstants.BackendFailed
                        v2[ModalEventConstants.UniverseId] = a1.ExperienceId

                        v1(ModalContext, OptInEventName, v2)

                        NotificationModalsManager.SetUIBloxToast({
                            iconImage = Images["icons/status/alert"],
                            toastTitle = u3.SomethingWentWrong,
                        })
                    end
                )
            end

            a1.CloseModal()
        end,
        v3
    )
    v1, u23 = useState(Vector2.new(800, 600))
    local v5 = {u23}
    local v6 = useCallback(
        function(a1) -- Line: 111; upvalues: u23 (val)
            u23(a1.AbsoluteSize)
        end,
        v5
    )
    local u31 = useRef(nil)

    if not u52 then
        useEffect(
            function() -- Line: 137; upvalues: UserInputService (upval), u31 (val), GuiService (upval)
                if UserInputService.GamepadEnabled then
                    task.delay(
                        0.3,
                        function() -- Line: 141; upvalues: u31 (upval), GuiService (upval)
                            local current = u31.current
                                and u31.current:FindFirstChild("Buttons", true)
                            local v1 = current and current:FindFirstChild("2")

                            if v1 then
                                GuiService.SelectedCoreObject = v1
                            end
                        end
                    )
                end
            end,
            {}
        )
    else
        useEffect(
            function() -- Line: 117; upvalues: UserInputService (upval), u31 (val), GuiService (upval)
                if not UserInputService.GamepadEnabled then
                    return
                end

                task.delay(
                    0.3,
                    function() -- Line: 124; upvalues: u31 (upval), GuiService (upval)
                        local current = u31.current and u31.current:FindFirstChild("Buttons", true)
                        local v1 = current and current:FindFirstChild("2")

                        if v1 then
                            GuiService.SelectedCoreObject = v1
                        end
                    end
                )

                return function() -- Line: 132; upvalues: GuiService (upval)
                    GuiService.SelectedCoreObject = nil
                end
            end,
            {}
        )
    end

    local createElement = React.createElement
    local v7 = {
        Size = UDim2.new(1, 0, 1, 0),
        BackgroundTransparency = 1,
        ref = u31,
        [ReactRoblox.Change.AbsoluteSize] = v6,
    }
    local v8 = {}
    local createElement_2 = React.createElement
    local v9 = {richText = true, screenSize = v1, title = u3.Heading}
    local ReceiveUpdates = if not a1.ExperienceName then
        u3.ReceiveUpdates
    else
        string.gsub(u3.ReceiveUpdatesForExperience, "{experienceName}", "\n<b>" .. (RichTextEscape(a1.ExperienceName)) .. "</b>")
    v9.bodyText = ReceiveUpdates
    v9.buttonStackInfo = {
        buttons = {
            {isDefaultChild = true, props = {onActivated = v2, text = u3.Cancel}},
            {
                isDefaultChild = false,
                buttonType = ButtonType.PrimarySystem,
                props = {onActivated = v4, text = u3.Yes},
            },
        },
    }
    v8.ConfirmationPrompt = createElement_2(InteractiveAlert, v9)

    return createElement("Frame", v7, v8)
end