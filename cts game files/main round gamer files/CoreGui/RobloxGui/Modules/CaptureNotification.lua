-- Script path: game:GetService("CoreGui").RobloxGui.Modules.CaptureNotification
-- Decompile time: 10.03 ms

local CoreGui = game:GetService("CoreGui")
local CorePackages = game:GetService("CorePackages")
local UserInputService = game:GetService("UserInputService")
local ExternalEventConnection = require(CorePackages.Workspace.Packages.RoactUtils).ExternalEventConnection
local Roact = require(CorePackages.Packages.Roact)
local UIBlox = require(CorePackages.Packages.UIBlox)
local t = require(CorePackages.Packages.t)
local ButtonType = UIBlox.App.Button.Enum.ButtonType
local InteractiveAlert = UIBlox.App.Dialog.Alert.InteractiveAlert
local Toast = UIBlox.App.Dialog.Toast
local Images = UIBlox.App.ImageSet.Images
local RobloxGui = CoreGui:WaitForChild("RobloxGui")
local shouldSaveScreenshotToAlbum = require(RobloxGui.Modules.shouldSaveScreenshotToAlbum)
local RobloxTranslator = require(CorePackages.Workspace.Packages.RobloxTranslator)
local renderWithCoreScriptsStyleProvider = require(RobloxGui.Modules.Common.renderWithCoreScriptsStyleProvider)
local v1 = Roact.PureComponent:extend("CaptureNotification")
v1.validateProps = t.strictInterface({
    forceDismissToast = t.optional(t.table),
    permissionEvent = t.optional(t.instanceOf("BindableEvent")),
})

function v1.init(a1) -- Line: 40; upvalues: Images (val), RobloxTranslator (val), Roact (val), UserInputService (val)
    a1.state = {dismissedPermission = false, notificationType = "None", screenSize = Vector2.new(0, 0)}

    function a1.onScreenSizeChanged(a1_2) -- Line: 48; upvalues: a1 (val)
        if a1.state.screenSize ~= a1_2.AbsoluteSize then
            a1:setState({screenSize = a1_2.AbsoluteSize})
        end
    end

    function a1.getToastContent(a1_2)
        -- Line: 56
        -- upvalues: Images (upval), RobloxTranslator (upval), a1 (val), Roact (upval)
        if a1_2 ~= "Success" and a1_2 ~= "Fail" then
            return Roact.None
        end

        local v1 = a1_2 == "Success"
        local v2 = {}
        local v3 = v1 and Images["icons/status/success"] or Images["icons/status/alert"]
        v2.iconImage = v3
        v2.iconColorStyle = not v1 and {Transparency = 0, Color = Color3.fromRGB(247, 75, 82)} or nil
        v3 = v1 and RobloxTranslator:FormatByKey("InGame.NotificationScript2.Capture.Success.ToastText")
            or RobloxTranslator:FormatByKey("InGame.NotificationScript2.Capture.Fail.ToastText")
        v2.toastTitle = v3

        function v2.onDismissed() -- Line: 68; upvalues: a1 (upval), Roact (upval)
            a1:setState({notificationType = "None", toastContent = Roact.None})

            if a1.props.forceDismissToast and a1.props.forceDismissToast.onDismissed then
                a1.props.forceDismissToast.onDismissed()
            end
        end

        return v2
    end

    function a1.dismissPermissionAlert() -- Line: 83; upvalues: a1 (val)
        a1:setState({
            dismissedPermission = true,
            notificationType = "Fail",
            toastContent = a1.getToastContent("Fail"),
        })
    end

    function a1.screenshotSavedToAlbumCallback(a1_2, a2, a3) -- Line: 91; upvalues: a1 (val)
        local v1 = if not a2 then
            if a1.state.dismissedPermission then
                "Fail"
            else
                if not a3:find("Domain=ALAssetsLibraryErrorDomain") then
                    "Fail"
                else
                    if not a3:find("Data unavailable") then "Fail" else "Permission"
        else
            "Success"
        a1:setState({notificationType = v1, toastContent = a1.getToastContent(v1)})
    end

    function a1.permissionEventCallback() -- Line: 116; upvalues: a1 (val)
        a1:setState({notificationType = "Permission", toastContent = a1.getToastContent("Permission")})
    end

    function a1.getPermissionAlertBodyText()
        -- Line: 123
        -- upvalues: UserInputService (upval), RobloxTranslator (upval)
        if (UserInputService:GetPlatform()) == Enum.Platform.IOS then
            return RobloxTranslator:FormatByKey("InGame.NotificationScript2.Capture.Permission.AlertTextIOS")
        end

        if (UserInputService:GetPlatform()) == Enum.Platform.Android then
            return RobloxTranslator:FormatByKey("InGame.NotificationScript2.Capture.Permission.AlertTextAndroid")
        end

        return RobloxTranslator:FormatByKey("InGame.NotificationScript2.Capture.Permission.AlertText")
    end
