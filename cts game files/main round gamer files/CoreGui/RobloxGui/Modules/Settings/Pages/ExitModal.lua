-- Script path: game:GetService("CoreGui").RobloxGui.Modules.Settings.Pages.ExitModal
-- Decompile time: 15.11 ms

local CoreGui = game:GetService("CoreGui")
local ContextActionService = game:GetService("ContextActionService")
local RobloxGui = CoreGui:WaitForChild("RobloxGui")
local GuiService = game:GetService("GuiService")
local RunService = game:GetService("RunService")
local CorePackages = game:GetService("CorePackages")
local LocalizationService = game:GetService("LocalizationService")
local Players = game:GetService("Players")
local SharedFlags = CorePackages.Workspace.Packages.SharedFlags
local GetFFlagGateEducationalPopupVisibilityViaGUAC = require(SharedFlags).GetFFlagGateEducationalPopupVisibilityViaGUAC
local InExperienceCapabilities = require(CorePackages.Workspace.Packages.InExperienceCapabilities).InExperienceCapabilities
local isSideSheetEnabled = require(CorePackages.Workspace.Packages.InExperienceSideSheetUtils.isSideSheetEnabled)
local FFlagSurvBloxEventTypeEnabled = require(SharedFlags).FFlagSurvBloxEventTypeEnabled
local toggleSideSheet = nil

if isSideSheetEnabled then
    toggleSideSheet = require(CorePackages.Workspace.Packages.InExperienceSideSheet).toggleSideSheet
end

