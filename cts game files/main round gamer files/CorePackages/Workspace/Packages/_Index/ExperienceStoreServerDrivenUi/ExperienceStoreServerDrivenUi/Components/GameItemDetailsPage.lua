-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.ExperienceStoreServerDrivenUi.ExperienceStoreServerDrivenUi.Components.GameItemDetailsPage
-- Decompile time: 5.00 ms

local ExperienceStoreServerDrivenUi = script:FindFirstAncestor("ExperienceStoreServerDrivenUi")
local Parent = ExperienceStoreServerDrivenUi.Parent
local Foundation = require(Parent.Foundation)

require(Parent.Navigation)

local React = require(Parent.React)
local SduiSharedUtilities = require(Parent.SduiSharedUtilities)
local CompositionTags = (require(Parent.AppComposition)).CompositionTags
local FFlagSduiPageEntryUseSharedHooks = require(Parent.SharedFlags).FFlagSduiPageEntryUseSharedHooks
local FFlagSduiToggleGamePassVote = require(Parent.SharedFlags).FFlagSduiToggleGamePassVote
local SduiLoadTimer = SduiSharedUtilities.SduiLoadTimer
local getSduiPageEntrySnackbarStore = SduiSharedUtilities.getSduiPageEntrySnackbarStore
local SduiPageEntryPoint = SduiSharedUtilities.SduiPageEntryPoint
local SduiFeatureEntryPoint = SduiSharedUtilities.SduiFeatureEntryPoint
local fetchGameItemDetailsPageIfNeeded = require(ExperienceStoreServerDrivenUi.Api.fetchGameItemDetailsPageIfNeeded)
local getGameItemDetailsPageKey = require(ExperienceStoreServerDrivenUi.Utils.getGameItemDetailsPageKey)
local refreshStoreForGameItem = require(ExperienceStoreServerDrivenUi.Utils.refreshStoreForGameItem)

require(ExperienceStoreServerDrivenUi.Utils.GameItemType)

local function getFromPropsOrNavigationParams(a1, a2) -- Line: 44; types: a1: table, a2: string
    return a1[a2] or a1.navigation and a1.navigation.getParam(a2)
end

