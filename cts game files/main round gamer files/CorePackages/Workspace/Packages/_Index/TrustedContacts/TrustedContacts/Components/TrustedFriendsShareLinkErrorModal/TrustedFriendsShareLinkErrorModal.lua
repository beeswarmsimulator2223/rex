-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.TrustedContacts.TrustedContacts.Components.TrustedFriendsShareLinkErrorModal.TrustedFriendsShareLinkErrorModal
-- Decompile time: 7.37 ms

local Parent = script:FindFirstAncestor("TrustedContacts").Parent
local React = require(Parent.React)
local UserProfiles = require(Parent.UserProfiles)
local useLocalization = require(Parent.Localization).Hooks.useLocalization
local Foundation = require(Parent.Foundation)
local Dialog = Foundation.Dialog
local DialogSize = Foundation.Enums.DialogSize
local ButtonVariant = Foundation.Enums.ButtonVariant
local FFlagTCShareLinkErrorModalTextRename = require(Parent.SharedFlags).FFlagTCShareLinkErrorModalTextRename
local FFlagTCShareLinkWrongRecipient = require(Parent.SharedFlags).FFlagTCShareLinkWrongRecipient

return function(a1)
    -- Line: 27
    -- upvalues: FFlagTCShareLinkWrongRecipient (val), UserProfiles (val), useLocalization (val)
    -- upvalues: FFlagTCShareLinkErrorModalTextRename (val), React (val), Dialog (val), DialogSize (val)
    -- upvalues: ButtonVariant (val)
    -- types: a1: table
    local v1
    local navigation = a1.navigation
    local extraProps = navigation.getParam("extraProps")
    local v2 = nil

    if FFlagTCShareLinkWrongRecipient then
        local recipientUserId = extraProps.recipientUserId
        v1 = UserProfiles.Hooks.useUserProfilesFetch({
            userIds = if not recipientUserId then {} else {recipientUserId},
            query = UserProfiles.Queries.userProfilesCombinedNameAndUsernameByUserIds,
        })
        v2 = if not recipientUserId then
            nil
        else
            if not v1.data then
                nil
            else
                UserProfiles.Selectors.getUsernameFromId(v1.data, recipientUserId)
    end

    local v3 = useLocalization({
        expiredTitle = "Feature.Friends.Title.TrustedFriendsExpiredLink",
        invalidTitle = "Feature.Friends.Title.TrustedFriendsInvalidLink",
        invalidDescription = "Feature.Friends.Description.TrustedFriendsInvalidLink",
        ok = "CommonUI.Controls.Action.OK",
        expiredDescription = if not FFlagTCShareLinkErrorModalTextRename then
            "Feature.Friends.Description.TrustedConnectionExpiredLink"
        else
            "Feature.Friends.Description.TrustedFriendsExpiredLink",
        wrongRecipientDescription = if not v2 then nil else {"Feature.Friends.Description.TrustedFriendsWrongAccount", username = v2},
    })
    local useCallback = React.useCallback
    local v4 = {navigation, extraProps.closeModal}
    v1 = useCallback(
        function() -- Line: 56; upvalues: navigation (val), extraProps (val)
            navigation.pop()
            extraProps.closeModal()
        end,
        v4
    )
    local createElement = React.createElement
    local Root = Dialog.Root
    local v5 = {size = DialogSize.Medium}
    local v6 = {}
    local createElement_2 = React.createElement
    local Title = Dialog.Title
    local v7 = {LayoutOrder = 1}
    local expiredTitle = if extraProps.errorType ~= "Expired" then
        v3.invalidTitle
    else
        v3.expiredTitle
    v7.text = expiredTitle
    v6.Title = createElement_2(Title, v7)
    local createElement_3 = React.createElement
    local Text = Dialog.Text
    v7 = {LayoutOrder = 2}
    local expiredDescription = if extraProps.errorType ~= "Expired" then
        if not FFlagTCShareLinkWrongRecipient then
            v3.invalidDescription
        else
            if not v2 then v3.invalidDescription else v3.wrongRecipientDescription
    else
        v3.expiredDescription
    v7.Text = expiredDescription
    v6.BodyText = createElement_3(Text, v7)
    v6.DialogActions = React.createElement(
        Dialog.Actions,
        {
            LayoutOrder = 3,
            actions = {{text = v3.ok, variant = ButtonVariant.Emphasis, onActivated = v1}},
        }
    )

    return createElement(Root, v5, v6)
end