local NotificationTypeList = GuiService:GetNotificationTypeList()
local Roact = require(CorePackages.Packages.Roact)
local LinkingProtocol_2 = require(CorePackages.Workspace.Packages.LinkingProtocol)
local DeepLinkSource = LinkingProtocol_2.Enums.DeepLinkSource
local LinkingProtocol = LinkingProtocol_2.LinkingProtocol
local Localization = require(CorePackages.Workspace.Packages.InExperienceLocales).Localization
local SendAnalytics = require(RobloxGui.Modules.InGameMenu.Utility.SendAnalytics)
local UserLocalStore = require(RobloxGui.Modules.InGameMenu.Utility.UserLocalStore)
local GetDefaultQualityLevel = require(CorePackages.Workspace.Packages.AppCommonLib).GetDefaultQualityLevel
local SurveyEventPublisher = require(CorePackages.Workspace.Packages.OnPlatformSurveys.SurveyEventPublisher)
local WebViewEventType = require(CorePackages.Workspace.Packages.OnPlatformSurveys.WebViewEventType)
local MessageBus = require(CorePackages.Workspace.Packages.MessageBus).MessageBus
local UIBlox = require(CorePackages.Packages.InGameMenuDependencies).UIBlox
local Images = UIBlox.App.ImageSet.Images
local EducationalModal = UIBlox.App.Dialog.Modal.EducationalModal
local renderWithCoreScriptsStyleProvider = require(RobloxGui.Modules.Common.renderWithCoreScriptsStyleProvider)
local u147 = nil
local Constants = require(((RobloxGui.Modules:WaitForChild("InGameMenu")):WaitForChild("Resources")):WaitForChild("Constants"))
local GetFIntEducationalPopupDisplayMaxCount = require(RobloxGui.Modules.Flags.GetFIntEducationalPopupDisplayMaxCount)
u147 = (function()
    -- Line: 81
    -- upvalues: RobloxGui (val), GuiService (val), SendAnalytics (val), RunService (val), GetDefaultQualityLevel (val)
    -- upvalues: NotificationTypeList (val), LinkingProtocol (val), DeepLinkSource (val), u147 (ref)
    -- upvalues: UserLocalStore (val), GetFIntEducationalPopupDisplayMaxCount (val), Localization (val)
    -- upvalues: LocalizationService (val), Roact (val), EducationalModal (val), Images (val), CoreGui (val)
    -- upvalues: FFlagSurvBloxEventTypeEnabled (val), SurveyEventPublisher (val), WebViewEventType (val), Players (val)
    -- upvalues: MessageBus (val), Constants (val), renderWithCoreScriptsStyleProvider (val)
    local u8 = require(RobloxGui.Modules.Settings.SettingsPageFactory):CreateNewPage()

    function u8.LeaveAppFunc(a1)
        -- Line: 85
        -- upvalues: GuiService (upval), SendAnalytics (upval), RunService (upval), GetDefaultQualityLevel (upval)
        -- upvalues: NotificationTypeList (upval)
        GuiService.SelectedCoreObject = nil
        SendAnalytics(
            "educational_popup",
            "educational_close_app",
            {source = if not a1 then "Button" else "Native"}
        )

        RunService.RenderStepped:wait()
        RunService.RenderStepped:wait()

        settings().Rendering.QualityLevel = GetDefaultQualityLevel()
        GuiService:BroadcastNotification("", NotificationTypeList.NATIVE_EXIT)
    end

    function u8.LeaveGameFunc(a1)
        -- Line: 102
        -- upvalues: GuiService (upval), SendAnalytics (upval), LinkingProtocol (upval), DeepLinkSource (upval)
        -- upvalues: RunService (upval), GetDefaultQualityLevel (upval)
        GuiService.SelectedCoreObject = nil
        SendAnalytics(
            "educational_popup",
            "educational_confirmed",
            {source = if not a1 then "Button" else "Gamepad"}
        )

        if not LinkingProtocol.default:isInternalDlicEnabled() then
            LinkingProtocol.default:detectURL("roblox://navigation/home")
        else
            local v1 = LinkingProtocol.default:createInternalDlic("roblox://navigation/home", DeepLinkSource.LuaInternal)
            LinkingProtocol.default:detectDeeplinkIntent(v1)
        end

        RunService.RenderStepped:wait()
        RunService.RenderStepped:wait()
        game:Shutdown()

        settings().Rendering.QualityLevel = GetDefaultQualityLevel()
    end

    function u8.LeaveGameFromHotkey(a1, a2, a3) -- Line: 129; upvalues: u8 (val)
        if a2 == Enum.UserInputState.Begin then
            local v1 = true

            if a3.UserInputType ~= Enum.UserInputType.Gamepad1 then
                v1 = true

                if a3.UserInputType ~= Enum.UserInputType.Gamepad2 then
                    v1 = true

                    if a3.UserInputType ~= Enum.UserInputType.Gamepad3 then
                        v1 = a3.UserInputType == Enum.UserInputType.Gamepad4
                    end
                end
            end

            u8.LeaveGameFunc(v1)
        end
    end

    function u8.DontLeaveFunc(a1) -- Line: 139; upvalues: u147 (upval), u8 (val)
        u147.dismissedFrom = if not a1 then "Button" else "Gamepad"

        if u8.HubRef then
            u8.HubRef:PopMenu(a1, true)
        end
    end

    function u8.DontLeaveFromHotkey(a1, a2, a3) -- Line: 146; upvalues: u8 (val)
        if a2 == Enum.UserInputState.Begin then
            local v1 = true

            if a3.UserInputType ~= Enum.UserInputType.Gamepad1 then
                v1 = true

                if a3.UserInputType ~= Enum.UserInputType.Gamepad2 then
                    v1 = true

                    if a3.UserInputType ~= Enum.UserInputType.Gamepad3 then
                        v1 = a3.UserInputType == Enum.UserInputType.Gamepad4
                    end
                end
            end

            u8.DontLeaveFunc(v1)
        end
    end

    function u8.DontShowAgain() -- Line: 157; upvalues: UserLocalStore (upval)
        local v1 = UserLocalStore.new()
        v1:SetItem("NativeCloseLuaPromptDisplayCount", (tostring((1 / 0))))
        v1:Flush()
    end

    function u8.ShouldShow()
        -- Line: 164
        -- upvalues: UserLocalStore (upval), GetFIntEducationalPopupDisplayMaxCount (upval)
        local v1 = UserLocalStore.new()
        local v2 = tonumber((v1:GetItem("NativeCloseLuaPromptDisplayCount")))

        if GetFIntEducationalPopupDisplayMaxCount() < v2 then
            return false
        end

        v1:SetItem("NativeCloseLuaPromptDisplayCount", (tostring(v2 + 1)))
        v1:Flush()

        return true
    end

    u8.TabHeader = nil
    u8.Page.Name = "ExitModalPage"
    u8.ShouldShowBottomBar = false
    u8.ShouldShowHubBar = false
    u8.IsPageClipped = false
    u8.Page.Size = UDim2.new(1, 0, 0, 1)
    local u33 = Localization.new(LocalizationService.RobloxLocaleId)

    local function ExitModal()
        -- Line: 192
        -- upvalues: u33 (val), LocalizationService (upval), Roact (upval), EducationalModal (upval), Images (upval)
        -- upvalues: CoreGui (upval), u8 (val), FFlagSurvBloxEventTypeEnabled (upval), SurveyEventPublisher (upval)
        -- upvalues: WebViewEventType (upval), Players (upval), MessageBus (upval), Constants (upval)
        -- upvalues: renderWithCoreScriptsStyleProvider (upval)
        u33:SetLocale(LocalizationService.RobloxLocaleId)

        local v1 = {
            title = u33:Format("CoreScripts.InGameMenu.ExitModal.Title"),
            subtitle = u33:Format("CoreScripts.InGameMenu.ExitModal.Subtitle"),
            bodyTextOpenMenu = u33:Format("CoreScripts.InGameMenu.ExitModal.BodyTextOpenMenu"),
            bodyTextClickHome = u33:Format("CoreScripts.InGameMenu.ExitModal.BodyTextClickHome"),
            optionDontShow = u33:Format("CoreScripts.InGameMenu.ExitModal.OptionDontShow"),
            actionExit = u33:Format("CoreScripts.InGameMenu.ExitModal.ActionExit"),
            actionHome = u33:Format("CoreScripts.InGameMenu.ExitModal.ActionHome"),
        }

        return renderWithCoreScriptsStyleProvider({
            Roact.createElement(
                EducationalModal,
                {
                    hasDoNotShow = true,
                    bodyContents = {
                        {isSystemMenuIcon = true, text = v1.bodyTextOpenMenu},
                        {icon = Images["icons/menu/home_off"], text = v1.bodyTextClickHome},
                    },
                    cancelText = v1.actionExit,
                    confirmText = v1.actionHome,
                    doNotShowText = v1.optionDontShow,
                    titleBackgroundImageProps = {
                        image = "rbxasset://textures/ui/LuaApp/graphic/Auth/GridBackground_05202026.jpg",
                        imageHeight = 200,
                        text = "<font face=\"GothamBlack\" size=\"42\">"
                            .. v1.title
                                .. "</font><font size=\"4\"><br /></font><br />" .. v1.subtitle,
                    },
                    screenSize = CoreGui.RobloxGui.AbsoluteSize,
                    onDismiss = function() -- Line: 228; upvalues: u8 (upval)
                        u8.DontLeaveFunc(false)
                    end,
                    onCancel = function(a1) -- Line: 231; upvalues: u8 (upval)
                        if a1 then
                            u8.DontShowAgain()
                        end

                        u8.LeaveAppFunc(false)
                    end,
                    onConfirm = function(a1)
                        -- Line: 237
                        -- upvalues: u8 (upval), FFlagSurvBloxEventTypeEnabled (upval), SurveyEventPublisher (upval)
                        -- upvalues: WebViewEventType (upval), Players (upval), MessageBus (upval), Constants (upval)
                        if a1 then
                            u8.DontShowAgain()
                        end

                        u8.LeaveGameFunc(false)

                        if FFlagSurvBloxEventTypeEnabled then
                            SurveyEventPublisher.publishSurveyEvent(WebViewEventType.LeaveButtonClick)
                            return
                        end

                        local v1 = {chromeSeenCount = tostring(0)}
                        local v2 = tostring(Players.LocalPlayer.UserId)

                        MessageBus.publish(
                            Constants.OnSurveyEventDescriptor,
                            {
                                eventType = Constants.SurveyEventType,
                                userId = v2,
                                customProps = v1,
                            }
                        )
                    end,
                }
            ),
        })
    end

    local u41 = Roact.mount(ExitModal(), u8.Page, "ExitModal")
    local u42 = false

    local function v1() -- Line: 265; upvalues: u42 (ref), u41 (ref), Roact (upval), ExitModal (val)
        if not u42 then
            u42 = true
            task.delay(
                1,
                function() -- Line: 268; upvalues: u42 (upval), u41 (upval), Roact (upval), ExitModal (upval)
                    u42 = false
                    u41 = Roact.update(u41, ExitModal())
                end
            )
        end
    end

    ;(LocalizationService:GetPropertyChangedSignal("RobloxLocaleId")):Connect(v1)
    ;(CoreGui.RobloxGui:GetPropertyChangedSignal("AbsoluteSize")):Connect(v1)

    return u8
end)()

