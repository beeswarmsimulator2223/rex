-- Script path: game:GetService("CoreGui").RobloxGui.Modules.Settings.Pages.LeaveGameUpsell.LeaveGameUpsell
-- Decompile time: 21.55 ms

local CoreGui = game:GetService("CoreGui")
local CorePackages = game:GetService("CorePackages")
local ContextActionService = game:GetService("ContextActionService")
local RobloxGui = CoreGui:WaitForChild("RobloxGui")
local GuiService = game:GetService("GuiService")
local RbxAnalyticsService = game:GetService("RbxAnalyticsService")
local default = require(RobloxGui.Modules.VoiceChat.VoiceChatServiceManager).default
local Constants = require(RobloxGui.Modules.VoiceChat.Constants)
local Roact = require(CorePackages.Packages.Roact)
local React = require(CorePackages.Packages.React)
local UIBlox = require(CorePackages.Packages.UIBlox)
local StyledTextLabel = UIBlox.App.Text.StyledTextLabel
local Button = UIBlox.App.Button.Button
local ButtonStack = UIBlox.App.Button.ButtonStack
local ButtonType = UIBlox.App.Button.Enum.ButtonType
local useStyle = UIBlox.Core.Style.useStyle
local PhoneLegalDisclaimer = require(CorePackages.Workspace.Packages.PhoneUpsell).PhoneLegalDisclaimer
local InExperienceProviderContainer = require(CorePackages.Workspace.Packages.InExperienceContainer).InExperienceProviderContainer
local PostPhoneUpsellDisplayed = require(CorePackages.Workspace.Packages.PhoneUpsell).Http.Requests.PostPhoneUpsellDisplayed
local PhoneUpsellController = require(CorePackages.Workspace.Packages.PhoneUpsell).PhoneUpsellController
local Constants_2 = require(CorePackages.Workspace.Packages.PhoneUpsell).Constants
local RoactNetworking = require(CorePackages.Workspace.Packages.RoactServiceTags).RoactNetworking
local useAppPolicy = require(CorePackages.Workspace.Packages.UniversalAppPolicy).useAppPolicy
local useLocalization = require(CorePackages.Workspace.Packages.Localization).Hooks.useLocalization
local useRoactService = require(CorePackages.Workspace.Packages.RobloxAppHooks).useRoactService
local useInputType = require(CorePackages.Workspace.Packages.RoactUtils).Hooks.useInputType
local InputTypeConstants = require(CorePackages.Workspace.Packages.InputType).InputTypeConstants
local useEventConnection = (require(CorePackages.Packages.ReactUtils)).useEventConnection
local getPlatformTarget = require(CorePackages.Workspace.Packages.Analytics).getPlatformTarget
local EventStreamConstants = require(CorePackages.Workspace.Packages.AuthAnalytics).EventStreamConstants
local leaveGame = require(RobloxGui.Modules.Settings.leaveGame)
local GetFFlagDisablePVUpsellDataConsent = (require(CorePackages.Workspace.Packages.SharedFlags)).GetFFlagDisablePVUpsellDataConsent
local EngineFeature = game:GetEngineFeature("RbxAnalyticsServiceExposePlaySessionId")
local GetFFlagAddMorePhoneUpsellEvents = require(CorePackages.Workspace.Packages.SharedFlags).GetFFlagAddMorePhoneUpsellEvents

;(RobloxGui:WaitForChild("Modules")):WaitForChild("TenFootInterface")

