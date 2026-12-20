-- Script path: game:GetService("CoreGui").RobloxGui.Modules.InGameMenu.Components.EducationalPopup
-- Decompile time: 4.40 ms

local GuiService = game:GetService("GuiService")
local CorePackages = game:GetService("CorePackages")
local RbxAnalyticsService = game:GetService("RbxAnalyticsService")
local InGameMenuDependencies = require(CorePackages.Packages.InGameMenuDependencies)
local Roact = InGameMenuDependencies.Roact
local RoactRodux = InGameMenuDependencies.RoactRodux
local t = InGameMenuDependencies.t
local Images = InGameMenuDependencies.UIBlox.App.ImageSet.Images
local Parent = script.Parent.Parent
local withLocalization = require(Parent.Localization.withLocalization)
local CloseNativeClosePrompt = require(Parent.Actions.CloseNativeClosePrompt)
local LeaveGame = require(Parent.Utility.LeaveGame)
local EducationalPopupDialog = require(script.Parent.EducationalPopupDialog)
local SendAnalytics = require(Parent.Utility.SendAnalytics)
local NotificationTypeList = GuiService:GetNotificationTypeList()
local v1 = Roact.PureComponent:extend("EducationalPopup")
v1.validateProps = t.strictInterface({
    screenSize = t.Vector2,
    onDismiss = t.callback,
    onConfirm = t.callback,
    isClosingApp = t.boolean,
})

function v1.init(a1) -- Line: 39; upvalues: SendAnalytics (val), GuiService (val), NotificationTypeList (val)
    function a1.onCancel()
        -- Line: 40
        -- upvalues: SendAnalytics (upval), GuiService (upval), NotificationTypeList (upval)
        SendAnalytics(
            "educational_popup",
            "educational_close_app",
            {}
        )

        GuiService:BroadcastNotification("", NotificationTypeList.NATIVE_EXIT)
    end
end

function v1.render(a1)
    -- Line: 46
    -- upvalues: withLocalization (val), Roact (val), EducationalPopupDialog (val), Images (val)
    return withLocalization({
        title = "CoreScripts.InGameMenu.ExitModal.Title",
        subtitle = "CoreScripts.InGameMenu.ExitModal.Subtitle",
        bodyTextOpenMenu = "CoreScripts.InGameMenu.ExitModal.BodyTextOpenMenu",
        bodyTextClickHome = "CoreScripts.InGameMenu.ExitModal.BodyTextClickHome",
        actionExit = "CoreScripts.InGameMenu.ExitModal.ActionExit",
        actionHome = "CoreScripts.InGameMenu.ExitModal.ActionHome",
    })(function(a1_2) -- Line: 54; upvalues: Roact (upval), EducationalPopupDialog (upval), Images (upval), a1 (val)
        return Roact.createElement(
            EducationalPopupDialog,
            {
                blurBackground = true,
                bodyContents = {
                    {isSystemMenuIcon = true, text = a1_2.bodyTextOpenMenu},
                    {icon = Images["icons/menu/home_off"], text = a1_2.bodyTextClickHome},
                },
                cancelText = a1_2.actionExit,
                confirmText = a1_2.actionHome,
                titleBackgroundImageProps = {
                    image = "rbxasset://textures/ui/LuaApp/graphic/Auth/GridBackground_05202026.jpg",
                    imageHeight = 200,
                    text = "<font face=\"GothamBlack\" size=\"42\">"
                        .. a1_2.title
                            .. "</font><font size=\"4\"><br /></font><br />" .. a1_2.subtitle,
                },
                screenSize = a1.props.screenSize,
                onDismiss = a1.props.onDismiss,
                onCancel = a1.onCancel,
                onConfirm = a1.props.onConfirm,
                visible = a1.props.isClosingApp,
            }
        )
    end)
end

function v1.didUpdate(a1) -- Line: 86; upvalues: GuiService (val)
    GuiService:SetMenuIsOpen(a1.props.isClosingApp, "EducationalPopup")
end

return RoactRodux.UNSTABLE_connect2(
    function(a1, a2) -- Line: 91
        return {isClosingApp = a1.nativeClosePrompt.closingApp, screenSize = a1.screenSize}
    end,
    function(a1)
        -- Line: 96
        -- upvalues: CloseNativeClosePrompt (val), RbxAnalyticsService (val), SendAnalytics (val), LeaveGame (val)
        return {
            onDismiss = function()
                -- Line: 98
                -- upvalues: a1 (val), CloseNativeClosePrompt (upval), RbxAnalyticsService (upval)
                -- upvalues: SendAnalytics (upval)
                a1(CloseNativeClosePrompt())
                RbxAnalyticsService:ReportCounter("EducationalPopup_Dismiss", 1)

                SendAnalytics(
                    "educational_popup",
                    "educational_dismiss_prompt",
                    {}
                )
            end,
            onConfirm = function() -- Line: 103; upvalues: RbxAnalyticsService (upval), SendAnalytics (upval), LeaveGame (upval)
                RbxAnalyticsService:ReportCounter("EducationalPopup_Confirm", 1)

                SendAnalytics(
                    "educational_popup",
                    "educational_confirmed",
                    {}
                )

                LeaveGame()
            end,
        }
    end
)(v1)