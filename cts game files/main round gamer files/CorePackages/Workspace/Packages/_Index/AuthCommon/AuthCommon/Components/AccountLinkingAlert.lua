-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.AuthCommon.AuthCommon.Components.AccountLinkingAlert
-- Decompile time: 8.60 ms

local AuthCommon = script:FindFirstAncestor("AuthCommon")
local Parent = AuthCommon.Parent
local GuiService = game:GetService("GuiService")
local React = require(Parent.React)
local UIBlox = require(Parent.UIBlox)
local InteractiveAlert = UIBlox.App.Dialog.Alert.InteractiveAlert
local withStyle = UIBlox.Style.withStyle
local ButtonType = UIBlox.App.Button.Enum.ButtonType
local useScreenSize = require(Parent.RobloxAppHooks).useScreenSize
local default = require(Parent.LinkingProtocol).LinkingProtocol.default
local Text = (require(Parent.Foundation)).Text
local useAppPolicy = require(Parent.UniversalAppPolicy).useAppPolicy
local useDispatch = require(Parent.RoactUtils).Hooks.RoactRodux.useDispatch
local useLocalization = require(Parent.Localization).Hooks.useLocalization
local useNavigation = require(Parent.Navigation).useNavigation
local AppPage = require(Parent.RobloxAppEnums).AppPage
local NotificationType = require(Parent.RobloxAppEnums).NotificationType
local AuthAnalytics = require(Parent.AuthAnalytics)
local EventStreamConstants = AuthAnalytics.EventStreamConstants
local authModalShown = AuthAnalytics.Events.authModalShown
local authButtonClick = AuthAnalytics.Events.authButtonClick
local u80 = game:DefineFastString("IncompatibleAccountsSupportLink", "https://help.roblox.com/hc/articles/360000334523-Xbox-One-App-Trouble-logging-into-Roblox-account")
local AccountLinkingAlertType = require(AuthCommon.Enums.AccountLinkingAlertType)

local function AccountLinkingAlert(a1)
    -- Line: 50
    -- upvalues: ButtonType (val), useScreenSize (val), React (val), Text (val), withStyle (val), InteractiveAlert (val)
    -- types: a1: table
    local u1 = {}

    if a1.secondaryButtonText and a1.secondaryButtonCallback then
        table.insert(
            u1,
            {
                buttonType = ButtonType.Secondary,
                props = {
                    text = a1.secondaryButtonText,
                    onActivated = function() -- Line: 58; upvalues: a1 (val)
                        a1.secondaryButtonCallback()
                    end,
                },
            }
        )
    end

    if a1.primaryButtonText and a1.primaryButtonCallback then
        table.insert(
            u1,
            {
                buttonType = ButtonType.PrimarySystem,
                props = {
                    text = a1.primaryButtonText,
                    onActivated = function() -- Line: 70; upvalues: a1 (val)
                        a1.primaryButtonCallback()
                    end,
                },
            }
        )
    end

    local u27 = useScreenSize()
    local useCallback = React.useCallback
    local v1 = {a1.footerText, a1.footerCallback}
    local u35 = useCallback(
        function() -- Line: 79; upvalues: a1 (val), React (upval), Text (upval)
            if a1.footerText and a1.footerCallback then
                return React.createElement(
                    "Frame",
                    {
                        BackgroundTransparency = 1,
                        Size = UDim2.fromScale(1, 1),
                        AutomaticSize = Enum.AutomaticSize.XY,
                    },
                    {
                        Text = React.createElement(
                            Text,
                            {
                                Text = a1.footerText,
                                AutomaticSize = Enum.AutomaticSize.XY,
                                AnchorPoint = Vector2.new(0.5, 0.5),
                                Position = UDim2.fromScale(0.5, 0.5),
                                onActivated = a1.footerCallback,
                            }
                        ),
                    }
                )
            end

            return nil
        end,
        v1
    )

    return withStyle(function(a1_2)
        -- Line: 98
        -- upvalues: React (upval), InteractiveAlert (upval), a1 (val), u1 (val), u35 (val), u27 (val)
        return React.createElement(
            InteractiveAlert,
            {
                isRoactGamepadEnabled = false,
                title = a1.titleText,
                bodyText = a1.bodyText,
                buttonStackInfo = {buttons = u1},
                footerContent = u35,
                position = UDim2.fromScale(0.5, 0.5),
                screenSize = u27,
            }
        )
    end)
end

