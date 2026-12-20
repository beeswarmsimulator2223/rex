-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.AvatarExperienceProfilePictureEditor.AvatarExperienceProfilePictureEditor.Hooks.useEditProfileImageEmotes
-- Decompile time: 3.35 ms

local AvatarExperienceProfilePictureEditor = script:FindFirstAncestor("AvatarExperienceProfilePictureEditor")
local Parent = AvatarExperienceProfilePictureEditor.Parent
local React = require(Parent.React)
local useRealtimeEvent = require(Parent.RealtimeDelivery).useRealtimeEvent
local Localization = require(Parent.Localization)
local useOwnedEmotes = require(AvatarExperienceProfilePictureEditor.Hooks.useOwnedEmotes)
local useRecommendedEmotes = require(AvatarExperienceProfilePictureEditor.Hooks.useRecommendedEmotes)
local TextKeys = require(AvatarExperienceProfilePictureEditor.Common.TextKeys)
local useEditProfileImageActions = require(AvatarExperienceProfilePictureEditor.Context.EditProfileImageActionsContext).useEditProfileImageActions

return function(a1)
    -- Line: 35
    -- upvalues: useEditProfileImageActions (val), useOwnedEmotes (val), useRecommendedEmotes (val), React (val)
    -- upvalues: useRealtimeEvent (val), Localization (val), TextKeys (val)
    -- types: a1: table
    local u40
    local u2 = useEditProfileImageActions()
    local u4 = useOwnedEmotes()
    local v1 = useRecommendedEmotes()
    local emoteItems = u4.emoteItems
    local recommendedEmotes = v1.recommendedEmotes
    local useCallback = React.useCallback
    local v2 = {recommendedEmotes, u4.markEmoteOwned}
    local u15 = useCallback(
        function(a1) -- Line: 43; upvalues: recommendedEmotes (val), u4 (val); types: a1: string
            local label = nil

            for i, j in recommendedEmotes do
                if j.id == a1 then
                    label = j.label
                    break
                end
            end

            u4.markEmoteOwned(a1, label)
        end,
        v2
    )
    local v3 = {u15}

    useRealtimeEvent(
        "AvatarAssetOwnershipNotifications",
        "Grant",
        function(a1) -- Line: 60; upvalues: u15 (val)
            if (tostring(a1.AssetTypeId))
                == tostring(Enum.AvatarAssetType.EmoteAnimation.Value) then
                u15((tostring(a1.AssetId)))
            end
        end,
        v3
    )

    local v4 = {emoteItems}
    local v5 = React.useMemo(
        function() -- Line: 66; upvalues: emoteItems (val)
            local v1 = {}

            for i, j in emoteItems do
                v1[j.id] = true
            end

            return v1
        end,
        v4
    )
    local v6 = {recommendedEmotes}
    v2 = React.useMemo(
        function() -- Line: 73; upvalues: recommendedEmotes (val)
            local v1 = {}

            for i, j in recommendedEmotes do
                v1[j.id] = true
            end

            return v1
        end,
        v6
    )
    local selectedEmoteId = a1.selectedEmoteId

    if not selectedEmoteId then
        u40 = false
    else
        u40 = false

        if v5[selectedEmoteId] ~= true then
            u40 = v2[selectedEmoteId] == true
        end
    end

    local useEffect = React.useEffect
    local v7 = {selectedEmoteId, u40, u2.onPrepareRecommendedEmotePurchase}

    useEffect(
        function() -- Line: 85; upvalues: selectedEmoteId (val), u40 (val), u2 (val)
            if selectedEmoteId and u40 then
                u2.onPrepareRecommendedEmotePurchase(selectedEmoteId)
            end
        end,
        v7
    )

    return {
        ownedEmotes = emoteItems,
        recommendedEmotes = recommendedEmotes,
        isLoading = u4.isLoading,
        hasError = u4.hasError,
        hasMoreEmotes = u4.hasMoreEmotes,
        isLoadingMoreEmotes = u4.isLoadingMoreEmotes,
        hasLoadMoreError = u4.hasLoadMoreError,
        onRetry = u4.refetch,
        onMoreEmotes = u4.onMoreEmotes,
        isRecommendedEmoteSelected = u40,
        freeLabel = (Localization.Hooks.useLocalization({free = TextKeys.Free})).free,
    }
end