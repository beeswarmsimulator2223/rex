-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.PhoneUpsell.PhoneUpsell.Components.VoiceTrialUpsell
-- Decompile time: 9.24 ms

local PhoneUpsell = script:FindFirstAncestor("PhoneUpsell")
local Parent = PhoneUpsell.Parent
local React = require(Parent.React)
local UIBlox = require(Parent.UIBlox)
local normalizeFontFace = require(Parent.Foundation).Utility.normalizeFontFace
local useStyle = UIBlox.Core.Style.useStyle
local useLocalization = require(Parent.Localization).Hooks.useLocalization
local useRef = React.useRef
local ButtonType = UIBlox.App.Button.Enum.ButtonType
local InteractiveAlert = UIBlox.App.Dialog.Alert.InteractiveAlert
local Images = UIBlox.App.ImageSet.Images
local Cryo = require(Parent.Cryo)
local PostUserOptIn = require(Parent.VoiceChat).PostUserOptIn
local useRoactService = require(Parent.RobloxAppHooks).useRoactService
local RoactNetworking = require(Parent.RoactServiceTags).RoactNetworking
local FocusNavigationUtils = require(Parent.FocusNavigationUtils)
local FocusNavigableSurfaceWrapper = FocusNavigationUtils.FocusNavigableSurfaceWrapper
local FocusNavigableSurfaceIdentifierEnum = FocusNavigationUtils.FocusNavigableSurfaceIdentifierEnum
local useDispatch = require(Parent.RoactUtils).Hooks.RoactRodux.useDispatch
local ToastRodux = require(Parent.ToastRodux)
local SetCurrentToastMessage = ToastRodux.Actions.SetCurrentToastMessage
local PostUpsellTrialOptIn = require(PhoneUpsell.Http.Requests.PostUpsellTrialOptIn)
local u73 = {}

local function getButtonStackProps(a1, a2, a3, a4, a5)
    -- Line: 34
    -- upvalues: ButtonType (val)
    -- types: a1: string, a2: number, a3: function, a4: string, a5: function
    local v1 = {{buttonType = ButtonType.PrimarySystem, props = {onActivated = a3, text = a1}}}

    if a4 and a4 ~= "" then
        table.insert(
            v1,
            1,
            {buttonType = ButtonType.Secondary, props = {onActivated = a5, text = a4}}
        )
    end

    return {buttonHeight = a2, buttons = v1}
end

return function(a1)
    -- Line: 66
    -- upvalues: Cryo (val), u73 (val), useDispatch (val), useRef (val), useStyle (val), useLocalization (val)
    -- upvalues: useRoactService (val), RoactNetworking (val), PostUserOptIn (val), PostUpsellTrialOptIn (val)
    -- upvalues: SetCurrentToastMessage (val), ToastRodux (val), Images (val), React (val)
    -- upvalues: FocusNavigableSurfaceWrapper (val), FocusNavigableSurfaceIdentifierEnum (val), InteractiveAlert (val)
    -- upvalues: getButtonStackProps (val), normalizeFontFace (val)
    -- types: a1: table
    local u6 = Cryo.Dictionary.union(u73, a1)
    local u9 = useDispatch()
    local v1 = useRef(nil)
    local u14 = useStyle()
    local BaseSize = u14.Font.BaseSize
    local u19 = useLocalization({
        titleKey = "Feature.VerificationUpsell.Heading.TryVoiceChat",
        descriptionKey = "Feature.VerificationUpsell.Description.VoiceLegalConsent2",
        buttonKey = "Feature.VerificationUpsell.Action.TurnOn",
        extraButtonKey = "Feature.VerificationUpsell.Action.NotNow.2",
    })
    local u22 = useRoactService(RoactNetworking)

    local function handleTurnOn()
        -- Line: 83
        -- upvalues: u6 (val), PostUserOptIn (upval), u22 (val), PostUpsellTrialOptIn (upval), u9 (val)
        -- upvalues: SetCurrentToastMessage (upval), ToastRodux (upval), Images (upval), u14 (val)
        u6.onClose()

        ;(((PostUserOptIn(u22, true, false)):andThen(function(a1)
            -- Line: 86
            -- upvalues: PostUpsellTrialOptIn (upval), u22 (upval), u6 (upval)
            return PostUpsellTrialOptIn(u22, u6.upsellCardType)
        end)):andThen(function()
            -- Line: 89
            -- upvalues: u9 (upval), SetCurrentToastMessage (upval), ToastRodux (upval), Images (upval), u14 (upval)
            -- upvalues: u6 (upval)
            u9(
                SetCurrentToastMessage({
                    toastMessage = "Feature.VerificationUpsell.Heading.VoiceChatTurnedOn",
                    isLocalized = false,
                    slideIn = true,
                    toastType = ToastRodux.Enums.ToastType.SuccessConfirmation,
                    toastIcon = Images["icons/status/success_large"],
                    toastIconColorStyle = {Color = u14.Tokens.Color.System.Success.Color3},
                })
            )

            u6.onCompletion()
        end)):catch(function()
            -- Line: 102
            -- upvalues: u9 (upval), SetCurrentToastMessage (upval), ToastRodux (upval), u14 (upval)
            u9(
                SetCurrentToastMessage({
                    toastMessage = "Feature.VerificationUpsell.Heading.VoiceChatJoinFailed",
                    isLocalized = false,
                    slideIn = true,
                    toastType = ToastRodux.Enums.ToastType.NetworkingError,
                    toastIconColorStyle = {Color = u14.Tokens.Color.System.Alert.Color3},
                })
            )
        end)
    end

    local createElement = React.createElement
    local v2 = {isIsolated = true, surfaceIdentifier = FocusNavigableSurfaceIdentifierEnum.PopUp}
    v2.frameProps = {ref = v1}
    local v3 = {}
    local createElement_2 = React.createElement
    local v4 = {title = u19.titleKey}
    local AbsoluteSize = if not v1 then
        Vector2.new(500, 500)
    else
        if not v1.current then Vector2.new(500, 500) else v1.current.AbsoluteSize
    v4.screenSize = AbsoluteSize
    v4.buttonStackInfo = getButtonStackProps(u19.buttonKey, u14.Tokens.Size.Size_1200, handleTurnOn, u19.extraButtonKey, u6.onClose)
    v4.onCloseClicked = u6.onClose

    function v4.middleContent()
        -- Line: 134
        -- upvalues: React (upval), u19 (val), BaseSize (val), u14 (val), normalizeFontFace (upval)
        return React.createElement(
            "Frame",
            {
                BackgroundTransparency = 1,
                AutomaticSize = Enum.AutomaticSize.Y,
                Size = UDim2.new(1, 0, 0, 0),
            },
            {
                BodyText = React.createElement(
                    "TextLabel",
                    {
                        LayoutOrder = 0,
                        BackgroundTransparency = 1,
                        TextWrapped = true,
                        RichText = true,
                        Text = u19.descriptionKey,
                        TextSize = BaseSize,
                        TextColor3 = u14.Theme.TextDefault.Color,
                        TextTransparency = u14.Theme.TextDefault.Transparency,
                        FontFace = normalizeFontFace(u14.Tokens.Typography.BodyLarge.Font),
                        TextXAlignment = Enum.TextXAlignment.Left,
                        Size = UDim2.new(1, 0, 0, 0),
                        AutomaticSize = Enum.AutomaticSize.Y,
                    }
                ),
            }
        )
    end

    v3.Modal = createElement_2(InteractiveAlert, v4)

    return createElement(FocusNavigableSurfaceWrapper, v2, v3)
end