return React.memo(function(a1)
    -- Line: 48
    -- upvalues: getGameItemDetailsPageKey (val), React (val), SduiLoadTimer (val), FFlagSduiToggleGamePassVote (val)
    -- upvalues: getSduiPageEntrySnackbarStore (val), fetchGameItemDetailsPageIfNeeded (val)
    -- upvalues: refreshStoreForGameItem (val), Foundation (val), CompositionTags (val), SduiPageEntryPoint (val)
    -- upvalues: FFlagSduiPageEntryUseSharedHooks (val), SduiFeatureEntryPoint (val)
    -- types: a1: table
    local v1
    local itemType = a1.itemType

    if not itemType then
        itemType = a1.navigation

        if itemType then
            itemType = a1.navigation.getParam("itemType")
        end
    end

    local itemId = a1.itemId

    if not itemId then
        itemId = a1.navigation

        if itemId then
            itemId = a1.navigation.getParam("itemId")
        end
    end

    local universeId = a1.universeId

    if not universeId then
        universeId = a1.navigation

        if universeId then
            universeId = a1.navigation.getParam("universeId")
        end
    end

    local u30 = if not itemType then
        ""
    else
        if not itemId then "" else getGameItemDetailsPageKey(itemType, itemId)
    local pageTimer = a1.pageTimer

    if not pageTimer then
        pageTimer = a1.navigation

        if pageTimer then
            pageTimer = a1.navigation.getParam("pageTimer")
        end
    end

    local v2 = {u30, pageTimer}
    local u49 = React.useMemo(
        function() -- Line: 55; upvalues: pageTimer (val), SduiLoadTimer (upval)
            return pageTimer or SduiLoadTimer.createLoadTimer("GameItemDetails")
        end,
        v2
    )

    if FFlagSduiToggleGamePassVote then
        v1 = {u30}
        React.useLayoutEffect(
            function() -- Line: 62; upvalues: u30 (val), getSduiPageEntrySnackbarStore (upval)
                if u30 ~= "" then
                    getSduiPageEntrySnackbarStore().hide(u30)
                end
            end,
            v1
        )
    end

    v1 = {itemType, itemId, universeId, u49}
    React.useEffect(
        function()
            -- Line: 69
            -- upvalues: itemType (val), itemId (val), universeId (val), fetchGameItemDetailsPageIfNeeded (upval)
            -- upvalues: u49 (val)
            if itemType and itemId and universeId then
                fetchGameItemDetailsPageIfNeeded(
                    {itemType = itemType, itemId = itemId, universeId = universeId},
                    u49
                )
            end
        end,
        v1
    )

    v1 = {itemType, itemId, universeId}
    React.useEffect(
        function()
            -- Line: 78
            -- upvalues: itemType (val), itemId (val), universeId (val), refreshStoreForGameItem (upval)
            return function()
                -- Line: 79
                -- upvalues: itemType (upval), itemId (upval), universeId (upval), refreshStoreForGameItem (upval)
                if itemType and itemId and universeId then
                    refreshStoreForGameItem({itemType = itemType, itemId = itemId, universeId = universeId})
                end
            end
        end,
        v1
    )

    v1 = {itemType, itemId, universeId}
    local v3 = React.useCallback(
        function()
            -- Line: 86
            -- upvalues: itemType (val), itemId (val), universeId (val), SduiLoadTimer (upval)
            -- upvalues: fetchGameItemDetailsPageIfNeeded (upval)
            if itemType and itemId and universeId then
                local GameItemDetails = SduiLoadTimer.createLoadTimer("GameItemDetails")
                GameItemDetails.start("refresh")

                ;(fetchGameItemDetailsPageIfNeeded(
                    {itemType = itemType, itemId = itemId, universeId = universeId},
                    GameItemDetails,
                    true
                )):finally(function() -- Line: 95; upvalues: GameItemDetails (val)
                    GameItemDetails.logRefreshComplete()
                end)
            end
        end,
        v1
    )

    if itemType ~= nil and itemId ~= nil and universeId ~= nil then
        return React.createElement(
            Foundation.View,
            {
                tag = ("col align-x-center size-full bg-surface-0 %*"):format(CompositionTags.Layout.Detail),
            },
            {
                Page = React.createElement(
                    Foundation.View,
                    {tag = "fill size-full-0", LayoutOrder = 1},
                    {
                        EntryPoint = React.createElement(
                            SduiPageEntryPoint,
                            {
                                appPage = "GameItemDetails",
                                includeNavigationHeaderBar = true,
                                navButtonType = "close",
                                snackbarPortalLayoutOrder = 2147483647,
                                configKey = u30,
                                identifier = if not FFlagSduiPageEntryUseSharedHooks then
                                    ("%*_game_item_details_feed"):format(u30)
                                else
                                    "game_item_details_feed",
                                pageTimer = u49,
                                refresh = v3,
                                contentTag = CompositionTags.ContentRegion.Body,
                                layoutTag = CompositionTags.Layout.Detail,
                            }
                        ),
                    }
                ),
                ActionBar = React.createElement(
                    Foundation.View,
                    {
                        LayoutOrder = 2,
                        tag = ("size-full-0 auto-y %*"):format(CompositionTags.ContentRegion.Body),
                    },
                    {
                        EntryPoint = React.createElement(
                            SduiFeatureEntryPoint,
                            {
                                appPage = "GameItemDetails",
                                identifier = "game_item_details_action_bar",
                                shouldDisplayError = false,
                                shouldDisplayLoading = false,
                                configKey = u30,
                            }
                        ),
                    }
                ),
            }
        )
    end

    return nil
end)