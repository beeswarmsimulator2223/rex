-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.ShareSheet.ShareSheet.Components.ShareSheetSocialRow
-- Decompile time: 23.31 ms

local ShareSheet = script:FindFirstAncestor("ShareSheet")
local Parent = ShareSheet.Parent
local Array = require(Parent.LuauPolyfill).Array
local Foundation = require(Parent.Foundation)
local React = require(Parent.React)
local Signals = require(Parent.Signals)
local SignalsReact = require(Parent.SignalsReact)
local useLocalization = require(Parent.Localization).Hooks.useLocalization
local Skeleton = Foundation.Skeleton
local View = Foundation.View
local IconName = Foundation.Enums.IconName
local Radius = Foundation.Enums.Radius
local FFlagShareSheetDesktopReadiness = require(ShareSheet.Flags.FFlagShareSheetDesktopReadiness)
local Recipient = require(ShareSheet.Recipients.Recipient)
local ShareSheetConstants = require(ShareSheet.ShareSheetConstants)
local ShareSheetRow = require(script.Parent.ShareSheetRow)
local ShareSheetItemContainer = require(script.Parent.ShareSheetItemContainer)

require(script.Parent.getShareSheetRowLayout)

local Players = game:GetService("Players")

local function createSkeletonItems(a1)
    -- Line: 41
    -- upvalues: FFlagShareSheetDesktopReadiness (val), ShareSheetConstants (val), React (val), View (val)
    -- upvalues: Skeleton (val), Radius (val)
    -- types: a1: table
    local v1, v2
    local v3 = {}
    local v4 = if not FFlagShareSheetDesktopReadiness then
        ShareSheetConstants.FIntShareSheetNumAvatarSkeletons
    else
        a1.rowLayout.visibleTileCount

    for i = 1, v4 do
        v1 = if not FFlagShareSheetDesktopReadiness then nil else a1.rowLayout.getTileWidth(i)
        v2 = ("Skeleton%*"):format(i)
        v3[v2] = (React.createElement(
            View,
            {
                LayoutOrder = i,
                tag = {
                    ["col align-x-center gap-small auto-y"] = true,
                    ["size-1700-0"] = not FFlagShareSheetDesktopReadiness,
                },
                Size = if not FFlagShareSheetDesktopReadiness then nil else UDim2.fromOffset(v1, 0),
            },
            {
                Avatar = React.createElement(
                    View,
                    {
                        LayoutOrder = 1,
                        testId = "share-sheet-avatar-skeleton-container",
                        tag = {["size-full-1700"] = not FFlagShareSheetDesktopReadiness},
                        Size = if not FFlagShareSheetDesktopReadiness then nil else UDim2.fromOffset(v1, v1),
                    },
                    {
                        Skeleton = React.createElement(
                            Skeleton,
                            {testId = "share-sheet-avatar-skeleton", radius = Radius.Circle}
                        ),
                    }
                ),
                Text = React.createElement(
                    View,
                    {
                        LayoutOrder = 2,
                        tag = "size-full-400",
                        testId = "share-sheet-text-skeleton-container",
                    },
                    {
                        Skeleton = React.createElement(
                            Skeleton,
                            {testId = "share-sheet-text-skeleton", radius = Radius.Medium}
                        ),
                    }
                ),
            }
        ))
    end

    return v3
end

local function getRecipientsToShow(a1) -- Line: 84; upvalues: Array (val); types: a1: table
    local recipients = a1.socialRowRecipients.recipients
    local u13 = a1.rowLayout.maxTileCount - 1
        - #Array.filter(
            recipients,
            function(a1_2) -- Line: 86; upvalues: a1 (val)
                return a1.selectedConversationIds[a1_2.id] == true
            end
        )

    return (Array.filter(
        recipients,
        function(a1_2) -- Line: 92; upvalues: a1 (val), u13 (ref)
            if a1.selectedConversationIds[a1_2.id] == true then
                return true
            end

            u13 = u13 - 1

            return u13 >= 0
        end
    ))
end