u147.Displayed.Event:connect(function()
    -- Line: 283
    -- upvalues: u147 (ref), GetFFlagGateEducationalPopupVisibilityViaGUAC (val), InExperienceCapabilities (val)
    -- upvalues: ContextActionService (val), isSideSheetEnabled (val), toggleSideSheet (ref)
    if not u147.ShouldShow()
        or GetFFlagGateEducationalPopupVisibilityViaGUAC()
            and not InExperienceCapabilities.canViewEducationalPopup then
        u147.LeaveAppFunc(true)
    end

    u147.dismissedFrom = "Menu"
    ContextActionService:BindCoreAction("LeaveGameAction", u147.LeaveGameFromHotkey, false, Enum.KeyCode.ButtonA)
    ContextActionService:BindCoreAction("DontLeaveAction", u147.DontLeaveFromHotkey, false, Enum.KeyCode.ButtonB)

    if isSideSheetEnabled then
        toggleSideSheet(false)
    end
end)

u147.Hidden.Event:connect(function()
    -- Line: 310
    -- upvalues: u147 (ref), SendAnalytics (val), ContextActionService (val)
    if u147.dismissedFrom then
        SendAnalytics(
            "educational_popup",
            "educational_dismiss_prompt",
            {source = u147.dismissedFrom}
        )

        u147.dismissedFrom = nil
    end

    ContextActionService:UnbindCoreAction("LeaveGameAction")
    ContextActionService:UnbindCoreAction("DontLeaveAction")
end)

return u147