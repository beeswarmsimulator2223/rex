-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.ShareSheet.ShareSheet.Components.ShareSheetActionRow
-- Decompile time: 17.04 ms

local ShareSheet = script:FindFirstAncestor("ShareSheet")
local Parent = ShareSheet.Parent
local Foundation = require(Parent.Foundation)
local React = require(Parent.React)
local createNextOrder = require(Parent.ReactUtils).createNextOrder
local useLocalization = require(Parent.Localization).Hooks.useLocalization
local ShareSheetItemContainer = require(script.Parent.ShareSheetItemContainer)
local ShareSheetRow = require(script.Parent.ShareSheetRow)

require(script.Parent.getShareSheetRowLayout)

local FFlagShareSheetDesktopReadiness = require(ShareSheet.Flags.FFlagShareSheetDesktopReadiness)
require(ShareSheet.Recipients.RecipientSource)

local ShareSheetTelemetry = require(ShareSheet.telemetry.ShareSheetTelemetry)
local copyLink = require(ShareSheet.copyLink)
local shareLink = require(ShareSheet.shareLink)
local IconName = Foundation.Enums.IconName
local View = Foundation.View

return function(a1)
    -- Line: 36
    -- upvalues: React (val), useLocalization (val), copyLink (val), ShareSheetTelemetry (val), shareLink (val)
    -- upvalues: FFlagShareSheetDesktopReadiness (val), createNextOrder (val), ShareSheetItemContainer (val)
    -- upvalues: IconName (val), ShareSheetRow (val), View (val)
    -- types: a1: table
    local v1, u5 = React.useState(false)
    local u9 = React.useRef(nil)
    local v2 = useLocalization({
        copied = "Feature.UniversalShareSheet.Action.CopiedLink",
        copyLink = "Feature.SocialShare.Action.CopyLink",
        share = "Feature.SocialShare.Action.Share",
    })
    local u17 = React.useCallback(
        function() -- Line: 44; upvalues: u5 (val), u9 (val)
            u5(true)

            if u9.current then
                task.cancel(u9.current)
            end

            u9.current = task.delay(
                2,
                function() -- Line: 49; upvalues: u9 (upval), u5 (upval)
                    u9.current = nil
                    u5(false)
                end
            )
        end,
        {}
    )
    local useCallback_2 = React.useCallback
    local v3 = {a1.context, a1.recipientSource, a1.telemetryId, a1.url, u17}
    local v4 = useCallback_2(
        function() -- Line: 55; upvalues: copyLink (upval), a1 (val), u17 (val), ShareSheetTelemetry (upval)
            copyLink({context = a1.context, url = a1.url})
            u17()

            ShareSheetTelemetry.logInteraction({
                context = a1.context,
                recipientSource = a1.recipientSource,
                telemetryId = a1.telemetryId or "",
                interactionType = ShareSheetTelemetry.InteractionType.CopyLink,
            })
        end,
        v3
    )
    local useCallback_3 = React.useCallback
    local v5 = {a1.context, a1.recipientSource, a1.telemetryId, a1.url}
    local v6 = useCallback_3(
        function() -- Line: 76; upvalues: shareLink (upval), a1 (val), ShareSheetTelemetry (upval)
            shareLink({context = a1.context, url = a1.url})

            ShareSheetTelemetry.logInteraction({
                context = a1.context,
                recipientSource = a1.recipientSource,
                telemetryId = a1.telemetryId or "",
                interactionType = ShareSheetTelemetry.InteractionType.NativeShare,
            })
        end,
        v5
    )

    React.useEffect(
        function() -- Line: 88; upvalues: u9 (val)
            return function() -- Line: 89; upvalues: u9 (upval)
                if u9.current then
                    task.cancel(u9.current)
                end
            end
        end,
        {}
    )

    v3 = if not FFlagShareSheetDesktopReadiness then nil else createNextOrder()
    v5 = if not FFlagShareSheetDesktopReadiness then nil else v3()
    local v7 = if not FFlagShareSheetDesktopReadiness then nil else v3()
    local v8 = {}
    local createElement = React.createElement
    local v9 = {}
    local Check = if not v1 then IconName.ChainLink else IconName.Check
    v9.icon = Check
    local copied = if not v1 then v2.copyLink else v2.copied
    v9.label = copied
    v9.onActivated = v4
    v9.shouldAnimate = v1
    v9.width = if not FFlagShareSheetDesktopReadiness then nil else a1.rowLayout.getTileWidth(v5)
    v9.LayoutOrder = if not FFlagShareSheetDesktopReadiness then 1 else v5
    v8.CopyLink = createElement(ShareSheetItemContainer, v9)
    v8.Share = if not a1.canShare then
        nil
    else
        React.createElement(
            ShareSheetItemContainer,
            {
                icon = IconName.ArrowUpFromLandscapeRectangle,
                label = v2.share,
                onActivated = v6,
                width = if not FFlagShareSheetDesktopReadiness then nil else a1.rowLayout.getTileWidth(v7),
                LayoutOrder = if not FFlagShareSheetDesktopReadiness then 2 else v7,
            }
        )

    if FFlagShareSheetDesktopReadiness then
        return (React.createElement(
            ShareSheetRow,
            {
                isScrollingEnabled = false,
                LayoutOrder = a1.LayoutOrder,
                margin = a1.rowLayout.margin,
                gap = a1.rowLayout.gap,
            },
            v8
        ))
    end

    return (React.createElement(
        View,
        {tag = "row gap-medium size-full-0 auto-y"},
        v8
    ))
end