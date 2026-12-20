-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.AvatarExperienceGifting.AvatarExperienceGifting.Components.AvatarItemGiftReviewSheet.useAvatarItemGiftReviewSheetViewModel
-- Decompile time: 2.24 ms

local AvatarExperienceGifting = script:FindFirstAncestor("AvatarExperienceGifting")
local Parent = AvatarExperienceGifting.Parent
local React = require(Parent.React)
local AvatarExperienceNavigation = require(Parent.AvatarExperienceNavigation)
local useNavigation = require(Parent.Navigation).useNavigation

require(script.Parent.AvatarItemGiftReviewSheetPlaceholderView)

local buildGiftItem = require(AvatarExperienceGifting.Utils.buildGiftItem)
require(AvatarExperienceGifting.Types.GiftSendFlowNavigationOverrides)

local closeGiftSendFlow = AvatarExperienceNavigation.Utils.closeGiftSendFlow
local useAvatarRoute = AvatarExperienceNavigation.AvatarRoute.Hooks.useAvatarRoute

return function(a1)
    -- Line: 19
    -- upvalues: useNavigation (val), useAvatarRoute (val), React (val), buildGiftItem (val), closeGiftSendFlow (val)
    local u2 = useNavigation()
    local v1 = useAvatarRoute()
    local collectibleItemId = u2.getParam("collectibleItemId")
    local recipientId = u2.getParam("recipientId")
    local v2 = {collectibleItemId}
    local v3 = React.useMemo(
        function() -- Line: 26; upvalues: buildGiftItem (upval), collectibleItemId (val)
            return buildGiftItem(collectibleItemId)
        end,
        v2
    )
    local goBack = if not a1 then nil else a1.goBack
    local v4 = {u2, goBack}
    v2 = React.useCallback(
        function() -- Line: 31; upvalues: goBack (val), u2 (val)
            if goBack then
                goBack()
                return
            end

            u2.pop()
        end,
        v4
    )
    local closeSendFlow = if not a1 then nil else a1.closeSendFlow
    local v5 = {u2, closeSendFlow}
    v4 = React.useCallback(
        function() -- Line: 40; upvalues: closeSendFlow (val), closeGiftSendFlow (upval), u2 (val)
            if closeSendFlow then
                closeSendFlow()
                return
            end

            closeGiftSendFlow(u2)
        end,
        v5
    )
    local isVisible = v1.isVisible and v1.current.key == u2.state.key
    v5 = {}
    local v6 = false

    if v3 ~= nil then
        v6 = false

        if recipientId ~= nil then
            v6 = isVisible
        end
    end

    v5.isVisible = v6
    v5.onBack = v2
    v5.onClose = v4

    return v5
end