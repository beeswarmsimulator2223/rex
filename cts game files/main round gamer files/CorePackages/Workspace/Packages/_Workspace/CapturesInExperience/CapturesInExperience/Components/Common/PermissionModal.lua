-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.CapturesInExperience.CapturesInExperience.Components.Common.PermissionModal
-- Decompile time: 4.00 ms

local Parent_2 = script.Parent.Parent.Parent
local Parent = Parent_2.Parent
local Localization = require(Parent.Localization)
local default = require(Parent.PermissionsProtocol).PermissionsProtocol.default
local React = require(Parent.React)
local RobloxAppHooks = require(Parent.RobloxAppHooks)
local UIBlox = require(Parent.UIBlox)
local useCallback = React.useCallback
local useLocalization = Localization.Hooks.useLocalization
local useScreenSize = RobloxAppHooks.useScreenSize
local useStyle = UIBlox.Core.Style.useStyle
local EventNames = require(Parent_2.Analytics.EventNames)
local useAnalytics = require(Parent_2.Analytics.useAnalytics)
local ButtonType = UIBlox.App.Button.Enum.ButtonType
local InteractiveAlert = UIBlox.App.Dialog.Alert.InteractiveAlert

return function(a1)
    -- Line: 27
    -- upvalues: useScreenSize (val), useStyle (val), useAnalytics (val), useLocalization (val), useCallback (val)
    -- upvalues: default (val), EventNames (val), React (val), InteractiveAlert (val), ButtonType (val)
    -- types: a1: table
    local v1 = useScreenSize()
    local v2 = useStyle()
    local u6 = useAnalytics()
    local v3 = useLocalization({
        alertBody = "Feature.Captures.Description.AllowPhotoAccessInfo",
        alertTitle = "Feature.Captures.Title.AllowPhotoAccessInfo",
        accessDeniedCTA = "Feature.Captures.Action.AllowPhotoAccessDeclined",
        accessAllowedCTA = "Feature.Captures.Action.AllowPhotoAccessAccepted",
    })
    local Theme = v2.Theme

    return React.createElement(
        "Frame",
        {
            Active = true,
            BackgroundColor3 = Theme.Overlay.Color,
            BackgroundTransparency = Theme.Overlay.Transparency,
            Size = UDim2.new(1, 0, 1, 0),
            Visible = a1.visible,
            ZIndex = a1.zIndex,
        },
        {
            Alert = React.createElement(
                InteractiveAlert,
                {
                    isMiddleContentFocusable = false,
                    bodyText = v3.alertBody,
                    buttonStackInfo = {
                        buttons = {
                            {
                                buttonType = ButtonType.Secondary,
                                props = {
                                    onActivated = useCallback(
                                        function() -- Line: 48; upvalues: u6 (val), EventNames (upval), a1 (val)
                                            u6.fireEvent(EventNames.CapturesSavePermissionModalCancelPressed)
                                            a1.closeModal()
                                        end,
                                        {a1.closeModal}
                                    ),
                                    text = v3.accessDeniedCTA,
                                },
                            },
                            {
                                buttonType = ButtonType.PrimarySystem,
                                props = {
                                    onActivated = useCallback(
                                        function()
                                            -- Line: 42
                                            -- upvalues: default (upval), u6 (val), EventNames (upval), a1 (val)
                                            default:requestPermissions({default.Permissions.WRITE_MEDIA_STORAGE})
                                            u6.fireEvent(EventNames.CapturesSavePermissionModalAllowPressed)
                                            a1.closeModal()
                                        end,
                                        {a1.closeModal}
                                    ),
                                    text = v3.accessAllowedCTA,
                                },
                            },
                        },
                    },
                    position = UDim2.fromScale(0.5, 0.5),
                    screenSize = v1,
                    title = v3.alertTitle,
                }
            ),
        }
    )
end