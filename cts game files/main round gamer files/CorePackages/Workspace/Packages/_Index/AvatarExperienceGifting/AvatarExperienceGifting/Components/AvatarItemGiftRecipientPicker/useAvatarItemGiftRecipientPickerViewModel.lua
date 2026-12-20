-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.AvatarExperienceGifting.AvatarExperienceGifting.Components.AvatarItemGiftRecipientPicker.useAvatarItemGiftRecipientPickerViewModel
-- Decompile time: 6.81 ms

local AvatarExperienceGifting = script:FindFirstAncestor("AvatarExperienceGifting")
local Parent = AvatarExperienceGifting.Parent
local React = require(Parent.React)
local AvatarExperienceCommon = require(Parent.AvatarExperienceCommon)
local AvatarExperienceNavigation = require(Parent.AvatarExperienceNavigation)
local Foundation = require(Parent.Foundation)
local Gifting = require(Parent.Gifting)
local useNavigation = require(Parent.Navigation).useNavigation

require(script.Parent.AvatarItemGiftRecipientPickerView)

local buildGiftItem = require(AvatarExperienceGifting.Utils.buildGiftItem)
require(AvatarExperienceGifting.Types.GiftSendFlowNavigationOverrides)

local AvatarScreen = AvatarExperienceNavigation.Enums.AvatarScreen
local closeGiftSendFlow = AvatarExperienceNavigation.Utils.closeGiftSendFlow
local debounce = AvatarExperienceCommon.Utils.debounce
local useAvatarRoute = AvatarExperienceNavigation.AvatarRoute.Hooks.useAvatarRoute
local useTokens = Foundation.Hooks.useTokens
local Constants = Gifting.Constants
local GiftState = Gifting.Enums.GiftState
local useGiftRecipients = Gifting.Hooks.useGiftRecipients
local RecipientPickerStrings = Constants.RecipientPickerStrings

return function(a1)
    -- Line: 33
    -- upvalues: useNavigation (val), useAvatarRoute (val), useTokens (val), React (val), buildGiftItem (val)
    -- upvalues: closeGiftSendFlow (val), AvatarScreen (val), debounce (val), useGiftRecipients (val), GiftState (val)
    -- upvalues: RecipientPickerStrings (val), Gifting (val)
    local u45
    local u2 = useNavigation()
    local v1 = useAvatarRoute()
    local v2 = useTokens()
    local collectibleItemId = u2.getParam("collectibleItemId")
    local v3 = {collectibleItemId}
    local u15 = React.useMemo(
        function() -- Line: 42; upvalues: buildGiftItem (upval), collectibleItemId (val)
            return buildGiftItem(collectibleItemId)
        end,
        v3
    )
    local v4 = {u15}
    local v5 = React.useMemo(
        function() -- Line: 46; upvalues: u15 (val)
            if u15 ~= nil then
                return {u15}
            end

            return nil
        end,
        v4
    )
    local closeSendFlow = if not a1 then nil else a1.closeSendFlow
    local v6 = {u2, closeSendFlow}
    v4 = React.useCallback(
        function() -- Line: 51; upvalues: closeSendFlow (val), closeGiftSendFlow (upval), u2 (val)
            if closeSendFlow then
                closeSendFlow()
                return
            end

            closeGiftSendFlow(u2)
        end,
        v6
    )
    local v7 = {u2, collectibleItemId}
    local u40 = React.useCallback(
        function(a1)
            -- Line: 59
            -- upvalues: u2 (val), AvatarScreen (upval), collectibleItemId (val)
            -- types: a1: number
            u2.navigate(
                AvatarScreen.SendGiftReview,
                {collectibleItemId = collectibleItemId, recipientId = a1}
            )
        end,
        v7
    )
    v6, u45 = React.useState("")
    local v8, u50 = React.useState("")
    local u55 = React.useMemo(
        function() -- Line: 68; upvalues: debounce (upval), u50 (val)
            return debounce(u50, 0.25)
        end,
        {}
    )
    local v9 = {u55}
    local v10 = React.useCallback(
        function(a1) -- Line: 71; upvalues: u45 (val), u55 (val); types: a1: string
            u45(a1)
            u55(a1)
        end,
        v9
    )
    local u66 = useGiftRecipients(v5, v8)
    local useMemo_4 = React.useMemo
    local v11 = {u66.recipients}
    local u72 = useMemo_4(
        function() -- Line: 78; upvalues: u66 (val)
            local v1 = {}

            for i, j in u66.recipients do
                table.insert(
                    v1,
                    {
                        isAvailable = true,
                        userId = tostring(j.userId),
                        displayName = j.displayName,
                        username = j.username,
                    }
                )
            end

            return v1
        end,
        v11
    )
    local v12 = {u40}
    local v13 = React.useCallback(
        function(a1) -- Line: 91; upvalues: u40 (val); types: a1: string
            local v1 = tonumber(a1)

            if v1 == nil then
                return
            end

            u40(v1)
        end,
        v12
    )
    local useMemo_5 = React.useMemo
    local v14 = {u66.isLoading, u66.hasFailed, u66.retry, u72}
    v11 = useMemo_5(
        function() -- Line: 99; upvalues: u66 (val), GiftState (upval), RecipientPickerStrings (upval), u72 (val)
            if u66.isLoading then
                return {state = GiftState.Loading}
            end

            if u66.hasFailed then
                return {
                    state = GiftState.Error,
                    titleText = RecipientPickerStrings.ErrorTitle,
                    bodyText = RecipientPickerStrings.ErrorBody,
                    retryLabel = RecipientPickerStrings.RetryLabel,
                    onRetry = u66.retry,
                }
            end

            if #u72 == 0 then
                return {
                    state = GiftState.Empty,
                    titleText = RecipientPickerStrings.EmptyTitle,
                    bodyText = RecipientPickerStrings.EmptyBody,
                }
            end

            return nil
        end,
        v14
    )
    local useMemo_6 = React.useMemo
    local v15 = {u66.recipients}
    v12 = useMemo_6(
        function() -- Line: 126; upvalues: u66 (val), Gifting (upval), RecipientPickerStrings (upval)
            local v1 = 0

            for i, j in u66.recipients do
                if j.userRelationship == Gifting.Enums.UserRelationship.Friend then
                    v1 = v1 + 1
                end
            end

            return string.format(RecipientPickerStrings.FriendsSectionTitleFormat, v1)
        end,
        v15
    )
    local isVisible = v1.isVisible and v1.current.key == u2.state.key
    v15 = {}
    local v16 = false

    if u15 ~= nil then
        v16 = isVisible
    end

    v15.isVisible = v16
    v16 = {
        isOpen = true,
        titleText = RecipientPickerStrings.SheetTitle,
        searchPlaceholder = RecipientPickerStrings.SearchPlaceholder,
        searchText = v6,
    }
    local hasFailed = u66.hasFailed and v8 == ""
    v16.isSearchVisible = not hasFailed
    v16.onSearchChanged = v10
    v16.sectionTitle = v12
    v16.rows = u72
    v16.state = v11
    v16.onRecipientSelected = v13
    v16.unavailableLabel = RecipientPickerStrings.UnavailableLabel
    v16.avatarBackgroundStyle = v2.Color.Shift.Shift_200
    v16.onClose = v4
    v15.pickerProps = v16

    return v15
end