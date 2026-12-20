-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.BuildExperience.BuildExperience.Components.BuildPillMenu.BuildOverflowMenuButton
-- Decompile time: 42.15 ms

local v1
local BuildExperience = script:FindFirstAncestor("BuildExperience")
local Parent = BuildExperience.Parent
local UserInputService = game:GetService("UserInputService")
local Foundation = require(Parent.Foundation)
local React = require(Parent.React)
local useLocalization = require(Parent.Localization).Hooks.useLocalization
local LocalizationStrings = require(BuildExperience.LocalizationStrings)
local VersionHistoryContainer = require(BuildExperience.Components.VersionHistory.VersionHistoryContainer)
local FriendsOnlyShareDialog = require(BuildExperience.Components.ShareAudience.FriendsOnlyShareDialog)
local ExperienceShareOverlays = require(BuildExperience.Components.ShareAudience.ExperienceShareOverlays)
local leaveExperience = require(BuildExperience.utils.leaveExperience)
local useExperienceShareFlow = require(BuildExperience.utils.useExperienceShareFlow)
local useSharePublishedExperience = require(BuildExperience.utils.sharePublishedExperience).useSharePublishedExperience
local useOpenWebView = require(Parent.WebViewUtils).useOpenWebView
local FFlagBuildExperienceMonetizationNativeUI = require(BuildExperience.Flags.FFlagBuildExperienceMonetizationNativeUI)
local u68 = if FFlagBuildExperienceMonetizationNativeUI then
    nil
else
    require(Parent.UrlBuilder).UrlBuilder.fromString("create:dashboard/creations/experiences/{universeId}/monetization/developer-products")
local useCreatorCreditMenuItem = (require(script.Parent.useCreatorCreditMenuItem)).useCreatorCreditMenuItem
local FFlagBuildExperiencePrivateInvites = require(BuildExperience.Flags.FFlagBuildExperiencePrivateInvites)
local FFlagEnableBuildAdPromotion = require(BuildExperience.Flags.FFlagEnableBuildAdPromotion)
local FFlagBuildCheckGamePermissions = require(BuildExperience.Flags.FFlagBuildCheckGamePermissions)
local FFlagBuildExperiencePageImpressions = require(BuildExperience.Flags.FFlagBuildExperiencePageImpressions)
local useBuildPageImpression = require(BuildExperience.Telemetry.useBuildPageImpression)
local FFlagBuildExperienceOverflowMenuTelemetry = require(BuildExperience.Flags.FFlagBuildExperienceOverflowMenuTelemetry)
local FFlagBuildPublishSheetReturnOnBack = require(BuildExperience.Flags.FFlagBuildPublishSheetReturnOnBack)
local FFlagBuildExperienceSuggestedContentRating = require(BuildExperience.Flags.FFlagBuildExperienceSuggestedContentRating)
local sendBuildExperienceEvent = require(BuildExperience.Telemetry.sendBuildExperienceEvent)
local useGamePermissions = require(BuildExperience.useGamePermissions)
local useGetAdCampaignEligibility = require(BuildExperience.Components.Ads.useGetAdCampaignEligibility)
local adCampaignEligibilityUtils = require(BuildExperience.Components.Ads.adCampaignEligibilityUtils)
local IconButton = Foundation.IconButton
local Menu = Foundation.Menu
local StatusIndicator = Foundation.StatusIndicator
local View = Foundation.View
local useScaledValue = Foundation.Hooks.useScaledValue
local BadgeVariant = Foundation.Enums.BadgeVariant
local ButtonVariant = Foundation.Enums.ButtonVariant
local InputSize = Foundation.Enums.InputSize
local PopoverAlign = Foundation.Enums.PopoverAlign
local PopoverSide = Foundation.Enums.PopoverSide
local StatusIndicatorVariant = Foundation.Enums.StatusIndicatorVariant

require(BuildExperience.Stores.GetBuildOverflowMenuStore.createBuildOverflowMenuStore)

local releaseAnyFocus = require(Parent.BuildExperiencePlaytestLaunch.releaseAnyFocus)
local u159 = game:DefineFastInt("BuildOverflowMenuWidth", 172)

local function isItemPermitted(a1, a2) -- Line: 68
    if a2 ~= nil and a1.requiredPermission ~= nil then
        return a2[a1.requiredPermission]
    end

    return true
end

local function getSourceText(a1, a2) -- Line: 109
    if a1.getText ~= nil then
        return (a1.getText(a2))
    end

    return a1.text
end

