-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.NotificationsCommon.NotificationsCommon.components.DeeplinkConfirmationModal
-- Decompile time: 8.08 ms

local GuiService = game:GetService("GuiService")
local Parent = script.Parent.Parent
local Parent_2 = Parent.Parent
local React = require(Parent_2.React)
local UIBlox = require(Parent_2.UIBlox)
local ReactRoblox = require(Parent_2.ReactRoblox)
local InteractiveAlert = UIBlox.App.Dialog.Alert.InteractiveAlert
local ButtonType = UIBlox.App.Button.Enum.ButtonType
local u31 = game:DefineFastFlag("EnableToastNotificationsDeeplinkConfirmationModalHeightFix", false)
local RobloxTranslator = require(Parent_2.RobloxTranslator)
local FFlagGameInviteInExpJoinCta3 = (require(Parent_2.SharedFlags)).FFlagGameInviteInExpJoinCta3
local isGameInviteJoinForPioneerEnabled = require(Parent.utils.isGameInviteJoinForPioneerEnabled)

return function(a1)
    -- Line: 25
    -- upvalues: React (val), FFlagGameInviteInExpJoinCta3 (val), isGameInviteJoinForPioneerEnabled (val)
    -- upvalues: RobloxTranslator (val), u31 (val), GuiService (val), ReactRoblox (val), InteractiveAlert (val)
    -- upvalues: ButtonType (val)
    -- types: a1: table
    local v1, u8 = React.useState(Vector2.new(800, 600))
    local v2 = FFlagGameInviteInExpJoinCta3 or isGameInviteJoinForPioneerEnabled
    local v3 = RobloxTranslator:FormatByKey(v2 and a1.titleKey or "Notifications.ToastNotifications.Title.LeavingExperience")
    local v4 = RobloxTranslator:FormatByKey(v2 and a1.bodyKey or "Notifications.ToastNotifications.Label.LeaveExperienceConfirmation")
    local v5 = RobloxTranslator:FormatByKey("InGame.InspectMenu.Action.Cancel")
    local v6 = RobloxTranslator:FormatByKey("InGame.InspectMenu.Action.Confirm")
    local createElement = React.createElement
    local v7 = {
        Active = true,
        BackgroundTransparency = if not a1.backgroundTransparency then 0.5 else a1.backgroundTransparency,
        BackgroundColor3 = Color3.new(0, 0, 0),
        Size = UDim2.new(1, 0, 1, if not u31 then 0 else GuiService.TopbarInset.Height),
    }

    v7[ReactRoblox.Change.AbsoluteSize] = function(a1) -- Line: 52; upvalues: u8 (val)
        u8(a1.AbsoluteSize)
    end

    v7.Position = if not u31 then
        nil
    else
        UDim2.fromOffset(0, -GuiService.TopbarInset.Height)

    return createElement(
        "Frame",
        v7,
        {
            Alert = React.createElement(
                InteractiveAlert,
                {
                    screenSize = v1,
                    title = v3,
                    bodyText = v4,
                    buttonStackInfo = {
                        buttons = {
                            {
                                props = {
                                    onActivated = function() -- Line: 67; upvalues: a1 (val)
                                        a1.closeCallback(false)
                                    end,
                                    text = v5,
                                },
                            },
                            {
                                buttonType = ButtonType.PrimarySystem,
                                props = {
                                    onActivated = function() -- Line: 76; upvalues: a1 (val)
                                        a1.closeCallback(true)
                                    end,
                                    text = v6,
                                },
                            },
                        },
                    },
                }
            ),
        }
    )
end