end

function v1.renderWithStyle(a1, a2) -- Line: 134; upvalues: renderWithCoreScriptsStyleProvider (val)
    return renderWithCoreScriptsStyleProvider(a2)
end

function v1.render(a1)
    -- Line: 138
    -- upvalues: Roact (val), Toast (val), InteractiveAlert (val), RobloxTranslator (val), ButtonType (val)
    -- upvalues: shouldSaveScreenshotToAlbum (val), ExternalEventConnection (val)
    local notificationType = a1.state.notificationType
    local toastContent = false

    if notificationType == "Success" then
        toastContent = a1.state.toastContent
    end

    local toastContent_2 = false

    if notificationType == "Fail" then
        toastContent_2 = a1.state.toastContent
    end

    local v1 = notificationType == "Permission"
    local v2 = {}
    local createElement = Roact.createElement
    local v3 = {
        AutoLocalize = false,
        DisplayOrder = 9,
        IgnoreGuiInset = true,
        OnTopOfCoreBlur = true,
        ZIndexBehavior = Enum.ZIndexBehavior.Sibling,
    }
    local v4 = {}
    local createElement_2 = Roact.createElement
    local v5 = {BackgroundTransparency = 1, Size = UDim2.new(1, 0, 1, 0)}
    v5[Roact.Change.AbsoluteSize] = a1.onScreenSizeChanged
    local v6 = {
        SuccessToast = toastContent
            and Roact.createElement(
                Toast,
                {
                    duration = 3,
                    show = not a1.props.forceDismissToast,
                    toastContent = a1.state.toastContent,
                }
            ),
        FailToast = toastContent_2
            and Roact.createElement(
                Toast,
                {
                    duration = 3,
                    show = not a1.props.forceDismissToast,
                    toastContent = a1.state.toastContent,
                }
            ),
        PermissionAlertOverlay = v1
            and Roact.createElement(
                "Frame",
                {
                    Active = true,
                    BackgroundTransparency = 0.5,
                    BackgroundColor3 = Color3.new(0, 0, 0),
                    Size = UDim2.new(1, 0, 1, 0),
                },
                {
                    PermissionAlert = Roact.createElement(
                        InteractiveAlert,
                        {
                            title = RobloxTranslator:FormatByKey("InGame.NotificationScript2.Capture.Permission.AlertTitle"),
                            bodyText = a1.getPermissionAlertBodyText(),
                            buttonStackInfo = {
                                buttons = {
                                    {
                                        buttonType = ButtonType.PrimarySystem,
                                        props = {
                                            onActivated = a1.dismissPermissionAlert,
                                            text = RobloxTranslator:FormatByKey("InGame.NotificationScript2.Capture.Permission.AlertButtonText"),
                                        },
                                    },
                                },
                            },
                            position = UDim2.fromScale(0.5, 0.5),
                            screenSize = a1.state.screenSize,
                        }
                    ),
                }
            ),
    }
    local v7 = shouldSaveScreenshotToAlbum()
        and Roact.createElement(
            ExternalEventConnection,
            {
                event = game.ScreenshotSavedToAlbum,
                callback = a1.screenshotSavedToAlbumCallback,
            }
        )
    v6.ScreenshotSavedToAlbumConnection = v7
    local permissionEvent = a1.props.permissionEvent
        and Roact.createElement(
            ExternalEventConnection,
            {
                event = a1.props.permissionEvent.Event,
                callback = a1.permissionEventCallback,
            }
        )
    v6.PermissionEventConnection = permissionEvent
    v4.Content = createElement_2("Frame", v5, v6)
    v2.RobloxCaptureNotificationGui = createElement("ScreenGui", v3, v4)

    return a1:renderWithStyle(v2)
end

function v1.didUpdate(a1, a2) -- Line: 208
    local forceDismissToast = a1.props.forceDismissToast

    if a2.forceDismissToast ~= forceDismissToast then
        local toastContent

        if a1.state.notificationType == "Success" then
            toastContent = a1.state.toastContent
        else
            toastContent = false

            if a1.state.notificationType == "Fail" then
                toastContent = a1.state.toastContent
            end
        end

        if not toastContent and forceDismissToast and forceDismissToast.onDismissed then
            forceDismissToast.onDismissed()
        end
    end
end

return v1