local Constants_3 = require(((RobloxGui.Modules:WaitForChild("InGameMenu")):WaitForChild("Resources")):WaitForChild("Constants"))
local v1 = (function()
    -- Line: 65
    -- upvalues: RobloxGui (val), EngineFeature (val), RbxAnalyticsService (val), Constants_3 (val), useStyle (val)
    -- upvalues: useLocalization (val), Constants (val), useAppPolicy (val), React (val), StyledTextLabel (val)
    -- upvalues: Button (val), ButtonType (val), GetFFlagAddMorePhoneUpsellEvents (val), getPlatformTarget (val)
    -- upvalues: EventStreamConstants (val), PhoneUpsellController (val), default (val)
    -- upvalues: GetFFlagDisablePVUpsellDataConsent (val), PhoneLegalDisclaimer (val), Constants_2 (val)
    -- upvalues: useRoactService (val), RoactNetworking (val), useInputType (val), InputTypeConstants (val)
    -- upvalues: GuiService (val), ContextActionService (val), PostPhoneUpsellDisplayed (val), useEventConnection (val)
    -- upvalues: ButtonStack (val), leaveGame (val), InExperienceProviderContainer (val), Roact (val)
    local u8 = require(RobloxGui.Modules.Settings.SettingsPageFactory):CreateNewPage()
    u8.playsessionid = ""

    if EngineFeature then
        u8.playsessionid = RbxAnalyticsService:GetPlaySessionId()
    end

    function u8.DontLeaveFunc(a1) -- Line: 74; upvalues: u8 (val), RbxAnalyticsService (upval), Constants_3 (upval)
        if u8.HubRef then
            u8.HubRef:PopMenu(a1, true)
        end

        RbxAnalyticsService:SetRBXEventStream(
            Constants_3.AnalyticsTargetName,
            Constants_3.AnalyticsInGameMenuName,
            Constants_3.AnalyticsLeaveGameName,
            {
                confirmed = Constants_3.AnalyticsCancelledName,
                universeid = tostring(game.GameId),
                source = Constants_3.AnalyticsLeaveGameSource,
                playsessionid = u8.playsessionid,
            }
        )
    end

    function u8.DontLeaveFromHotkey(a1, a2, a3) -- Line: 91; upvalues: u8 (val)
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

    function u8.DontLeaveFromButton(a1) -- Line: 101; upvalues: u8 (val)
        u8.DontLeaveFunc(a1)
    end

    u8.TabHeader = nil
    u8.Page.Name = "LeaveGameUpsellPage"
    u8.ShouldShowBottomBar = false
    u8.ShouldShowHubBar = false
    u8.DisableTopPadding = true

    function u8.UpsellComponent(a1)
        -- Line: 114
        -- upvalues: u8 (val), useStyle (upval), useLocalization (upval), Constants (upval), useAppPolicy (upval)
        -- upvalues: React (upval), StyledTextLabel (upval), Button (upval), ButtonType (upval)
        -- upvalues: GetFFlagAddMorePhoneUpsellEvents (upval), RbxAnalyticsService (upval), getPlatformTarget (upval)
        -- upvalues: EventStreamConstants (upval), PhoneUpsellController (upval), default (upval)
        -- upvalues: GetFFlagDisablePVUpsellDataConsent (upval), PhoneLegalDisclaimer (upval), Constants_2 (upval)
        local v1
        local upsellType = u8.upsellType
        local v2 = useStyle()
        local v3 = useLocalization({
            voiceConsent = "Feature.VerificationUpsell.Description.VoiceLegalConsent2",
            voiceDisclaimer = "Feature.VerificationUpsell.Description.VoiceLegalDisclaimer2",
            button = "Feature.VerificationUpsell.Action.AddPhoneNumber",
            termsOfUse = "Feature.VerificationUpsell.Action.SMSTerms",
            privacyPolicy = "Feature.VerificationUpsell.Action.Privacy",
            headerKey = if upsellType ~= Constants.PHONE_UPSELL_VALUE_PROP.VoiceChat then
                "Feature.VerificationUpsell.Heading.DontLoseAccess"
            else
                "Feature.VerificationUpsell.Heading.UnlockVoiceChat",
            bodyKey = if upsellType ~= Constants.PHONE_UPSELL_VALUE_PROP.VoiceChat then
                "Feature.VerificationUpsell.Description.RecoverAccountEasily"
            else
                "Feature.VerificationUpsell.Description.UnlockVoiceChatBody",
        })
        v3.voiceDisclaimer = v3.voiceDisclaimer:gsub("{buttonText}", v3.button)
        local v4 = useAppPolicy(function(a1) -- Line: 131; upvalues: upsellType (val), Constants (upval)
            local v1 = false

            if upsellType == Constants.PHONE_UPSELL_VALUE_PROP.VoiceChat then
                v1 = a1.RequireExplicitVoiceConsent()
            end

            return v1
        end)
        local u38, u39 = React.useState(false)
        local createElement = React.createElement
        local v5 = {
            BackgroundTransparency = 1,
            Size = UDim2.new(1, 0, 0, 0),
            AutomaticSize = Enum.AutomaticSize.Y,
            LayoutOrder = a1.LayoutOrder,
        }
        local v6 = {
            ListLayout = React.createElement(
                "UIListLayout",
                {
                    FillDirection = Enum.FillDirection.Vertical,
                    SortOrder = Enum.SortOrder.LayoutOrder,
                    Padding = UDim.new(0, 12),
                }
            ),
        }
        v6.Header = React.createElement(
            StyledTextLabel,
            {
                layoutOrder = 1,
                text = v3.headerKey,
                fontStyle = v2.Font.Header2,
                colorStyle = v2.Theme.TextEmphasis,
            }
        )
        v6.Body = React.createElement(
            StyledTextLabel,
            {
                textWrapped = true,
                lineHeight = 1.1,
                layoutOrder = 2,
                text = v3.bodyKey,
                size = UDim2.new(1, 0, 0, 0),
                automaticSize = Enum.AutomaticSize.Y,
                fontStyle = v2.Font.Body,
                colorStyle = v2.Theme.TextDefault,
            }
        )
        local createElement_5 = React.createElement
        local v7 = {
            layoutOrder = 3,
            buttonType = ButtonType.Secondary,
            size = UDim2.new(1, 0, 0, v2.Tokens.Size.Size_1200),
            text = v3.button,
            onActivated = function()
                -- Line: 169
                -- upvalues: u8 (upval), GetFFlagAddMorePhoneUpsellEvents (upval), RbxAnalyticsService (upval)
                -- upvalues: getPlatformTarget (upval), a1 (val), EventStreamConstants (upval)
                -- upvalues: PhoneUpsellController (upval), default (upval), upsellType (val), Constants (upval)
                u8.HubRef:SetVisibility(false, true)

                if GetFFlagAddMorePhoneUpsellEvents() then
                    RbxAnalyticsService:SendEventDeferred(
                        getPlatformTarget(),
                        "verificationUpsell",
                        "modalAction",
                        {
                            origin = a1.origin,
                            btn = EventStreamConstants.Button.Continue,
                            section = a1.section,
                        }
                    )
                end

                PhoneUpsellController.openPhoneUpsell({
                    eventContext = "verificationUpsell",
                    origin = a1.origin,
                    onSuccessBeforeToast = function() -- Line: 181; upvalues: default (upval), a1 (upval), u8 (upval)
                        default:DisablePhoneVerificationUpsell()
                        a1.onUpsellComplete()
                        u8.HubRef:SetVisibility(true, false)
                        u8.HubRef:SwitchToPage(u8.HubRef.LeaveGameUpsellPage, true)
                    end,
                    onSuccess = function()
                        -- Line: 187
                        -- upvalues: upsellType (upval), Constants (upval), default (upval), a1 (upval)
                        if upsellType == Constants.PHONE_UPSELL_VALUE_PROP.VoiceChat then
                            default:EnableVoice()
                            a1.setVoiceEnabled(true)
                        end
                    end,
                })
            end,
            isDisabled = v4 and not u38,
        }
        v6.Button = createElement_5(Button, v7)

        if GetFFlagDisablePVUpsellDataConsent() then
            v1 = nil
        else
            local createElement_6 = React.createElement
            v7 = {showLegalButtons = true, LayoutOrder = 4}
            local voiceConsent = if not v4 then v3.voiceDisclaimer else v3.voiceConsent
            v7.legalText = voiceConsent
            v7.termsOfUse = v3.termsOfUse
            v7.privacyPolicy = v3.privacyPolicy
            v7.showLegalText = upsellType == Constants.PHONE_UPSELL_VALUE_PROP.VoiceChat
            v7.showLegalTextCheckbox = v4
            v7.legalTextChecked = u38

            function v7.setLegalTextChecked() -- Line: 208; upvalues: u39 (val), u38 (val)
                u39(not u38)
            end

            function v7.onTermsOfUseClick()
                -- Line: 211
                -- upvalues: GetFFlagAddMorePhoneUpsellEvents (upval), RbxAnalyticsService (upval)
                -- upvalues: getPlatformTarget (upval), a1 (val), Constants_2 (upval)
                if GetFFlagAddMorePhoneUpsellEvents() then
                    RbxAnalyticsService:SendEventDeferred(
                        getPlatformTarget(),
                        "verificationUpsell",
                        "modalAction",
                        {
                            field = "termsOfService",
                            origin = a1.origin,
                            section = a1.section,
                        }
                    )
                end

                a1.showWebpage(Constants_2.TERMS_OF_SERVICE_URL)
            end

            function v7.onPrivacyPolicyClick()
                -- Line: 222
                -- upvalues: GetFFlagAddMorePhoneUpsellEvents (upval), RbxAnalyticsService (upval)
                -- upvalues: getPlatformTarget (upval), a1 (val), Constants_2 (upval)
                if GetFFlagAddMorePhoneUpsellEvents() then
                    RbxAnalyticsService:SendEventDeferred(
                        getPlatformTarget(),
                        "verificationUpsell",
                        "modalAction",
                        {
                            field = "privacyPolicy",
                            origin = a1.origin,
                            section = a1.section,
                        }
                    )
                end

                a1.showWebpage(Constants_2.PRIVACY_POLICY_URL)
            end

            v1 = createElement_6(PhoneLegalDisclaimer, v7)
        end

        v6.PhoneLegalDisclaimer = v1

        return createElement("Frame", v5, v6)
    end

    function u8.LeaveGameComponent(a1)
        -- Line: 239
        -- upvalues: useStyle (upval), useLocalization (upval), React (upval), u8 (val), Constants (upval)
        -- upvalues: GetFFlagAddMorePhoneUpsellEvents (upval), useRoactService (upval), RoactNetworking (upval)
        -- upvalues: useInputType (upval), InputTypeConstants (upval), GuiService (upval), ContextActionService (upval)
        -- upvalues: PostPhoneUpsellDisplayed (upval), RbxAnalyticsService (upval), getPlatformTarget (upval)
        -- upvalues: EventStreamConstants (upval), useEventConnection (upval), RobloxGui (upval), ButtonStack (upval)
        -- upvalues: ButtonType (upval), default (upval), leaveGame (upval)
        local v1 = useStyle()
        local v2 = useLocalization({
            confirmLeave = "Feature.VerificationUpsell.Action.ConfirmLeave",
            dontLeave = "Feature.VerificationUpsell.Action.DontLeave",
            returnWithVoice = "Feature.VerificationUpsell.Action.ReturnWithVoice",
        })
        local Incomplete, Incomplete_2 = React.useState("Incomplete")
        local v3 = Incomplete == "Incomplete"
        local upsellType = u8.upsellType
        local u19 = if upsellType ~= Constants.PHONE_UPSELL_VALUE_PROP.VoiceChat then
            "exitConfirmationScreenSecurity"
        else
            "exitConfirmationScreenVoice"
        local u26 = if not GetFFlagAddMorePhoneUpsellEvents() then
            nil
        else
            if Incomplete ~= "Incomplete" then "verifyPhoneSuccess" else "entry"
        local u30 = React.useRef(nil)
        local u34, u35 = React.useState(false)
        local u38 = useRoactService(RoactNetworking)
        local u40 = useInputType()

        useEventConnection(
            u8.Displayed.Event,
            function()
                -- Line: 262
                -- upvalues: u40 (val), InputTypeConstants (upval), GuiService (upval), u30 (val)
                -- upvalues: ContextActionService (upval), u8 (upval), PostPhoneUpsellDisplayed (upval), u38 (val)
                -- upvalues: Constants (upval), GetFFlagAddMorePhoneUpsellEvents (upval), RbxAnalyticsService (upval)
                -- upvalues: getPlatformTarget (upval), a1 (val), EventStreamConstants (upval)
                if u40 ~= InputTypeConstants.Touch then
                    GuiService.SelectedCoreObject = u30.current
                end

                ContextActionService:BindCoreAction("LeaveGameCancelAction", u8.DontLeaveFromHotkey, false, Enum.KeyCode.ButtonB)

                if not u8.postSent then
                    (PostPhoneUpsellDisplayed(u38, Constants.EXIT_CONFIRMATION_PHONE_UPSELL_IXP_LAYER, os.time(), true, true)):catch(function(a1)
                        -- Line: 281
                    end)

                    if GetFFlagAddMorePhoneUpsellEvents() then
                        RbxAnalyticsService:SendEventDeferred(
                            getPlatformTarget(),
                            "verificationUpsell",
                            "modalAction",
                            {
                                origin = a1.origin,
                                aType = EventStreamConstants.ActionType.Shown,
                                section = a1.section,
                            }
                        )
                    end

                    u8.postSent = true
                end
            end
        )

        useEventConnection(
            u8.Hidden.Event,
            function() -- Line: 296; upvalues: ContextActionService (upval), Incomplete (val), Incomplete_2 (val)
                ContextActionService:UnbindCoreAction("LeaveGameCancelAction")

                if Incomplete == "Completed" then
                    Incomplete_2("CompletedAndClosed")
                end
            end
        )

        local v4 = if RobloxGui.AbsoluteSize.Y < 500 then
            0
        else
            if not (RobloxGui.AbsoluteSize.X < 500) then 200 else 0
        local createElement = React.createElement
        local v5 = {
            BackgroundTransparency = 1,
            Size = UDim2.new(1, 0, 0, 0),
            Position = UDim2.new(0, 0, 0, v4),
            AutomaticSize = Enum.AutomaticSize.Y,
        }
        local v6 = {
            ListLayout = React.createElement(
                "UIListLayout",
                {
                    FillDirection = Enum.FillDirection.Vertical,
                    SortOrder = Enum.SortOrder.LayoutOrder,
                }
            ),
        }
        local createElement_3 = React.createElement
        local v7 = {
            BackgroundTransparency = 1,
            LayoutOrder = 1,
            Size = UDim2.new(1, 0, 0, 0),
            AutomaticSize = Enum.AutomaticSize.Y,
        }
        local v8 = {
            ListLayout = React.createElement(
                "UIListLayout",
                {
                    FillDirection = Enum.FillDirection.Vertical,
                    Padding = UDim.new(0, v1.Tokens.Size.Size_600),
                    SortOrder = Enum.SortOrder.LayoutOrder,
                }
            ),
        }
        local createElement_5 = React.createElement
        local v9 = {disableGamepadRefs = true, isRoactGamepadEnabled = false}
        local v10 = {}
        local v11 = {isDefaultChild = true, buttonType = ButtonType.PrimarySystem}
        v11.props = {
            layoutOrder = 1,
            text = v2.confirmLeave,
            onActivated = function()
                -- Line: 340
                -- upvalues: u34 (val), Incomplete (val), upsellType (val), Constants (upval), default (upval)
                -- upvalues: u35 (val), GetFFlagAddMorePhoneUpsellEvents (upval), RbxAnalyticsService (upval)
                -- upvalues: getPlatformTarget (upval), u19 (val), u26 (val), leaveGame (upval)
                if not u34 then
                    if Incomplete == "Completed" then
                        if upsellType == Constants.PHONE_UPSELL_VALUE_PROP.VoiceChat then
                            default:EnableVoice()
                            u35(true)
                        end
                    elseif Incomplete == "CompletedAndClosed"
                        and upsellType == Constants.PHONE_UPSELL_VALUE_PROP.VoiceChat then
                        default:EnableVoice()
                        u35(true)
                    end
                end

                if GetFFlagAddMorePhoneUpsellEvents() then
                    RbxAnalyticsService:SendEventDeferred(
                        getPlatformTarget(),
                        "verificationUpsell",
                        "formInteraction",
                        {btn = "confirmLeave", origin = u19, section = u26}
                    )
                end

                leaveGame(false)
            end,
            buttonRef = u30,
        }
        local v12 = {buttonType = ButtonType.Secondary}
        local v13 = {layoutOrder = 2}
        local returnWithVoice = if Incomplete ~= "Completed" then
            v2.dontLeave
        else
            if upsellType ~= Constants.PHONE_UPSELL_VALUE_PROP.VoiceChat then
                v2.dontLeave
            else
                v2.returnWithVoice
        v13.text = returnWithVoice

        function v13.onActivated()
            -- Line: 371
            -- upvalues: GetFFlagAddMorePhoneUpsellEvents (upval), Incomplete (val), upsellType (val), Constants (upval)
            -- upvalues: RbxAnalyticsService (upval), getPlatformTarget (upval), u19 (val), u26 (val)
            -- upvalues: EventStreamConstants (upval), u8 (upval)
            if GetFFlagAddMorePhoneUpsellEvents() then
                if Incomplete ~= "Completed" then
                    if Incomplete == "Incomplete" then
                        RbxAnalyticsService:SendEventDeferred(
                            getPlatformTarget(),
                            "verificationUpsell",
                            "modalAction",
                            {
                                origin = u19,
                                aType = EventStreamConstants.ActionType.Dismiss,
                                section = u26,
                            }
                        )
                    end
                elseif upsellType == Constants.PHONE_UPSELL_VALUE_PROP.VoiceChat then
                    RbxAnalyticsService:SendEventDeferred(
                        getPlatformTarget(),
                        "verificationUpsell",
                        "formInteraction",
                        {btn = "returnWithVoice", origin = u19, section = u26}
                    )
                elseif Incomplete == "Incomplete" then
                    RbxAnalyticsService:SendEventDeferred(
                        getPlatformTarget(),
                        "verificationUpsell",
                        "modalAction",
                        {
                            origin = u19,
                            aType = EventStreamConstants.ActionType.Dismiss,
                            section = u26,
                        }
                    )
                end
            end

            u8.DontLeaveFromButton()
        end

        v12.props = v13
        v10[1] = v11
        v10[2] = v12
        v9.buttons = v10
        v9.buttonHeight = v1.Tokens.Size.Size_1200
        v8.LeaveGameButtons = createElement_5(ButtonStack, v9)
        v6.LeaveGame = createElement_3("Frame", v7, v8)
        v6.TopSpacer = React.createElement(
            "Frame",
            {
                BackgroundTransparency = 1,
                LayoutOrder = 2,
                Size = UDim2.new(1, 0, 0, v1.Tokens.Size.Size_600),
            }
        )
        v6.UpsellComponents = if not v3 then
            nil
        else
            React.createElement(
                React.Fragment,
                {},
                {
                    Divider = React.createElement(
                        "Frame",
                        {
                            LayoutOrder = 3,
                            BorderSizePixel = 0,
                            BackgroundColor3 = v1.Tokens.Color.Stroke.Emphasis.Color3,
                            BackgroundTransparency = v1.Tokens.Color.Stroke.Emphasis.Transparency,
                            Size = UDim2.new(1, 0, 0, 1),
                        }
                    ),
                    BottomSpacer = React.createElement(
                        "Frame",
                        {
                            BackgroundTransparency = 1,
                            LayoutOrder = 4,
                            Size = UDim2.new(1, 0, 0, v1.Tokens.Size.Size_600),
                        }
                    ),
                    Upsell = React.createElement(
                        u8.UpsellComponent,
                        {
                            LayoutOrder = 5,
                            origin = u19,
                            section = u26,
                            showWebpage = a1.showWebpage,
                            onUpsellComplete = function() -- Line: 430; upvalues: Incomplete_2 (val)
                                Incomplete_2("Completed")
                            end,
                            setVoiceEnabled = u35,
                        }
                    ),
                }
            )

        return createElement("Frame", v5, v6)
    end

    u8.handle = Roact.mount(
        React.createElement(
            InExperienceProviderContainer,
            {},
            React.createElement(
                u8.LeaveGameComponent,
                {
                    showWebpage = function() -- Line: 443
                    end,
                },
                {}
            )
        ),
        u8.Page,
        "LeaveGameUpsell"
    )
    u8.Page.Size = UDim2.new(1, 0, 0, 0)
    u8.Page.AutomaticSize = Enum.AutomaticSize.Y

    return u8
end)()

function v1.SetUpsellProp(a1, a2)
    -- Line: 457
    -- upvalues: Constants (val), Roact (val), React (val), InExperienceProviderContainer (val)
    if a2 == Constants.PHONE_UPSELL_VALUE_PROP.None then
        return
    end

    a1.upsellType = a2
    a1.handle = Roact.update(
        a1.handle,
        React.createElement(
            InExperienceProviderContainer,
            {},
            React.createElement(
                a1.LeaveGameComponent,
                {
                    showWebpage = function() -- Line: 470
                    end,
                },
                {}
            )
        )
    )
end

return v1