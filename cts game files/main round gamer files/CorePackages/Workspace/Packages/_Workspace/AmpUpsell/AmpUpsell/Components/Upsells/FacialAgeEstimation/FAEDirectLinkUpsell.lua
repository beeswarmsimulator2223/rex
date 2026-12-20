-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AmpUpsell.AmpUpsell.Components.Upsells.FacialAgeEstimation.FAEDirectLinkUpsell
-- Decompile time: 10.45 ms

local u90
local Parent = script:FindFirstAncestor("AmpUpsell").Parent
local React = require(Parent.React)
local AppLinking = require(Parent.RoactServiceTags).AppLinking
local useRoactService = require(Parent.RobloxAppHooks).useRoactService
local useScreenSize = require(Parent.RobloxAppHooks).useScreenSize
local useLocalization = require(Parent.Localization).Hooks.useLocalization
local UIBlox = require(Parent.UIBlox)
local PartialPageModal = UIBlox.App.Dialog.Modal.PartialPageModal
local ButtonType = UIBlox.App.Button.Enum.ButtonType
local Images = UIBlox.App.ImageSet.Images
local Foundation = require(Parent.Foundation)
local Text = Foundation.Text
local useTokens = Foundation.Hooks.useTokens
local authButtonClick = require(Parent.AuthAnalytics).Events.authButtonClick
local FFlagAgeVerificationFocusNav = require(Parent.SharedFlags).FFlagAgeVerificationFocusNav
local useDefaultFocusBehavior = require(Parent.ReactFocusNavigation).useDefaultFocusBehavior
local FocusNavigationUtils = if not FFlagAgeVerificationFocusNav then
    nil
else
    require(Parent.FocusNavigationUtils)
local InputHandlers = if not FFlagAgeVerificationFocusNav then nil else require(Parent.InputHandlers)
local FocusNavigableSurfaceIdentifierEnum = if not FFlagAgeVerificationFocusNav then
    nil
else
    FocusNavigationUtils.FocusNavigableSurfaceIdentifierEnum
local FocusNavigationEventNameEnum = if not FFlagAgeVerificationFocusNav then
    nil
else
    FocusNavigationUtils.FocusNavigationEventNameEnum
local useFocusRoot = if not FFlagAgeVerificationFocusNav then nil else FocusNavigationUtils.useFocusRoot

if not FFlagAgeVerificationFocusNav then
    u90 = nil
else
    u90 = {}
    u90[Enum.KeyCode.ButtonB] = FocusNavigationEventNameEnum.NavigateBack
    u90[Enum.KeyCode.Escape] = FocusNavigationEventNameEnum.NavigateBack
end