local function ShareSheetRecipientItem(a1)
    -- Line: 110
    -- upvalues: React (val), Recipient (val), Signals (val), SignalsReact (val), ShareSheetItemContainer (val)
    -- upvalues: FFlagShareSheetDesktopReadiness (val)
    -- types: a1: table
    local id = a1.recipient.id
    local useCallback = React.useCallback
    local v1 = {id, a1.onConversationActivated}
    local v2 = useCallback(
        function() -- Line: 112; upvalues: a1 (val), id (val)
            a1.onConversationActivated(id)
        end,
        v1
    )
    local v3 = Recipient.getParticipantIds(a1.recipient, a1.localUserId)
    local useMemo = React.useMemo
    local v4 = {a1.recipient}
    local v5 = SignalsReact.useSignalState(
        (useMemo(
            function() -- Line: 116; upvalues: Signals (upval), Recipient (upval), a1 (val)
                return Signals.createComputed(function(a1_2) -- Line: 117; upvalues: Recipient (upval), a1 (upval)
                    return Recipient.getName(a1.recipient, a1_2)
                end)
            end,
            v4
        ))
    )
    local createElement = React.createElement
    local v6 = {}
    local localUserId = v3[1] or a1.localUserId
    v6.primaryUserId = localUserId
    v6.secondUserId = v3[2]
    v6.isSelected = a1.isSelected
    v6.label = v5
    v6.onActivated = v2
    v6.width = if not FFlagShareSheetDesktopReadiness then nil else a1.width
    v6.LayoutOrder = a1.LayoutOrder

    return createElement(ShareSheetItemContainer, v6)
end

return function(a1)
    -- Line: 134
    -- upvalues: Players (val), useLocalization (val), createSkeletonItems (val), FFlagShareSheetDesktopReadiness (val)
    -- upvalues: getRecipientsToShow (val), React (val), ShareSheetRecipientItem (val), ShareSheetItemContainer (val)
    -- upvalues: IconName (val), ShareSheetRow (val)
    -- types: a1: table
    local visibleTileCount
    local v1 = tostring(Players.LocalPlayer and Players.LocalPlayer.UserId or 0)
    local v2 = useLocalization({more = "CommonUI.Features.Label.More"})
    local v3 = {}

    if a1.isLoading then
        v3 = createSkeletonItems(if not FFlagShareSheetDesktopReadiness then nil else a1)
        visibleTileCount = if not FFlagShareSheetDesktopReadiness then
            nil
        else
            a1.rowLayout.visibleTileCount
    elseif not a1.socialRowRecipients.isLoading then
        local id, recipients
        local v4 = if not FFlagShareSheetDesktopReadiness then
            a1.socialRowRecipients.recipients
        else
            getRecipientsToShow(a1)
        local v5 = nil
        local v6 = nil

        for i, j in v4, v5, v6 do
            id = j.id
            v3[id] = (React.createElement(
                ShareSheetRecipientItem,
                {
                    recipient = j,
                    isSelected = a1.selectedConversationIds[j.id] == true,
                    localUserId = v1,
                    onConversationActivated = a1.onConversationActivated,
                    width = if not FFlagShareSheetDesktopReadiness then
                        nil
                    else
                        a1.rowLayout.getTileWidth(i),
                    LayoutOrder = i,
                }
            ))
        end

        visibleTileCount = if not FFlagShareSheetDesktopReadiness then nil else #recipients + 1
        v3.More = React.createElement(
            ShareSheetItemContainer,
            {
                icon = IconName.ThreeDotsHorizontal,
                label = v2.more,
                onActivated = a1.onMoreActivated,
                width = if not FFlagShareSheetDesktopReadiness then
                    nil
                else
                    a1.rowLayout.getTileWidth(visibleTileCount),
                LayoutOrder = #recipients + 1,
            }
        )
    else
        v3 = createSkeletonItems(if not FFlagShareSheetDesktopReadiness then nil else a1)
        visibleTileCount = if not FFlagShareSheetDesktopReadiness then
            nil
        else
            a1.rowLayout.visibleTileCount
    end

    return React.createElement(
        ShareSheetRow,
        {
            LayoutOrder = a1.LayoutOrder,
            margin = if not FFlagShareSheetDesktopReadiness then nil else a1.rowLayout.margin,
            gap = if not FFlagShareSheetDesktopReadiness then nil else a1.rowLayout.gap,
            isScrollingEnabled = if not FFlagShareSheetDesktopReadiness then
                nil
            else
                a1.rowLayout.isScrollingEnabled(visibleTileCount),
        },
        v3
    )
end