-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.ShareSheet.ShareSheet.Components.ShareSheetView
-- Decompile time: 22.76 ms

local ShareSheet = script:FindFirstAncestor("ShareSheet")
local Parent = ShareSheet.Parent
local Foundation = require(Parent.Foundation)
local React = require(Parent.React)
local DialogSize = Foundation.Enums.DialogSize
local Divider = Foundation.Divider
local Sheet = Foundation.Sheet
local Text = Foundation.Text
local View = Foundation.View
local FFlagShareSheetDesktopReadiness = require(ShareSheet.Flags.FFlagShareSheetDesktopReadiness)
local FFlagShareSheetOmitsEmptyActions = require(ShareSheet.Flags.FFlagShareSheetOmitsEmptyActions)
local FIntShareSheetPeoplePickerEnabledSnapPointHundredthsPercent = require(ShareSheet.ShareSheetConstants).FIntShareSheetPeoplePickerEnabledSnapPointHundredthsPercent
local PeoplePicker = require(ShareSheet.Components.PeoplePicker)
local ShareSheetActionRow = require(script.Parent.ShareSheetActionRow)
local useMeasuredRows = require(script.Parent.useMeasuredRows)
local ShareSheetSocialRow = require(script.Parent.ShareSheetSocialRow)
local ShareSendRow = require(script.Parent.ShareSendRow)

require(ShareSheet.Recipients.Recipient)
require(ShareSheet.Recipients.RecipientSource)

local ShareSheetTelemetry = require(ShareSheet.telemetry.ShareSheetTelemetry)

local function setDefaultContentScrollingFrameRef(a1) -- Line: 52; types: a1: userdata?
    if a1 then
        a1.AutomaticSize = Enum.AutomaticSize.Y
        a1.ScrollBarThickness = 0
    end
end

local function setPeoplePickerContentScrollingFrameRef(a1) -- Line: 59; types: a1: userdata?
    if a1 then
        a1.AutomaticSize = Enum.AutomaticSize.None
        a1.ScrollBarThickness = 0
    end
end