return function(a1)
    -- Line: 53
    -- upvalues: useScreenSize (val), useTokens (val), useRoactService (val), AppLinking (val), useLocalization (val)
    -- upvalues: React (val), authButtonClick (val), FFlagAgeVerificationFocusNav (val)
    -- upvalues: FocusNavigationEventNameEnum (val), InputHandlers (val), useFocusRoot (val)
    -- upvalues: FocusNavigableSurfaceIdentifierEnum (val), u90 (val), useDefaultFocusBehavior (val)
    -- upvalues: PartialPageModal (val), ButtonType (val), Images (val), Text (val)
    -- types: a1: table
    local webLink = a1.webLink
    local onCancel = a1.onCancel
    local sessionId = a1.sessionId
    local entryPointEventCtx = a1.entryPointEventCtx
    local v1 = useScreenSize()
    local v2 = useTokens()
    local u11 = useRoactService(AppLinking)
    local v3 = useLocalization({
        title = "Amp.FAEUpsell.Modal.ExternalLink.Title",
        bodyText = "Amp.FAEUpsell.Modal.ExternalLink.Text",
        startBtn = "Amp.FAEUpsell.Modal.ExternalLink.ButtonStart",
        cancelBtn = "Amp.FAEUpsell.Modal.ExternalLink.ButtonCancel",
    })
    local v4 = {u11, webLink, sessionId, entryPointEventCtx}
    local v5 = React.useCallback(
        function()
            -- Line: 70
            -- upvalues: authButtonClick (upval), entryPointEventCtx (val), sessionId (val), u11 (val), webLink (val)
            authButtonClick(entryPointEventCtx, "startFaeNonNative", sessionId)
            u11:openURL(webLink)
        end,
        v4
    )
    local v6 = {onCancel, sessionId, entryPointEventCtx}
    local u31 = React.useCallback(
        function()
            -- Line: 75
            -- upvalues: authButtonClick (upval), entryPointEventCtx (val), sessionId (val), onCancel (val)
            authButtonClick(entryPointEventCtx, "cancelFaeNonNative", sessionId)
            onCancel()
        end,
        v6
    )
    v4 = nil
    v6 = nil

    if FFlagAgeVerificationFocusNav then
        local v7
        local v8 = {u31}
        v8, v7 = useDefaultFocusBehavior(
            (useFocusRoot({
                shouldRestoreFocus = false,
                surfaceIdentifier = FocusNavigableSurfaceIdentifierEnum.PopUp,
                eventMap = u90,
                eventHandlers = React.useMemo(
                    function()
                        -- Line: 82
                        -- upvalues: FocusNavigationEventNameEnum (upval), InputHandlers (upval), u31 (val)
                        local v1 = {}
                        v1[FocusNavigationEventNameEnum.NavigateBack] = {
                            handler = InputHandlers.onRelease(function(a1) -- Line: 85; upvalues: u31 (upval)
                                u31()
                                a1:cancel()
                            end),
                        }

                        return v1
                    end,
                    v8
                ),
            }))
        )
        v6 = v8
        v4 = v7
    end

    local v9 = React.createElement(
        PartialPageModal,
        {
            title = v3.title,
            screenSize = v1,
            onCloseClicked = u31,
            buttonStackProps = {
                forcedFillDirection = Enum.FillDirection.Vertical,
                disableGamepadRefs = if not FFlagAgeVerificationFocusNav then nil else true,
                buttons = {
                    {
                        buttonType = ButtonType.Secondary,
                        props = {onActivated = u31, text = v3.cancelBtn},
                    },
                    {
                        buttonType = ButtonType.PrimaryContextual,
                        props = {
                            icon = Images["icons/navigation/externallink_medium"],
                            onActivated = v5,
                            text = v3.startBtn,
                            buttonRef = if not FFlagAgeVerificationFocusNav then nil else v6,
                        },
                    },
                },
            },
        },
        {
            ViewFrame = React.createElement(
                "Frame",
                {
                    BackgroundTransparency = 1,
                    AutomaticSize = Enum.AutomaticSize.Y,
                    Size = UDim2.fromScale(1, 0),
                },
                {
                    UIListLayout = React.createElement(
                        "UIListLayout",
                        {
                            SortOrder = Enum.SortOrder.LayoutOrder,
                            FillDirection = Enum.FillDirection.Vertical,
                            HorizontalAlignment = Enum.HorizontalAlignment.Center,
                            VerticalAlignment = Enum.VerticalAlignment.Center,
                        }
                    ),
                    OuterPadding = React.createElement(
                        "UIPadding",
                        {
                            PaddingTop = UDim.new(0, v2.Padding.XXLarge),
                            PaddingBottom = UDim.new(0, v2.Padding.XXLarge),
                        }
                    ),
                    BodyText = React.createElement(
                        Text,
                        {
                            tag = "auto-y grow size-full-0 text-align-x-left text-wrap",
                            LayoutOrder = 1,
                            Text = v3.bodyText,
                        }
                    ),
                }
            ),
        }
    )

    if FFlagAgeVerificationFocusNav then
        return React.createElement(
            "Frame",
            {
                BackgroundTransparency = 1,
                SelectionGroup = true,
                Size = UDim2.fromScale(1, 1),
                SelectionBehaviorUp = Enum.SelectionBehavior.Stop,
                SelectionBehaviorDown = Enum.SelectionBehavior.Stop,
                SelectionBehaviorLeft = Enum.SelectionBehavior.Stop,
                SelectionBehaviorRight = Enum.SelectionBehavior.Stop,
                ref = v4,
            },
            {Modal = v9}
        )
    end

    return v9
end