local function useIncompatibleAccountsAlertProps(a1)
    -- Line: 113
    -- upvalues: useDispatch (val), useNavigation (val), useAppPolicy (val), useLocalization (val), React (val)
    -- upvalues: GuiService (val), NotificationType (val), authButtonClick (val), EventStreamConstants (val)
    -- upvalues: AppPage (val), default (val), u80 (val)
    -- types: a1: table
    local u2 = useDispatch()
    local u4 = useNavigation()
    local v1 = useAppPolicy(function(a1) -- Line: 117
        return a1.getPlatformAccountName()
    end)
    local v2 = useLocalization({
        titleText = "Authentication.Login.Heading.IncompatibleAccounts",
        secondaryButtonText = "Authentication.Login.Button.UseDifferentRobloxAccount",
        footerText = "Authentication.Login.Label.LearnMore",
        bodyText = {"Authentication.Login.Response.AlreadyLinked", platform = v1},
        primaryButtonText = {"Authentication.Login.Button.CloseAndSwitchPlatformAccount", platformAccountName = v1},
    })
    local useCallback = React.useCallback
    local v3 = {a1.closeCentralOverlayThunk}
    local v4 = useCallback(
        function()
            -- Line: 132
            -- upvalues: GuiService (upval), NotificationType (upval), a1 (val), u2 (val), authButtonClick (upval)
            -- upvalues: EventStreamConstants (upval)
            GuiService:BroadcastNotification("", NotificationType.NATIVE_EXIT)

            if a1.closeCentralOverlayThunk then
                u2(a1.closeCentralOverlayThunk())
            end

            authButtonClick(EventStreamConstants.Context.AccountLinking, EventStreamConstants.Button.PrimaryButton)
        end,
        v3
    )
    local useCallback_2 = React.useCallback
    local v5 = {u4, a1.closeCentralOverlayThunk}
    local v6 = useCallback_2(
        function()
            -- Line: 140
            -- upvalues: u4 (val), AppPage (upval), a1 (val), u2 (val), authButtonClick (upval)
            -- upvalues: EventStreamConstants (upval)
            u4.navigate(AppPage.Landing)

            if a1.closeCentralOverlayThunk then
                u2(a1.closeCentralOverlayThunk())
            end

            authButtonClick(EventStreamConstants.Context.AccountLinking, EventStreamConstants.Button.SecondaryButton)
        end,
        v5
    )
    v3 = React.useCallback(
        function()
            -- Line: 148
            -- upvalues: default (upval), u80 (upval), authButtonClick (upval), EventStreamConstants (upval)
            default:openURL(u80)
            authButtonClick(EventStreamConstants.Context.AccountLinking, EventStreamConstants.Button.Support)
        end,
        {}
    )
    v5 = {titleText = v2.titleText}
    local userFacingMessage = if not a1.userFacingMessage then
        v2.bodyText
    else
        a1.userFacingMessage
    v5.bodyText = userFacingMessage
    v5.primaryButtonText = v2.primaryButtonText
    v5.secondaryButtonText = v2.secondaryButtonText
    v5.primaryButtonCallback = v4
    v5.secondaryButtonCallback = v6
    v5.footerText = v2.footerText
    v5.footerCallback = v3
    v5.closeCentralOverlayThunk = a1.closeCentralOverlayThunk

    return v5
end

local function IncompatibleAccountsAlert(a1)
    -- Line: 166
    -- upvalues: useIncompatibleAccountsAlertProps (val), React (val), AccountLinkingAlert (val)
    -- types: a1: table
    return React.createElement(AccountLinkingAlert, (useIncompatibleAccountsAlertProps(a1)))
end

local function useRetryLogInAlertProps(a1)
    -- Line: 171
    -- upvalues: useDispatch (val), useNavigation (val), useAppPolicy (val), AccountLinkingAlertType (val)
    -- upvalues: useLocalization (val), React (val), AppPage (val)
    -- types: a1: table
    local u2 = useDispatch()
    local u4 = useNavigation()
    local v1 = useAppPolicy(function(a1) -- Line: 175
        return a1.getPlatformAccountName()
    end)
    local v2 = useLocalization({
        titleText = "Authentication.SignUp.Heading.RetryLogIn",
        primaryButtonText = "Authentication.SignUp.Button.RetryLogIn",
        bodyText = if a1.alertType ~= AccountLinkingAlertType.RetryLogInAlreadyLinked then
            if a1.alertType ~= AccountLinkingAlertType.RetryLogInConnectionFailure then
                "Authentication.SignUp.Response.ErrorTryAgain"
            else
                "Authentication.Login.Error.PlatformAccountConnectionFailure"
        else
            {"Authentication.SignUp.Description.AccountAlreadyLinked", platformAccountName = v1},
    })
    local useCallback = React.useCallback
    local v3 = {u4, a1.closeCentralOverlayThunk}

    return {
        titleText = v2.titleText,
        bodyText = v2.bodyText,
        primaryButtonText = v2.primaryButtonText,
        primaryButtonCallback = useCallback(
            function() -- Line: 195; upvalues: u4 (val), AppPage (upval), a1 (val), u2 (val)
                u4.navigate(AppPage.PlatformAccountRouter)

                if a1.closeCentralOverlayThunk then
                    u2(a1.closeCentralOverlayThunk())
                end
            end,
            v3
        ),
        closeCentralOverlayThunk = a1.closeCentralOverlayThunk,
    }
end

local function RetryLogInAlert(a1)
    -- Line: 211
    -- upvalues: useRetryLogInAlertProps (val), React (val), AccountLinkingAlert (val)
    -- types: a1: table
    return React.createElement(AccountLinkingAlert, (useRetryLogInAlertProps(a1)))
end

return function(a1)
    -- Line: 216
    -- upvalues: React (val), authModalShown (val), EventStreamConstants (val), AccountLinkingAlertType (val)
    -- upvalues: IncompatibleAccountsAlert (val), RetryLogInAlert (val)
    -- types: a1: table
    local useEffect = React.useEffect
    local v1 = {a1.alertType}

    useEffect(
        function() -- Line: 217; upvalues: authModalShown (upval), EventStreamConstants (upval), a1 (val)
            authModalShown(EventStreamConstants.Context.AccountLinking, nil, a1.alertType)
        end,
        v1
    )

    if a1.alertType == AccountLinkingAlertType.IncompatibleAccounts then
        return React.createElement(IncompatibleAccountsAlert, a1)
    end

    if a1.alertType ~= AccountLinkingAlertType.RetryLogInAlreadyLinked
        and a1.alertType ~= AccountLinkingAlertType.RetryLogInConnectionFailure
        and a1.alertType ~= AccountLinkingAlertType.RetryLogInGenericError then
        warn("AccountLinkingAlert: Unknown alert type: " .. tostring(a1.alertType))
        return nil
    end

    return React.createElement(RetryLogInAlert, a1)
end