return function(a1)
    -- Line: 66
    -- upvalues: FFlagShareSheetOmitsEmptyActions (val), FFlagShareSheetDesktopReadiness (val), useMeasuredRows (val)
    -- upvalues: FIntShareSheetPeoplePickerEnabledSnapPointHundredthsPercent (val), React (val)
    -- upvalues: ShareSheetTelemetry (val), Sheet (val), DialogSize (val), PeoplePicker (val), Text (val)
    -- upvalues: setPeoplePickerContentScrollingFrameRef (val), setDefaultContentScrollingFrameRef (val), View (val)
    -- upvalues: ShareSheetSocialRow (val), Divider (val), ShareSheetActionRow (val), ShareSendRow (val)
    -- types: a1: table
    local v1, v2
    local v3 = next(a1.selectedConversationIds) ~= nil or a1.isSending == true
    local peoplePicker = a1.peoplePicker
    local isPeoplePickerDisplayed = a1.isPeoplePickerDisplayed
    local v4 = if not FFlagShareSheetDesktopReadiness then nil else useMeasuredRows()
    local isLayoutReady = if not FFlagShareSheetDesktopReadiness then
        nil
    else
        v4.isLayoutReady and not isPeoplePickerDisplayed and not v3
    local v5 = nil
    local v6 = nil

    if isPeoplePickerDisplayed then
        v1 = FIntShareSheetPeoplePickerEnabledSnapPointHundredthsPercent / 10000
        v5 = {v1}
        v6 = v1
    end

    local useCallback = React.useCallback
    local v7 = {a1.onCloseWithReason}
    v1 = useCallback(
        function() -- Line: 85; upvalues: a1 (val), ShareSheetTelemetry (upval)
            a1.onCloseWithReason(ShareSheetTelemetry.CloseReason.UserDismissed)
        end,
        v7
    )
    local createElement = React.createElement
    local Root = Sheet.Root
    local v8 = {preferCenterSheet = true, centerSheetHeight = v6, isOpen = a1.isOpen, onClose = v1}
    v8.size = if not FFlagShareSheetDesktopReadiness then nil else DialogSize.Large
    v8.snapPoints = v5
    local v9 = {
        Header = React.createElement(
            Sheet.Header,
            {hasCloseAffordance = not isPeoplePickerDisplayed},
            if not isPeoplePickerDisplayed then
                {
                    Title = React.createElement(
                        Text,
                        {
                            LayoutOrder = 1,
                            tag = "auto-xy text-heading-small content-emphasis",
                            Text = a1.shareLabel,
                        }
                    ),
                }
            else
                {
                    Picker = React.createElement(PeoplePicker.PeoplePickerHeader, peoplePicker.headerProps),
                }
        ),
    }
    local createElement_4 = React.createElement
    local Content = Sheet.Content
    local v10 = {}
    local createElement_5 = React.createElement
    local v11 = {}
    local v12 = {
        ["col size-full"] = isPeoplePickerDisplayed,
        ["col size-full-0 auto-y"] = not isPeoplePickerDisplayed,
        ["gap-xlarge"] = not isPeoplePickerDisplayed,
    }
    v11.tag = v12
    v11.onAbsoluteSizeChanged = if not FFlagShareSheetDesktopReadiness then
        nil
    else
        if isPeoplePickerDisplayed then nil else v4.onAbsoluteSizeChanged

    if not isPeoplePickerDisplayed then
        v12 = {
            SocialRow = if not FFlagShareSheetDesktopReadiness or not a1.shouldShowSocialRow then
                if not a1.shouldShowSocialRow then
                    nil
                else
                    React.createElement(
                        ShareSheetSocialRow,
                        {
                            LayoutOrder = 1,
                            socialRowRecipients = a1.socialRowRecipients,
                            isLoading = a1.isSocialRowLoading,
                            onConversationActivated = a1.onConversationActivated,
                            onMoreActivated = a1.onMoreActivated,
                            selectedConversationIds = a1.selectedConversationIds,
                            rowLayout = if not FFlagShareSheetDesktopReadiness then nil else v4.layout,
                        }
                    )
            else
                if not v4.isLayoutReady then
                    React.createElement(
                        View,
                        {
                            tag = "col gap-small size-full-0 auto-y",
                            LayoutOrder = 1,
                            testId = "share-sheet-rows-loading",
                        },
                        {
                            Tile = React.createElement(
                                View,
                                {tag = "size-full-1700", LayoutOrder = 1}
                            ),
                            Label = React.createElement(
                                Text,
                                {
                                    tag = "size-full-0 auto-y text-body-small",
                                    Text = " ",
                                    LayoutOrder = 2,
                                }
                            ),
                        }
                    )
                else
                    if not a1.shouldShowSocialRow then
                        nil
                    else
                        React.createElement(
                            ShareSheetSocialRow,
                            {
                                LayoutOrder = 1,
                                socialRowRecipients = a1.socialRowRecipients,
                                isLoading = a1.isSocialRowLoading,
                                onConversationActivated = a1.onConversationActivated,
                                onMoreActivated = a1.onMoreActivated,
                                selectedConversationIds = a1.selectedConversationIds,
                                rowLayout = if not FFlagShareSheetDesktopReadiness then nil else v4.layout,
                            }
                        ),
        }
        v12.RowDivider = if not a1.shouldShowSocialRow then
            nil
        else
            React.createElement(
                Divider,
                {LayoutOrder = 2, testId = "share-sheet-row-divider"}
            )
        v12.ActionRow = if not FFlagShareSheetDesktopReadiness or not isLayoutReady then
            nil
        else
            React.createElement(
                ShareSheetActionRow,
                {
                    LayoutOrder = 3,
                    canShare = a1.canShareLink,
                    context = a1.context,
                    recipientSource = a1.recipientSource,
                    telemetryId = a1.telemetryId,
                    url = a1.url,
                    rowLayout = v4.layout,
                }
            )
    else
        v12 = {
            PeoplePicker = React.createElement(PeoplePicker.PeoplePickerList, peoplePicker.listProps),
        }
    end

    v10.ContentLayout = createElement_5(View, v11, v12)
    v9.Content = createElement_4(
        Content,
        {
            scrollingFrameRef = if not isPeoplePickerDisplayed then
                setDefaultContentScrollingFrameRef
            else
                setPeoplePickerContentScrollingFrameRef,
            isContentFullBleed = not isPeoplePickerDisplayed,
        },
        v10
    )

    if not (if not FFlagShareSheetDesktopReadiness then
        not FFlagShareSheetOmitsEmptyActions
            or (if not FFlagShareSheetOmitsEmptyActions then nil else v3 or not isPeoplePickerDisplayed)
    else
        v3) then
        v2 = nil
    else
        v2 = React.createElement(
            Sheet.Actions,
            nil,
            {
                Footer = if v3 then
                    React.createElement(
                        ShareSendRow,
                        {
                            isLoading = a1.isSending,
                            label = a1.sendLabel,
                            messagePlaceholder = a1.messagePlaceholder,
                            onActivated = a1.onSendActivated,
                            onFocusGained = a1.onComposerFocused,
                        }
                    )
                else
                    if FFlagShareSheetDesktopReadiness or isPeoplePickerDisplayed then
                        nil
                    else
                        React.createElement(
                            ShareSheetActionRow,
                            {
                                canShare = a1.canShareLink,
                                context = a1.context,
                                recipientSource = a1.recipientSource,
                                telemetryId = a1.telemetryId,
                                url = a1.url,
                            }
                        ),
            }
        )
    end

    v9.Actions = v2

    return createElement(Root, v8, v9)
end