local function sendOverflowMenuEvent(a1, a2, a3)
    -- Line: 114
    -- upvalues: sendBuildExperienceEvent (val)
    -- types: a2: table, a3: string?
    local v1 = {isInExperience = if game.GameId ~= 0 then "true" else "false"}

    if a3 ~= nil then
        v1.item = a3
    end

    sendBuildExperienceEvent(
        a1,
        {
            universeId = a2.universeId,
            placeId = a2.placeId,
            conversationId = a2.sessionId,
        },
        v1
    )
end

return function(a1)
    -- Line: 132
    -- upvalues: useScaledValue (val), u159 (val), useOpenWebView (val), React (val)
    -- upvalues: FFlagBuildExperiencePageImpressions (val), useBuildPageImpression (val)
    -- upvalues: FFlagBuildCheckGamePermissions (val), useGamePermissions (val), useExperienceShareFlow (val)
    -- upvalues: useSharePublishedExperience (val), FFlagEnableBuildAdPromotion (val), useGetAdCampaignEligibility (val)
    -- upvalues: adCampaignEligibilityUtils (val), FFlagBuildExperienceSuggestedContentRating (val)
    -- upvalues: useLocalization (val), useCreatorCreditMenuItem (val), BadgeVariant (val), StatusIndicatorVariant (val)
    -- upvalues: UserInputService (val), FFlagBuildExperienceOverflowMenuTelemetry (val), sendOverflowMenuEvent (val)
    -- upvalues: FFlagBuildExperienceMonetizationNativeUI (val), u68 (val), LocalizationStrings (val)
    -- upvalues: releaseAnyFocus (val), FFlagBuildExperiencePrivateInvites (val), leaveExperience (val)
    -- upvalues: FFlagBuildPublishSheetReturnOnBack (val), VersionHistoryContainer (val), IconButton (val)
    -- upvalues: ButtonVariant (val), InputSize (val), Menu (val), PopoverSide (val), PopoverAlign (val), View (val)
    -- upvalues: StatusIndicator (val), ExperienceShareOverlays (val), FriendsOnlyShareDialog (val)
    -- types: a1: table
    local v1, v2, v3, v4
    local v5 = useScaledValue(u159)
    local u423 = useOpenWebView()
    local u342, u360 = React.useState(false)
    local v6, u443 = React.useState(false)

    if FFlagBuildExperiencePageImpressions then
        useBuildPageImpression("version-history", a1.target, v6 and a1.target.placeId ~= nil)
    end

    local u304 = nil

    if FFlagBuildCheckGamePermissions then
        u304 = useGamePermissions({
            universeId = a1.target.universeId,
            isNewGame = a1.target.isNewGameTarget,
        })
    end

    local u803 = useExperienceShareFlow(a1.target.universeId, a1.target.placeId)
    local onShare = u803.onShare
    local u477 = useSharePublishedExperience(a1.target.universeId)
    local u822, u494 = React.useState(nil)
    local u319 = a1.onOpenCreatorCreditPage ~= nil
    local u72 = FFlagEnableBuildAdPromotion

    if u72 then
        u72 = false

        if a1.onOpenGetUsersPage ~= nil then
            u72 = false

            if a1.target.universeId ~= nil then
                u72 = a1.target.universeId ~= 0
            end
        end
    end

    local v7 = nil

    if FFlagEnableBuildAdPromotion then
        v7 = useGetAdCampaignEligibility(if not u72 then nil else a1.target.universeId)
    end

    local u89 = false

    if v7 ~= nil then
        u89 = v7.userEligible == true
    end

    local u99 = false

    if v7 ~= nil then
        u99 = false

        if v7.universeEligible == true then
            u99 = a1.isUniversePublic == true
        end
    end

    local u104 = adCampaignEligibilityUtils.freeCreditsRemaining(v7)
    local v8 = false

    if a1.target.universeId == nil then
        v8 = u319
    end

    local u293 = true

    if a1.isDisabled ~= true then
        u293 = false

        if a1.target.universeId == nil then
            u293 = not v8
        end
    end

    local u127 = a1.hasPublishedTurn == true
    local canPublish = FFlagBuildExperienceSuggestedContentRating

    if canPublish then
        canPublish = false

        if a1.hasPublishAttention == true then
            canPublish = not u293

            if canPublish then
                canPublish = true

                if u304 ~= nil then
                    canPublish = u304.canPublish

                    if canPublish then
                        canPublish = u304.canEdit
                    end
                end
            end
        end
    end

    local useMemo = React.useMemo
    local v9 = {
        a1.target.universeId,
        a1.target.placeId,
        a1.target.sessionId,
        u803.audience,
        a1.target.isNewGameTarget,
        u127,
        a1.hasPublishedVersion,
        u72,
        u89,
        u99,
        u104,
    }
    local u203 = useMemo(
        function()
            -- Line: 184
            -- upvalues: a1 (val), u803 (val), u127 (val), u72 (val), u89 (val), u99 (val), u104 (val)
            if a1.target.universeId == nil then
                return nil
            end

            return {
                universeId = a1.target.universeId,
                placeId = a1.target.placeId,
                sessionId = a1.target.sessionId,
                shareAudience = u803.audience,
                isNewGameTarget = a1.target.isNewGameTarget,
                hasPublishedTurn = u127,
                hasPublishedVersion = a1.hasPublishedVersion == true,
                canOpenGetUsers = u72,
                getUsersUserEligible = u89,
                getUsersUniverseEligible = u99,
                getUsersFreeCreditsRemaining = u104,
            }
        end,
        v9
    )
    local u298 = a1.store.useItems(u203)
    v9 = {}

    if u203 ~= nil then
        local id, text
        local v10 = nil
        local v11 = nil

        for i, j in u298, v10, v11 do
            v1 = nil
            v2 = nil

            for k, n in j.items, v1, v2 do
                id = n.id
                text = if n.getText == nil then n.text else n.getText(u203)
                v9[id] = text
                v3 = if n.getTrailingText == nil then nil else n.getTrailingText(u203)

                if v3 ~= nil then
                    v9[n.id .. ":trailing"] = v3
                end
            end
        end
    end

    local u274 = useLocalization(v9)
    local u283 = useCreatorCreditMenuItem({onOpenCreatorCreditPage = a1.onOpenCreatorCreditPage})

    local function getItemText(a1) -- Line: 234; upvalues: u274 (val)
        return u274[a1.id]
    end

    local function getItemTrailing(a1) -- Line: 240; upvalues: u203 (val), u274 (val), BadgeVariant (upval)
        if a1.getTrailingText == nil or a1.getTrailingText(u203) == nil then
            return nil
        end

        return {
            type = "Badge",
            text = u274[a1.id .. ":trailing"],
            variant = BadgeVariant.Standard,
        }
    end

    local v12 = (function()
        -- Line: 252
        -- upvalues: u293 (val), u203 (val), u298 (val), u304 (ref), u274 (val)
        -- upvalues: FFlagBuildExperienceSuggestedContentRating (upval), canPublish (val)
        -- upvalues: StatusIndicatorVariant (upval), BadgeVariant (upval), u319 (val), u283 (val)
        local v1 = {}

        if not u293 then
            if u203 ~= nil then
                local v2, v3, v4, v5, v6, v7
                local v8 = nil
                local v9 = nil

                for i, j in u298, v8, v9 do
                    v5 = {items = {}}
                    v6 = nil
                    v7 = nil

                    for k, n in j.items, v6, v7 do
                        v4 = u304
                        v2 = if if v4 == nil then
                            true
                        else
                            if n.requiredPermission ~= nil then v4[n.requiredPermission] else true then
                            if n.isDisabled == nil then nil else n.isDisabled(u203)
                        else
                            true
                        v3 = {
                            id = n.id,
                            text = u274[n.id],
                            icon = n.icon,
                            isDisabled = v2,
                        }
                        v3.trailing = if not FFlagBuildExperienceSuggestedContentRating or not canPublish then
                            if n.getTrailingText == nil then
                                nil
                            else
                                if n.getTrailingText(u203) ~= nil then
                                    {
                                        type = "Badge",
                                        text = u274[n.id .. ":trailing"],
                                        variant = BadgeVariant.Standard,
                                    }
                                else
                                    nil
                        else
                            if n.id == "publish" then
                                {
                                    type = "StatusIndicator",
                                    variant = StatusIndicatorVariant.Emphasis,
                                }
                            else
                                if n.getTrailingText == nil then
                                    nil
                                else
                                    if n.getTrailingText(u203) ~= nil then
                                        {
                                            type = "Badge",
                                            text = u274[n.id .. ":trailing"],
                                            variant = BadgeVariant.Standard,
                                        }
                                    else
                                        nil

                        table.insert(v5.items, v3)
                    end

                    table.insert(v1, v5)
                end
            end

            if u319 then
                table.insert(
                    v1,
                    {items = {u283.item}}
                )
            end
        end

        return v1
    end)()
    local useCallback = React.useCallback
    local v13 = {}
    local onActivated = a1.onActivated
    local target_2 = if not FFlagBuildExperienceOverflowMenuTelemetry then nil else a1.target
    v13[1] = u293
    v13[2] = onActivated
    v13[3] = if not FFlagBuildExperienceOverflowMenuTelemetry then nil else u342
    v13[4] = target_2
    v1 = useCallback(
        function()
            -- Line: 296
            -- upvalues: u293 (val), UserInputService (upval), FFlagBuildExperienceOverflowMenuTelemetry (upval)
            -- upvalues: u342 (val), sendOverflowMenuEvent (upval), a1 (val), u360 (val)
            if u293 then
                return
            end

            local FocusedTextBox = UserInputService:GetFocusedTextBox()

            if FocusedTextBox then
                FocusedTextBox:ReleaseFocus()
            end

            if FFlagBuildExperienceOverflowMenuTelemetry and not u342 then
                sendOverflowMenuEvent("OVERFLOW_MENU_OPEN", a1.target)
            end

            u360(function(a1) -- Line: 307
                return not a1
            end)

            if a1.onActivated then
                a1.onActivated()
            end
        end,
        v13
    )
    v2 = React.useCallback(
        function() -- Line: 322; upvalues: u360 (val)
            u360(false)
        end,
        {}
    )
    local useCallback_3 = React.useCallback
    v3 = {}
    local onAction = a1.onAction
    local onOpenGetUsersPage = a1.onOpenGetUsersPage
    local target_3 = if not FFlagBuildExperienceOverflowMenuTelemetry then nil else a1.target
    v3[1] = u298
    v3[2] = u203
    v3[3] = u423
    v3[4] = onAction
    v3[5] = onOpenGetUsersPage
    v3[6] = onShare
    v3[7] = u477
    v3[8] = u319
    v3[9] = u283
    v3[10] = target_3
    v13 = useCallback_3(
        function(a1_2)
            -- Line: 327
            -- upvalues: UserInputService (upval), FFlagBuildExperienceOverflowMenuTelemetry (upval)
            -- upvalues: sendOverflowMenuEvent (upval), a1 (val), u319 (val), u283 (val), u360 (val), u203 (val)
            -- upvalues: u298 (val), FFlagBuildExperienceMonetizationNativeUI (upval), u423 (val), u68 (upval)
            -- upvalues: LocalizationStrings (upval), releaseAnyFocus (upval), u443 (val)
            -- upvalues: FFlagBuildExperiencePrivateInvites (upval), onShare (val), u477 (val), u494 (val)
            -- upvalues: leaveExperience (upval)
            local v1
            local FocusedTextBox = UserInputService:GetFocusedTextBox()

            if FocusedTextBox then
                FocusedTextBox:ReleaseFocus()
            end

            if FFlagBuildExperienceOverflowMenuTelemetry then
                sendOverflowMenuEvent("OVERFLOW_MENU_ITEM_CLICK", a1.target, (tostring(a1_2)))
            end

            if u319 and u283 ~= nil and a1_2 == u283.item.id then
                u283.activate()
                u360(false)

                return
            end

            if u203 == nil then
                return
            end

            local v2 = nil
            local v3 = nil

            for i, j in u298, v2, v3 do
                for k, n in j.items do
                    if n.id == v4 then
                        v1 = if not n.onActivated then nil else n.onActivated(u203)

                        if v1 ~= nil then
                            if v1.type ~= "openPage" then
                                if v1.type ~= "openInvitePicker" then
                                    if v1.type ~= "openInviteManagement" then
                                        if v1.type ~= "openGetUsers" then
                                            if v1.type == "openVersionHistory" then
                                                releaseAnyFocus()
                                                u443(true)
                                            elseif v1.type ~= "share" then
                                                if v1.type == "confirmFriendsShare" then
                                                    u494(v1.placeId)
                                                elseif v1.type == "leaveExperience" then
                                                    u360(false)
                                                    leaveExperience()

                                                    return
                                                end
                                            elseif FFlagBuildExperiencePrivateInvites then
                                                onShare()
                                            elseif v1.placeId ~= nil then
                                                u477(v1.placeId)
                                            end
                                        elseif a1.onOpenGetUsersPage then
                                            a1.onOpenGetUsersPage()
                                        end
                                    elseif a1.onAction then
                                        a1.onAction(v1)
                                    end
                                elseif a1.onAction then
                                    a1.onAction(v1)
                                end
                            elseif v1.page ~= "monetization" then
                                if a1.onAction then
                                    a1.onAction(v1)
                                end
                            elseif not FFlagBuildExperienceMonetizationNativeUI then
                                u423(
                                    u68({universeId = u203.universeId}),
                                    LocalizationStrings.GAME_CONFIGURATION_CREATOR_HUB
                                )
                            elseif a1.onAction then
                                a1.onAction(v1)
                            end
                        end

                        u360(false)

                        return
                    end
                end
            end
        end,
        v3
    )
    local v14 = React.useCallback(
        function() -- Line: 410; upvalues: u443 (val)
            u443(false)
        end,
        {}
    )

    if not FFlagBuildPublishSheetReturnOnBack then
        v3 = nil
    else
        local useCallback_5 = React.useCallback
        v4 = {a1.onAction}
        v3 = useCallback_5(
            function() -- Line: 416; upvalues: u443 (val), a1 (val)
                u443(false)

                if a1.onAction then
                    a1.onAction({
                        type = "openPage",
                        page = "publish",
                        onReturn = function() -- Line: 422; upvalues: u443 (upval)
                            u443(true)
                        end,
                    })
                end
            end,
            v4
        )
    end

    local v15 = {u822, u477}
    local v16 = React.useCallback(
        function() -- Line: 431; upvalues: u822 (val), u494 (val), u477 (val)
            u494(nil)

            if u822 ~= nil then
                u477(u822)
            end
        end,
        v15
    )
    v4 = React.useCallback(
        function() -- Line: 439; upvalues: u494 (val)
            u494(nil)
        end,
        {}
    )

    if not v6 or a1.target.placeId == nil then
        v15 = nil
    else
        local createElement = React.createElement
        local v17 = {
            isOpen = true,
            testId = "build-version-history",
            universeId = a1.target.universeId,
            placeId = a1.target.placeId,
            sessionId = a1.target.sessionId,
            onClose = v14,
            onAgentRollbackStarted = v14,
        }
        v17.onOpenPublish = if not FFlagBuildPublishSheetReturnOnBack then
            nil
        else
            if a1.onAction == nil then nil else v3
        v15 = createElement(VersionHistoryContainer, v17)
    end

    local v18 = React.createElement(
        IconButton,
        {
            isCircular = true,
            testId = "build-header-overflow-button",
            icon = a1.icon,
            variant = ButtonVariant.Utility,
            size = InputSize.Medium,
            isDisabled = u293,
            onActivated = v1,
        }
    )
    local createElement_3 = React.createElement
    local Fragment = React.Fragment
    local v19 = {}
    local createElement_4 = React.createElement
    local v20 = {}
    local v21 = u342 and not u293
    v20.isOpen = v21
    v20.items = v12
    v20.side = PopoverSide.Bottom
    v20.size = InputSize.Large
    v20.align = PopoverAlign.End
    v20.onPressedOutside = v2
    v20.onActivated = v13
    v20.LayoutOrder = a1.layoutOrder
    v20.width = UDim.new(0, v5)

    if not FFlagBuildExperienceSuggestedContentRating then
        v21 = v18
    else
        v21 = React.createElement(
            View,
            {tag = "auto-xy"},
            {
                Button = v18,
                PublishAttention = if not canPublish then
                    nil
                else
                    React.createElement(
                        StatusIndicator,
                        {
                            ZIndex = 2,
                            testId = "build-header-overflow-button.PublishAttention",
                            variant = StatusIndicatorVariant.Emphasis,
                            AnchorPoint = Vector2.new(1, 0),
                            Position = UDim2.fromScale(1, 0),
                        }
                    ),
            }
        )
    end

    v19.Menu = createElement_4(Menu, v20, v21)
    v19.ShareOverlays = if not FFlagBuildExperiencePrivateInvites then
        nil
    else
        React.createElement(
            ExperienceShareOverlays,
            {
                activeDialog = u803.activeDialog,
                hasShareError = u803.hasShareError,
                onCancel = u803.onCancelDialog,
                onConfirmFriends = u803.onConfirmFriends,
                onConfirmPlaytesters = u803.onConfirmPlaytesters,
            }
        )
    v19.FriendsOnlyShareDialog = if FFlagBuildExperiencePrivateInvites or u822 == nil then
        nil
    else
        React.createElement(
            FriendsOnlyShareDialog,
            {onCancel = v4, onShare = v16}
        )
    v19.VersionHistory = v15

    return (createElement_3(Fragment, nil, v19))
end