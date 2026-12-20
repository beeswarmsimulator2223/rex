-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AmpUpsell.AmpUpsell.Components.Prologues.VPCPrologue
-- Decompile time: 9.15 ms

local AmpUpsell = script:FindFirstAncestor("AmpUpsell")
local Parent = AmpUpsell.Parent
local React = require(Parent.React)
local useLocalization = require(Parent.Localization).Hooks.useLocalization
local Foundation = require(Parent.Foundation)
local ButtonVariant = Foundation.Enums.ButtonVariant
local Dialog = Foundation.Dialog
local DialogSize = Foundation.Enums.DialogSize
local Orientation = Foundation.Enums.Orientation
local vpcPrologueStrings = require(AmpUpsell.Common.LocalizationStrings).vpcPrologueStrings

require(AmpUpsell.Common.Types)

local GetFFlagEnableReusableVPCPrologue = require(AmpUpsell.Flags.GetFFlagEnableReusableVPCPrologue)

local function getBodyLocalizationKey(a1) -- Line: 27; upvalues: vpcPrologueStrings (val)
    if a1 then
        if a1.enablePurchases == true then
            return vpcPrologueStrings.bodyPurchases
        end

        if a1.contentAgeRestriction ~= nil then
            return vpcPrologueStrings.bodyContentRestriction
        end

        if a1.friendManagementAction == "Unblock" then
            return vpcPrologueStrings.bodyUnblock
        end
    end

    return vpcPrologueStrings.bodyGeneric
end

local function ConfigurableVPCPrologue(a1)
    -- Line: 40
    -- upvalues: useLocalization (val), vpcPrologueStrings (val), ButtonVariant (val), React (val), Dialog (val)
    -- upvalues: DialogSize (val), Orientation (val)
    -- types: a1: table
    local v1
    local config = a1.config or {}
    local v2 = {title = vpcPrologueStrings.title}
    local recourseData = a1.recourseData
    local bodyPurchases = if not recourseData then
        vpcPrologueStrings.bodyGeneric
    else
        if recourseData.enablePurchases ~= true then
            if recourseData.contentAgeRestriction == nil then
                if recourseData.friendManagementAction ~= "Unblock" then
                    vpcPrologueStrings.bodyGeneric
                else
                    vpcPrologueStrings.bodyUnblock
            else
                vpcPrologueStrings.bodyContentRestriction
        else
            vpcPrologueStrings.bodyPurchases
    v2.body = bodyPurchases
    v2.buttonAsk = vpcPrologueStrings.buttonAsk
    v2.buttonCancel = vpcPrologueStrings.buttonCancel
    local v3 = useLocalization(v2)
    v2 = {}
    local v4 = {}
    local confirmText = config.confirmText or v3.buttonAsk
    v4.text = confirmText
    v4.variant = ButtonVariant.Emphasis
    v4.onActivated = a1.onConfirm
    v2[1] = v4

    if not config.hideCancel then
        local v5 = if not config.cancelFirst then 2 else 1
        v1 = {}
        local cancelText = config.cancelText or v3.buttonCancel
        v1.text = cancelText
        v1.variant = ButtonVariant.Standard
        v1.onActivated = a1.onCancel

        table.insert(v2, v5, v1)
    end

    v4 = not config.omitLayoutOrder
    local createElement = React.createElement
    local Root = Dialog.Root
    v1 = {}
    local Medium = if config.dialogSize ~= "Medium" then DialogSize.Small else DialogSize.Medium
    v1.size = Medium
    v1.hasBackdrop = config.hasBackdrop
    v1.closeOnClickOutside = config.closeOnClickOutside
    v1.onClose = if not config.onClose then
        if not config.onCloseCancels then nil else a1.onCancel
    else
        config.onClose
    local v6 = {}
    local createElement_2 = React.createElement
    local Title = Dialog.Title
    local v7 = {LayoutOrder = if not v4 then nil else 1}
    local titleText = config.titleText or v3.title
    v7.text = titleText
    v6.Title = createElement_2(Title, v7)
    local createElement_3 = React.createElement
    local Content = Dialog.Content
    local v8 = {}
    local bodyContent = config.bodyContent

    if not bodyContent then
        local createElement_4 = React.createElement
        local Text = Dialog.Text
        local v9 = {}
        local bodyText = config.bodyText or v3.body
        v9.Text = bodyText
        bodyContent = createElement_4(Text, v9)
    end

    v8.Text = bodyContent
    v6.Content = createElement_3(
        Content,
        {LayoutOrder = if not v4 then nil else 2},
        v8
    )
    v6.Buttons = React.createElement(
        Dialog.Actions,
        {
            LayoutOrder = if not v4 then nil else 3,
            orientation = if config.actionOrientation ~= "Vertical" then
                if config.actionOrientation ~= "Horizontal" then nil else Orientation.Horizontal
            else
                Orientation.Vertical,
            actions = v2,
        }
    )

    return createElement(Root, v1, v6)
end

local function LegacyVPCPrologue(a1)
    -- Line: 94
    -- upvalues: vpcPrologueStrings (val), useLocalization (val), React (val), Dialog (val), DialogSize (val)
    -- upvalues: ButtonVariant (val)
    -- types: a1: table
    local recourseData = a1.recourseData
    local v1 = useLocalization({
        title = vpcPrologueStrings.title,
        body = if not recourseData then
            vpcPrologueStrings.bodyGeneric
        else
            if recourseData.enablePurchases ~= true then
                if recourseData.contentAgeRestriction == nil then
                    if recourseData.friendManagementAction ~= "Unblock" then
                        vpcPrologueStrings.bodyGeneric
                    else
                        vpcPrologueStrings.bodyUnblock
                else
                    vpcPrologueStrings.bodyContentRestriction
            else
                vpcPrologueStrings.bodyPurchases,
        buttonAsk = vpcPrologueStrings.buttonAsk,
        buttonCancel = vpcPrologueStrings.buttonCancel,
    })

    return React.createElement(
        Dialog.Root,
        {size = DialogSize.Small},
        {
            Title = React.createElement(
                Dialog.Title,
                {LayoutOrder = 1, text = v1.title}
            ),
            Content = React.createElement(
                Dialog.Content,
                {LayoutOrder = 2},
                {
                    Text = React.createElement(
                        Dialog.Text,
                        {Text = v1.body}
                    ),
                }
            ),
            Buttons = React.createElement(
                Dialog.Actions,
                {
                    LayoutOrder = 3,
                    actions = {
                        {
                            text = v1.buttonAsk,
                            variant = ButtonVariant.Emphasis,
                            onActivated = a1.onConfirm,
                        },
                        {
                            text = v1.buttonCancel,
                            variant = ButtonVariant.Standard,
                            onActivated = a1.onCancel,
                        },
                    },
                }
            ),
        }
    )
end

return function(a1)
    -- Line: 131
    -- upvalues: React (val), GetFFlagEnableReusableVPCPrologue (val), ConfigurableVPCPrologue (val)
    -- upvalues: LegacyVPCPrologue (val)
    -- types: a1: table
    return React.createElement(if not GetFFlagEnableReusableVPCPrologue() then LegacyVPCPrologue else ConfigurableVPCPrologue, a1)
end