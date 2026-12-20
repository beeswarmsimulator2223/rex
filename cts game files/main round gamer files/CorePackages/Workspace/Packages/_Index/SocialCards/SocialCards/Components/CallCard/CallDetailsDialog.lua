-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.SocialCards.SocialCards.Components.CallCard.CallDetailsDialog
-- Decompile time: 4.52 ms

local Parent = script:FindFirstAncestor("SocialCards").Parent
local React = require(Parent.React)
local Foundation = require(Parent.Foundation)
local Signals = require(Parent.Signals)
local SignalsReact = require(Parent.SignalsReact)
local UserProfiles = require(Parent.UserProfiles)
local AccessoryType = Foundation.Enums.AccessoryType
local ButtonVariant = Foundation.Enums.ButtonVariant
local Dialog = Foundation.Dialog
local List = Foundation.List
local Orientation = Foundation.Enums.Orientation
local UserProfileStore = UserProfiles.Stores.UserProfileStore

return function(a1)
    -- Line: 27
    -- upvalues: React (val), UserProfileStore (val), Signals (val), SignalsReact (val), List (val), AccessoryType (val)
    -- upvalues: Dialog (val), Orientation (val), ButtonVariant (val)
    -- types: a1: table
    local Item, createElement_6, v1
    local useMemo = React.useMemo
    local v2 = {a1.participantIds}
    local v3 = SignalsReact.useSignalState(
        (useMemo(
            function() -- Line: 28; upvalues: UserProfileStore (upval), a1 (val), Signals (upval)
                local u6 = UserProfileStore.get().fetchNamesByUserIds(a1.participantIds)
                return Signals.createComputed(function(a1) -- Line: 30; upvalues: u6 (val)
                    local v1 = {}

                    for i, j in u6(a1).data do
                        v1[j.userId] = (j.names.getCombinedName(a1))
                    end

                    return v1
                end)
            end,
            v2
        ))
    )
    v2 = {}

    for i, j in a1.participantIds do
        createElement_6 = React.createElement
        Item = List.Item
        v1 = {
            LayoutOrder = i,
            leading = {type = AccessoryType.Avatar, userId = tonumber(j)},
            title = v3[j],
        }
        v2[j] = (createElement_6(Item, v1))
    end

    local v4 = v3[a1.participantIds[1]]
    local createElement = React.createElement
    local Root = Dialog.Root
    local v5 = {disablePortal = false, hasBackdrop = true, onClose = a1.onClose}
    local v6 = {}
    local createElement_2 = React.createElement
    local Title = Dialog.Title
    v1 = {}
    v1.text = if not a1.isIncoming then
        "Call details"
    else
        if v4 == nil then "Call details" else ("%* is calling you"):format(v4)
    v6.Title = createElement_2(Title, v1)
    local createElement_3 = React.createElement
    local Content = Dialog.Content
    local v7 = {
        Participants = React.createElement(
            List.Root,
            {hasDivider = false, isContained = {isContained = false, hasMargin = false}},
            v2
        ),
    }
    v6.Content = createElement_3(
        Content,
        {LayoutOrder = 2},
        v7
    )
    local createElement_5 = React.createElement
    local Actions = Dialog.Actions
    v1 = {LayoutOrder = 3, orientation = Orientation.Vertical}

    if not a1.isIncoming then
        v7 = {{text = "Call", variant = ButtonVariant.Emphasis, onActivated = a1.onCall}}
    else
        v7 = {
            {text = "Accept", variant = ButtonVariant.Emphasis, onActivated = a1.onAccept},
            {
                text = "Decline",
                variant = ButtonVariant.Standard,
                onActivated = a1.onDecline,
            },
        }
    end

    v1.actions = v7
    v6.Actions = createElement_5(Actions, v1)

    return createElement(Root, v5, v6)
end