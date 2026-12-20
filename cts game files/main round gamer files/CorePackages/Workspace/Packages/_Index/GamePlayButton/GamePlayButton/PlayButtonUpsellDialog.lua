-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.GamePlayButton.GamePlayButton.PlayButtonUpsellDialog
-- Decompile time: 7.51 ms

local GamePlayButton = script:FindFirstAncestor("GamePlayButton")
local Parent = GamePlayButton.Parent
local PlayButtonUpsellBody = require(GamePlayButton.PlayButtonUpsellBody)
local React = require(Parent.React)
local Foundation = require(Parent.Foundation)
local Dialog = Foundation.Dialog
local DialogSize = Foundation.Enums.DialogSize
local ButtonVariant = Foundation.Enums.ButtonVariant
local useTokens = Foundation.Hooks.useTokens
local normalizeFontFace = Foundation.Utility.normalizeFontFace
local RoactUtils = require(Parent.RoactUtils)
local useDispatch = RoactUtils.Hooks.RoactRodux.useDispatch
local useRoactService = require(Parent.RobloxAppHooks).useRoactService
local AppLinking = require(Parent.RoactServiceTags).AppLinking
local CentralOverlay = require(Parent.CentralOverlay)
local SetCentralOverlay = CentralOverlay.Actions.SetCentralOverlay
local CloseCentralOverlay = CentralOverlay.Thunks.CloseCentralOverlay
local CentralOverlayType = require(Parent.RobloxAppEnums).CentralOverlayType
local extractAndStyleRichTextLinks = (require(Parent.DiscoveryUtils)).extractAndStyleRichTextLinks
local FFlagEnablePlayButtonWizardVPCPrologue = require(GamePlayButton.Flags.FFlagEnablePlayButtonWizardVPCPrologue)
local FFlagLuaAppAddTestIdsForArrow = (require(Parent.SharedFlags)).FFlagLuaAppAddTestIdsForArrow
local getTestId = RoactUtils.getTestId

return function(a1)
    -- Line: 44
    -- upvalues: useTokens (val), useDispatch (val), useRoactService (val), AppLinking (val), React (val)
    -- upvalues: extractAndStyleRichTextLinks (val), SetCentralOverlay (val), CentralOverlayType (val)
    -- upvalues: CloseCentralOverlay (val), Dialog (val), DialogSize (val), FFlagLuaAppAddTestIdsForArrow (val)
    -- upvalues: FFlagEnablePlayButtonWizardVPCPrologue (val), PlayButtonUpsellBody (val), normalizeFontFace (val)
    -- upvalues: getTestId (val), ButtonVariant (val)
    -- types: a1: table
    local v1
    local v2 = useTokens()
    local u4 = useDispatch()
    local u7 = useRoactService(AppLinking)
    local useMemo = React.useMemo
    local v3 = {a1.bodyText}
    local u13 = useMemo(
        function() -- Line: 49; upvalues: extractAndStyleRichTextLinks (upval), a1 (val)
            local v1, v2 = extractAndStyleRichTextLinks(a1.bodyText)
            return {link = if not (#v1 > 0) then nil else v1[1], styledText = v2}
        end,
        v3
    )
    local useCallback = React.useCallback
    local v4 = {a1.onCloseModal, u13.link, u4, u7}
    local v5 = useCallback(
        function()
            -- Line: 59
            -- upvalues: u13 (val), a1 (val), u4 (val), SetCentralOverlay (upval), CentralOverlayType (upval), u7 (val)
            -- upvalues: CloseCentralOverlay (upval)
            if not u13.link then
                return
            end

            a1.onCloseModal()

            u4(
                SetCentralOverlay(
                    CentralOverlayType.LeaveRobloxAlert,
                    {
                        continueFunc = function()
                            -- Line: 68
                            -- upvalues: u7 (upval), u13 (upval), u4 (upval), CloseCentralOverlay (upval)
                            u7:openURL(u13.link)
                            u4(CloseCentralOverlay())
                        end,
                    }
                )
            )
        end,
        v4
    )
    local createElement = React.createElement
    local Root = Dialog.Root
    local v6 = {hasBackdrop = false, size = DialogSize.Medium, onClose = a1.onCloseModal}
    local v7 = {
        Title = React.createElement(
            Dialog.Title,
            {
                LayoutOrder = 1,
                text = a1.titleText,
                testId = if not FFlagLuaAppAddTestIdsForArrow then nil else "--play-button-upsell-dialog-title",
            }
        ),
    }
    local createElement_3 = React.createElement
    local Content = Dialog.Content
    local v8 = {}

    if not FFlagEnablePlayButtonWizardVPCPrologue then
        local createElement_5 = React.createElement
        local v9 = {
            AutomaticSize = Enum.AutomaticSize.Y,
            BackgroundTransparency = 1,
            RichText = true,
            Size = UDim2.new(1, 0, 0, 0),
            Text = u13.styledText,
            TextSize = v2.Typography.BodyLarge.FontSize,
            FontFace = normalizeFontFace(v2.Typography.BodyLarge.Font),
            TextWrapped = true,
            TextXAlignment = Enum.TextXAlignment.Left,
            TextYAlignment = Enum.TextYAlignment.Center,
            TextColor3 = v2.Color.Content.Emphasis.Color3,
            Active = u13.link ~= nil,
            Selectable = u13.link ~= nil,
        }
        local Activated = React.Event.Activated
        v9[Activated] = if not u13.link then nil else v5
        local Tag = React.Tag
        v9[Tag] = if not FFlagLuaAppAddTestIdsForArrow then
            nil
        else
            getTestId("play-button-upsell-dialog-body")
        v1 = createElement_5("TextButton", v9)
    else
        v1 = React.createElement(
            PlayButtonUpsellBody,
            {bodyText = a1.bodyText, onCloseModal = a1.onCloseModal}
        )
    end

    v8.BodyText = v1
    v7.Content = createElement_3(
        Content,
        {LayoutOrder = 2},
        v8
    )
    v7.Actions = React.createElement(
        Dialog.Actions,
        {
            LayoutOrder = 3,
            actions = {
                {
                    text = a1.cancelButtonText,
                    variant = ButtonVariant.Standard,
                    onActivated = a1.onCancelButtonClick,
                },
                {
                    text = a1.actionButtonText,
                    variant = ButtonVariant.Emphasis,
                    onActivated = a1.onActionButtonClick,
                },
            },
        }
    )

    return createElement(Root, v6, v7)
end