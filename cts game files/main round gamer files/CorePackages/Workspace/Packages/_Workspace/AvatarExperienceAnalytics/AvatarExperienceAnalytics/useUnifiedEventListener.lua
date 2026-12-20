-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AvatarExperienceAnalytics.AvatarExperienceAnalytics.useUnifiedEventListener
-- Decompile time: 48.01 ms

local AvatarExperienceAnalytics = script:FindFirstAncestor("AvatarExperienceAnalytics")
local Parent = AvatarExperienceAnalytics.Parent
local CollectionService = game:GetService("CollectionService")
local React = require(Parent.React)
local Cryo = require(Parent.Cryo)
local sendUnifiedEventLogForInstance = require(script.Parent.sendUnifiedEventLogForInstance)
local UnifiedEventLogConstants = require(script.Parent.UnifiedEventLogConstants)
local UnifiedEventLogEnums = require(script.Parent.UnifiedEventLogEnums)

require(script.Parent.Generated.UnifiedEventTypes)

local resolveClickSurface = require(script.Parent.resolveClickSurface)
local applyClickStampFieldOverrides = require(script.Parent.applyClickStampFieldOverrides)
local UnifiedEventLoggingUtils = require(AvatarExperienceAnalytics.Utils.UnifiedEventLoggingUtils)
local getDeferredPurchaseSourceTile = require(AvatarExperienceAnalytics.Utils.getDeferredPurchaseSourceTile)
local UnifiedSelectionListStore = require(AvatarExperienceAnalytics.Store.UnifiedSelectionListStore)
local LastDeferredSingleItemStore = require(AvatarExperienceAnalytics.Store.LastDeferredSingleItemStore)
local CartIdService = require(AvatarExperienceAnalytics.Lib.CartIdService)
local AvatarExperienceCommon = require(Parent.AvatarExperienceCommon)
local useSelectorSignal = AvatarExperienceCommon.Hooks.useSelectorSignal
local selectSearchKeyword = AvatarExperienceCommon.State.Selectors.selectSearchKeyword
local AvatarExperienceNavigation = require(Parent.AvatarExperienceNavigation)

require(Parent.AvatarExperienceModel)
require(Parent.Signals)
require(Parent.UnifiedEventEnums)

local useAvatarRoute = AvatarExperienceNavigation.AvatarRoute.Hooks.useAvatarRoute
local AvatarScreenProperties = AvatarExperienceNavigation.AvatarRoute.AvatarScreenProperties
local UnifiedLoggingSurface = AvatarExperienceNavigation.Enums.UnifiedLoggingSurface
local AvatarExperienceFlags = require(Parent.AvatarExperienceFlags)
local FFlagAXMISEnableMultiShoppingUnifiedEvents = AvatarExperienceFlags.FFlagAXMISEnableMultiShoppingUnifiedEvents
local FFlagAXUnifiedImpressionsOnThumbnail = AvatarExperienceFlags.FFlagAXUnifiedImpressionsOnThumbnail
local FFlagAXFixSingleItemPurchaseWidgetLogging = AvatarExperienceFlags.FFlagAXFixSingleItemPurchaseWidgetLogging
local FFlagAXFixSearchPurchaseSurface = AvatarExperienceFlags.FFlagAXFixSearchPurchaseSurface
local FFlagAXSkipTapDetection = AvatarExperienceFlags.FFlagAXSkipTapDetection

local function markLastActivated(a1)
    -- Line: 38
    -- upvalues: CollectionService (val), UnifiedEventLogConstants (val)
    -- types: a1: userdata
    local LAST_ACTIVATED_TAG_NAME_3

    for i, j in (CollectionService:GetTagged(UnifiedEventLogConstants.LAST_ACTIVATED_TAG_NAME)) do
        LAST_ACTIVATED_TAG_NAME_3 = UnifiedEventLogConstants.LAST_ACTIVATED_TAG_NAME
        CollectionService:RemoveTag(j, LAST_ACTIVATED_TAG_NAME_3)
    end

    CollectionService:AddTag(a1, UnifiedEventLogConstants.LAST_ACTIVATED_TAG_NAME)
end

local function markSelectionListStatus(a1, a2, a3)
    -- Line: 49
    -- upvalues: FFlagAXMISEnableMultiShoppingUnifiedEvents (val), UnifiedEventLoggingUtils (val)
    -- upvalues: UnifiedEventLogConstants (val), FFlagAXFixSearchPurchaseSurface (val), resolveClickSurface (val)
    -- upvalues: UnifiedSelectionListStore (val)
    -- types: a1: userdata, a2: boolean, a3: table?
    local Attributes = a1:GetAttributes()

    if FFlagAXMISEnableMultiShoppingUnifiedEvents then
        for i, j in UnifiedEventLoggingUtils.getScreenSize(a1) do
            Attributes[UnifiedEventLogConstants.ATTRIBUTE_PREFIX .. i] = j
        end

        for k, n in UnifiedEventLoggingUtils.getElementSizeAndPosition(a1) do
            Attributes[UnifiedEventLogConstants.ATTRIBUTE_PREFIX .. k] = n
        end
    end

    if FFlagAXFixSearchPurchaseSurface and not a2 then
        local v1 = UnifiedEventLogConstants.ATTRIBUTE_PREFIX .. "surface"

        if Attributes[v1] == nil then
            local v2 = resolveClickSurface(a1, if not a3 then nil else a3.current)

            if v2 ~= nil then
                Attributes[v1] = v2
            end
        end
    end

    if a2 then
        UnifiedSelectionListStore.removeFromSelectionList(Attributes)
        return
    end

    UnifiedSelectionListStore.addToSelectionList(Attributes)
end

local function getChildButton(a1) -- Line: 94; types: a1: userdata?
    if not a1 then
        return nil
    end

    if not a1:IsA("TextButton") and not a1:IsA("ImageButton") and not a1:IsA("GuiButton") then
        for i, j in a1:GetDescendants() do
            if not a1:IsA("TextButton") and not a1:IsA("ImageButton") and not a1:IsA("GuiButton") then
                continue
            end

            return a1
        end

        return nil
    end

    return a1
end

local function AnalyticsMetadataSelector(a1) -- Line: 119; types: a1: table
    return a1.AvatarExperience.AnalyticsMetadata
end

local function v1(a1, a2)
    -- Line: 125
    -- upvalues: React (val), CollectionService (val), UnifiedEventLogConstants (val), getChildButton (val)
    -- upvalues: FFlagAXSkipTapDetection (val), markLastActivated (val)
    -- upvalues: FFlagAXMISEnableMultiShoppingUnifiedEvents (val), markSelectionListStatus (val)
    -- upvalues: FFlagAXFixSearchPurchaseSurface (val), FFlagAXFixSingleItemPurchaseWidgetLogging (val)
    -- upvalues: UnifiedEventLogEnums (val), getDeferredPurchaseSourceTile (val), UnifiedEventLoggingUtils (val)
    -- upvalues: LastDeferredSingleItemStore (val), Cryo (val), FFlagAXUnifiedImpressionsOnThumbnail (val)
    -- upvalues: resolveClickSurface (val), UnifiedLoggingSurface (val), AvatarScreenProperties (val)
    -- upvalues: CartIdService (val), applyClickStampFieldOverrides (val), sendUnifiedEventLogForInstance (val)
    -- types: a1: table?, a2: table?
    React.useEffect(
        function()
            -- Line: 127
            -- upvalues: CollectionService (upval), UnifiedEventLogConstants (upval), getChildButton (upval)
            -- upvalues: FFlagAXSkipTapDetection (upval), markLastActivated (upval)
            -- upvalues: FFlagAXMISEnableMultiShoppingUnifiedEvents (upval), markSelectionListStatus (upval)
            -- upvalues: FFlagAXFixSearchPurchaseSurface (upval), a2 (val)
            -- upvalues: FFlagAXFixSingleItemPurchaseWidgetLogging (upval), UnifiedEventLogEnums (upval)
            -- upvalues: getDeferredPurchaseSourceTile (upval), UnifiedEventLoggingUtils (upval)
            -- upvalues: LastDeferredSingleItemStore (upval), a1 (val), Cryo (upval)
            -- upvalues: FFlagAXUnifiedImpressionsOnThumbnail (upval), resolveClickSurface (upval)
            -- upvalues: UnifiedLoggingSurface (upval), AvatarScreenProperties (upval), CartIdService (upval)
            -- upvalues: applyClickStampFieldOverrides (upval), sendUnifiedEventLogForInstance (upval)
            local u0 = {}
            local InstanceAddedSignal = CollectionService:GetInstanceAddedSignal(UnifiedEventLogConstants.TAG_NAME)
            u0.instanceAdded = InstanceAddedSignal:Connect(function(a1_2)
                -- Line: 135
                -- upvalues: getChildButton (upval), FFlagAXSkipTapDetection (upval), UnifiedEventLogConstants (upval)
                -- upvalues: markLastActivated (upval), FFlagAXMISEnableMultiShoppingUnifiedEvents (upval)
                -- upvalues: markSelectionListStatus (upval), FFlagAXFixSearchPurchaseSurface (upval), a2 (upval)
                -- upvalues: FFlagAXFixSingleItemPurchaseWidgetLogging (upval), UnifiedEventLogEnums (upval)
                -- upvalues: getDeferredPurchaseSourceTile (upval), CollectionService (upval)
                -- upvalues: UnifiedEventLoggingUtils (upval), LastDeferredSingleItemStore (upval), a1 (upval)
                -- upvalues: Cryo (upval), FFlagAXUnifiedImpressionsOnThumbnail (upval), resolveClickSurface (upval)
                -- upvalues: UnifiedLoggingSurface (upval), AvatarScreenProperties (upval), CartIdService (upval)
                -- upvalues: applyClickStampFieldOverrides (upval), sendUnifiedEventLogForInstance (upval), u0 (ref)
                local v1 = getChildButton(a1_2)

                if v1 then
                    local v2 = v1.Activated:Connect(function()
                        -- Line: 138
                        -- upvalues: a1_2 (val), FFlagAXSkipTapDetection (upval), UnifiedEventLogConstants (upval)
                        -- upvalues: markLastActivated (upval), FFlagAXMISEnableMultiShoppingUnifiedEvents (upval)
                        -- upvalues: markSelectionListStatus (upval), FFlagAXFixSearchPurchaseSurface (upval)
                        -- upvalues: a2 (upval), FFlagAXFixSingleItemPurchaseWidgetLogging (upval)
                        -- upvalues: UnifiedEventLogEnums (upval), getDeferredPurchaseSourceTile (upval)
                        -- upvalues: CollectionService (upval), UnifiedEventLoggingUtils (upval)
                        -- upvalues: LastDeferredSingleItemStore (upval), a1 (upval), Cryo (upval)
                        -- upvalues: FFlagAXUnifiedImpressionsOnThumbnail (upval), resolveClickSurface (upval)
                        -- upvalues: UnifiedLoggingSurface (upval), AvatarScreenProperties (upval)
                        -- upvalues: CartIdService (upval), applyClickStampFieldOverrides (upval)
                        -- upvalues: sendUnifiedEventLogForInstance (upval)
                        local v1
                        local Attributes = a1_2:GetAttributes()

                        if FFlagAXSkipTapDetection
                            and Attributes[UnifiedEventLogConstants.SKIP_TAP_DETECTION] == true then
                            return
                        end

                        if Attributes[UnifiedEventLogConstants.HAS_DEFERRED_ACTION] then
                            markLastActivated(a1_2)
                        end

                        if FFlagAXMISEnableMultiShoppingUnifiedEvents
                            and Attributes[UnifiedEventLogConstants.HAS_DEFERRED_ACTION]
                            and Attributes[UnifiedEventLogConstants.IS_SELECTED] ~= nil then
                            local v2 = if not FFlagAXFixSearchPurchaseSurface then nil else a2
                            markSelectionListStatus(a1_2, Attributes[UnifiedEventLogConstants.IS_SELECTED], v2)
                        end

                        if FFlagAXFixSingleItemPurchaseWidgetLogging
                            and FFlagAXMISEnableMultiShoppingUnifiedEvents then
                            v1 = Attributes[UnifiedEventLogConstants.ATTRIBUTE_PREFIX .. "action"]

                            if v1 == UnifiedEventLogEnums.MarketplaceUnifiedAction.PURCHASE_ATTEMPT then
                                v1 = getDeferredPurchaseSourceTile(CollectionService:GetTagged(UnifiedEventLogConstants.TAG_NAME), a1_2, Attributes[UnifiedEventLogConstants.ATTRIBUTE_PREFIX .. "itemId"], Attributes[UnifiedEventLogConstants.ATTRIBUTE_PREFIX .. "itemType"])
                                    or a1_2
                                local Attributes_2 = v1:GetAttributes()

                                for i, j in UnifiedEventLoggingUtils.getScreenSize(v1) do
                                    Attributes_2[UnifiedEventLogConstants.ATTRIBUTE_PREFIX .. i] = j
                                end

                                for k, n in UnifiedEventLoggingUtils.getElementSizeAndPosition(v1) do
                                    Attributes_2[UnifiedEventLogConstants.ATTRIBUTE_PREFIX .. k] = n
                                end

                                LastDeferredSingleItemStore.setSnapshot(Attributes_2)
                            end
                        end

                        v1 = {}

                        if a1 then
                            v1 = Cryo.Dictionary.join(
                                a1.getAnalyticsMetadata(false),
                                {keyword = a1.getSearchKeyword(false)}
                            )
                        end

                        if FFlagAXUnifiedImpressionsOnThumbnail then
                            local Attribute = a1_2:GetAttribute(UnifiedEventLogConstants.ATTRIBUTE_PREFIX .. "surface")
                            local v3 = resolveClickSurface(a1_2, if not a2 then nil else a2.current)

                            if v3 ~= nil then
                                v1.surface = v3
                            end

                            if (if Attribute == nil then v3 else Attribute)
                                ~= UnifiedLoggingSurface.SEARCH_RESULTS then
                                v1.keyword = nil
                            end
                        elseif a2 and a2.current and a2.current.current then
                            local v4 = AvatarScreenProperties[a2.current.opaque.name]

                            if v4 and v4.analyticsData then
                                v1.surface = v4.analyticsData.unifiedLoggingSurface
                            end
                        end

                        if FFlagAXMISEnableMultiShoppingUnifiedEvents
                            and Attributes[UnifiedEventLogConstants.HAS_DEFERRED_ACTION] then
                            v1.cartId = CartIdService.getCartId()
                        end

                        if FFlagAXUnifiedImpressionsOnThumbnail then
                            v1 = applyClickStampFieldOverrides(v1, Attributes)
                        end

                        sendUnifiedEventLogForInstance(
                            a1_2,
                            v1,
                            {includeScreenSize = true, includeElementSizeAndPosition = true}
                        )
                    end)
                    u0[a1_2] = v2
                end
            end)
            local InstanceRemovedSignal = CollectionService:GetInstanceRemovedSignal(UnifiedEventLogConstants.TAG_NAME)
            u0.instanceRemoved = InstanceRemovedSignal:Connect(function(a1) -- Line: 262; upvalues: u0 (ref)
                local v1 = u0[a1]

                if v1 then
                    v1:Disconnect()
                end

                u0[a1] = nil
            end)

            return function() -- Line: 271; upvalues: u0 (ref)
                for i, j in u0 do
                    j:Disconnect()
                end

                u0 = {}
            end
        end,
        {}
    )
end

return {
    useUnifiedEventListener = function()
        -- Line: 281
        -- upvalues: useSelectorSignal (val), AnalyticsMetadataSelector (val), selectSearchKeyword (val)
        -- upvalues: useAvatarRoute (val), React (val), CollectionService (val), UnifiedEventLogConstants (val)
        -- upvalues: getChildButton (val), FFlagAXSkipTapDetection (val), markLastActivated (val)
        -- upvalues: FFlagAXMISEnableMultiShoppingUnifiedEvents (val), markSelectionListStatus (val)
        -- upvalues: FFlagAXFixSearchPurchaseSurface (val), FFlagAXFixSingleItemPurchaseWidgetLogging (val)
        -- upvalues: UnifiedEventLogEnums (val), getDeferredPurchaseSourceTile (val), UnifiedEventLoggingUtils (val)
        -- upvalues: LastDeferredSingleItemStore (val), Cryo (val), FFlagAXUnifiedImpressionsOnThumbnail (val)
        -- upvalues: resolveClickSurface (val), UnifiedLoggingSurface (val), AvatarScreenProperties (val)
        -- upvalues: CartIdService (val), applyClickStampFieldOverrides (val), sendUnifiedEventLogForInstance (val)
        local v1 = useSelectorSignal(AnalyticsMetadataSelector)
        local v2 = useSelectorSignal(selectSearchKeyword)
        local u7 = useAvatarRoute()
        local u11 = React.useRef(u7)
        local v3 = {u7}

        React.useEffect(
            function() -- Line: 287; upvalues: u11 (val), u7 (val)
                u11.current = u7
            end,
            v3
        )

        local u18 = {getAnalyticsMetadata = v1, getSearchKeyword = v2}
        React.useEffect(
            function()
                -- Line: 127
                -- upvalues: CollectionService (upval), UnifiedEventLogConstants (upval), getChildButton (upval)
                -- upvalues: FFlagAXSkipTapDetection (upval), markLastActivated (upval)
                -- upvalues: FFlagAXMISEnableMultiShoppingUnifiedEvents (upval), markSelectionListStatus (upval)
                -- upvalues: FFlagAXFixSearchPurchaseSurface (upval), u11 (val)
                -- upvalues: FFlagAXFixSingleItemPurchaseWidgetLogging (upval), UnifiedEventLogEnums (upval)
                -- upvalues: getDeferredPurchaseSourceTile (upval), UnifiedEventLoggingUtils (upval)
                -- upvalues: LastDeferredSingleItemStore (upval), u18 (val), Cryo (upval)
                -- upvalues: FFlagAXUnifiedImpressionsOnThumbnail (upval), resolveClickSurface (upval)
                -- upvalues: UnifiedLoggingSurface (upval), AvatarScreenProperties (upval), CartIdService (upval)
                -- upvalues: applyClickStampFieldOverrides (upval), sendUnifiedEventLogForInstance (upval)
                local u0 = {}
                local InstanceAddedSignal = CollectionService:GetInstanceAddedSignal(UnifiedEventLogConstants.TAG_NAME)
                u0.instanceAdded = InstanceAddedSignal:Connect(function(a1)
                    -- Line: 135
                    -- upvalues: getChildButton (upval), FFlagAXSkipTapDetection (upval)
                    -- upvalues: UnifiedEventLogConstants (upval), markLastActivated (upval)
                    -- upvalues: FFlagAXMISEnableMultiShoppingUnifiedEvents (upval), markSelectionListStatus (upval)
                    -- upvalues: FFlagAXFixSearchPurchaseSurface (upval), u11 (upval)
                    -- upvalues: FFlagAXFixSingleItemPurchaseWidgetLogging (upval), UnifiedEventLogEnums (upval)
                    -- upvalues: getDeferredPurchaseSourceTile (upval), CollectionService (upval)
                    -- upvalues: UnifiedEventLoggingUtils (upval), LastDeferredSingleItemStore (upval), u18 (upval)
                    -- upvalues: Cryo (upval), FFlagAXUnifiedImpressionsOnThumbnail (upval), resolveClickSurface (upval)
                    -- upvalues: UnifiedLoggingSurface (upval), AvatarScreenProperties (upval), CartIdService (upval)
                    -- upvalues: applyClickStampFieldOverrides (upval), sendUnifiedEventLogForInstance (upval), u0 (ref)
                    local v1 = getChildButton(a1)

                    if v1 then
                        local v2 = v1.Activated:Connect(function()
                            -- Line: 138
                            -- upvalues: a1 (val), FFlagAXSkipTapDetection (upval), UnifiedEventLogConstants (upval)
                            -- upvalues: markLastActivated (upval), FFlagAXMISEnableMultiShoppingUnifiedEvents (upval)
                            -- upvalues: markSelectionListStatus (upval), FFlagAXFixSearchPurchaseSurface (upval)
                            -- upvalues: u11 (upval), FFlagAXFixSingleItemPurchaseWidgetLogging (upval)
                            -- upvalues: UnifiedEventLogEnums (upval), getDeferredPurchaseSourceTile (upval)
                            -- upvalues: CollectionService (upval), UnifiedEventLoggingUtils (upval)
                            -- upvalues: LastDeferredSingleItemStore (upval), u18 (upval), Cryo (upval)
                            -- upvalues: FFlagAXUnifiedImpressionsOnThumbnail (upval), resolveClickSurface (upval)
                            -- upvalues: UnifiedLoggingSurface (upval), AvatarScreenProperties (upval)
                            -- upvalues: CartIdService (upval), applyClickStampFieldOverrides (upval)
                            -- upvalues: sendUnifiedEventLogForInstance (upval)
                            local v1
                            local Attributes = a1:GetAttributes()

                            if FFlagAXSkipTapDetection
                                and Attributes[UnifiedEventLogConstants.SKIP_TAP_DETECTION] == true then
                                return
                            end

                            if Attributes[UnifiedEventLogConstants.HAS_DEFERRED_ACTION] then
                                markLastActivated(a1)
                            end

                            if FFlagAXMISEnableMultiShoppingUnifiedEvents
                                and Attributes[UnifiedEventLogConstants.HAS_DEFERRED_ACTION]
                                and Attributes[UnifiedEventLogConstants.IS_SELECTED] ~= nil then
                                local v2 = if not FFlagAXFixSearchPurchaseSurface then nil else u11
                                markSelectionListStatus(a1, Attributes[UnifiedEventLogConstants.IS_SELECTED], v2)
                            end

                            if FFlagAXFixSingleItemPurchaseWidgetLogging
                                and FFlagAXMISEnableMultiShoppingUnifiedEvents then
                                v1 = Attributes[UnifiedEventLogConstants.ATTRIBUTE_PREFIX .. "action"]

                                if v1 == UnifiedEventLogEnums.MarketplaceUnifiedAction.PURCHASE_ATTEMPT then
                                    v1 = getDeferredPurchaseSourceTile(CollectionService:GetTagged(UnifiedEventLogConstants.TAG_NAME), a1, Attributes[UnifiedEventLogConstants.ATTRIBUTE_PREFIX .. "itemId"], Attributes[UnifiedEventLogConstants.ATTRIBUTE_PREFIX .. "itemType"])
                                        or a1
                                    local Attributes_2 = v1:GetAttributes()

                                    for i, j in UnifiedEventLoggingUtils.getScreenSize(v1) do
                                        Attributes_2[UnifiedEventLogConstants.ATTRIBUTE_PREFIX .. i] = j
                                    end

                                    for k, n in UnifiedEventLoggingUtils.getElementSizeAndPosition(v1) do
                                        Attributes_2[UnifiedEventLogConstants.ATTRIBUTE_PREFIX .. k] = n
                                    end

                                    LastDeferredSingleItemStore.setSnapshot(Attributes_2)
                                end
                            end

                            v1 = {}

                            if u18 then
                                v1 = Cryo.Dictionary.join(
                                    u18.getAnalyticsMetadata(false),
                                    {keyword = u18.getSearchKeyword(false)}
                                )
                            end

                            if FFlagAXUnifiedImpressionsOnThumbnail then
                                local Attribute = a1:GetAttribute(UnifiedEventLogConstants.ATTRIBUTE_PREFIX .. "surface")
                                local v3 = resolveClickSurface(a1, if not u11 then nil else u11.current)

                                if v3 ~= nil then
                                    v1.surface = v3
                                end

                                if (if Attribute == nil then v3 else Attribute)
                                    ~= UnifiedLoggingSurface.SEARCH_RESULTS then
                                    v1.keyword = nil
                                end
                            elseif u11 and u11.current and u11.current.current then
                                local v4 = AvatarScreenProperties[u11.current.opaque.name]

                                if v4 and v4.analyticsData then
                                    v1.surface = v4.analyticsData.unifiedLoggingSurface
                                end
                            end

                            if FFlagAXMISEnableMultiShoppingUnifiedEvents
                                and Attributes[UnifiedEventLogConstants.HAS_DEFERRED_ACTION] then
                                v1.cartId = CartIdService.getCartId()
                            end

                            if FFlagAXUnifiedImpressionsOnThumbnail then
                                v1 = applyClickStampFieldOverrides(v1, Attributes)
                            end

                            sendUnifiedEventLogForInstance(
                                a1,
                                v1,
                                {includeScreenSize = true, includeElementSizeAndPosition = true}
                            )
                        end)
                        u0[a1] = v2
                    end
                end)
                local InstanceRemovedSignal = CollectionService:GetInstanceRemovedSignal(UnifiedEventLogConstants.TAG_NAME)
                u0.instanceRemoved = InstanceRemovedSignal:Connect(function(a1) -- Line: 262; upvalues: u0 (ref)
                    local v1 = u0[a1]

                    if v1 then
                        v1:Disconnect()
                    end

                    u0[a1] = nil
                end)

                return function() -- Line: 271; upvalues: u0 (ref)
                    for i, j in u0 do
                        j:Disconnect()
                    end

                    u0 = {}
                end
            end,
            {}
        )
    end,
    useUnifiedEventListenerInExperience = function()
        -- Line: 297
        -- upvalues: React (val), CollectionService (val), UnifiedEventLogConstants (val), getChildButton (val)
        -- upvalues: FFlagAXSkipTapDetection (val), markLastActivated (val)
        -- upvalues: FFlagAXMISEnableMultiShoppingUnifiedEvents (val), markSelectionListStatus (val)
        -- upvalues: FFlagAXFixSearchPurchaseSurface (val), FFlagAXFixSingleItemPurchaseWidgetLogging (val)
        -- upvalues: UnifiedEventLogEnums (val), getDeferredPurchaseSourceTile (val), UnifiedEventLoggingUtils (val)
        -- upvalues: LastDeferredSingleItemStore (val), Cryo (val), FFlagAXUnifiedImpressionsOnThumbnail (val)
        -- upvalues: resolveClickSurface (val), UnifiedLoggingSurface (val), AvatarScreenProperties (val)
        -- upvalues: CartIdService (val), applyClickStampFieldOverrides (val), sendUnifiedEventLogForInstance (val)
        local useEffect = React.useEffect
        local u2 = nil
        local u3 = nil

        useEffect(
            function()
                -- Line: 127
                -- upvalues: CollectionService (upval), UnifiedEventLogConstants (upval), getChildButton (upval)
                -- upvalues: FFlagAXSkipTapDetection (upval), markLastActivated (upval)
                -- upvalues: FFlagAXMISEnableMultiShoppingUnifiedEvents (upval), markSelectionListStatus (upval)
                -- upvalues: FFlagAXFixSearchPurchaseSurface (upval), u2 (val)
                -- upvalues: FFlagAXFixSingleItemPurchaseWidgetLogging (upval), UnifiedEventLogEnums (upval)
                -- upvalues: getDeferredPurchaseSourceTile (upval), UnifiedEventLoggingUtils (upval)
                -- upvalues: LastDeferredSingleItemStore (upval), u3 (val), Cryo (upval)
                -- upvalues: FFlagAXUnifiedImpressionsOnThumbnail (upval), resolveClickSurface (upval)
                -- upvalues: UnifiedLoggingSurface (upval), AvatarScreenProperties (upval), CartIdService (upval)
                -- upvalues: applyClickStampFieldOverrides (upval), sendUnifiedEventLogForInstance (upval)
                local u0 = {}
                local InstanceAddedSignal = CollectionService:GetInstanceAddedSignal(UnifiedEventLogConstants.TAG_NAME)
                u0.instanceAdded = InstanceAddedSignal:Connect(function(a1)
                    -- Line: 135
                    -- upvalues: getChildButton (upval), FFlagAXSkipTapDetection (upval)
                    -- upvalues: UnifiedEventLogConstants (upval), markLastActivated (upval)
                    -- upvalues: FFlagAXMISEnableMultiShoppingUnifiedEvents (upval), markSelectionListStatus (upval)
                    -- upvalues: FFlagAXFixSearchPurchaseSurface (upval), u2 (upval)
                    -- upvalues: FFlagAXFixSingleItemPurchaseWidgetLogging (upval), UnifiedEventLogEnums (upval)
                    -- upvalues: getDeferredPurchaseSourceTile (upval), CollectionService (upval)
                    -- upvalues: UnifiedEventLoggingUtils (upval), LastDeferredSingleItemStore (upval), u3 (upval)
                    -- upvalues: Cryo (upval), FFlagAXUnifiedImpressionsOnThumbnail (upval), resolveClickSurface (upval)
                    -- upvalues: UnifiedLoggingSurface (upval), AvatarScreenProperties (upval), CartIdService (upval)
                    -- upvalues: applyClickStampFieldOverrides (upval), sendUnifiedEventLogForInstance (upval), u0 (ref)
                    local v1 = getChildButton(a1)

                    if v1 then
                        local v2 = v1.Activated:Connect(function()
                            -- Line: 138
                            -- upvalues: a1 (val), FFlagAXSkipTapDetection (upval), UnifiedEventLogConstants (upval)
                            -- upvalues: markLastActivated (upval), FFlagAXMISEnableMultiShoppingUnifiedEvents (upval)
                            -- upvalues: markSelectionListStatus (upval), FFlagAXFixSearchPurchaseSurface (upval)
                            -- upvalues: u2 (upval), FFlagAXFixSingleItemPurchaseWidgetLogging (upval)
                            -- upvalues: UnifiedEventLogEnums (upval), getDeferredPurchaseSourceTile (upval)
                            -- upvalues: CollectionService (upval), UnifiedEventLoggingUtils (upval)
                            -- upvalues: LastDeferredSingleItemStore (upval), u3 (upval), Cryo (upval)
                            -- upvalues: FFlagAXUnifiedImpressionsOnThumbnail (upval), resolveClickSurface (upval)
                            -- upvalues: UnifiedLoggingSurface (upval), AvatarScreenProperties (upval)
                            -- upvalues: CartIdService (upval), applyClickStampFieldOverrides (upval)
                            -- upvalues: sendUnifiedEventLogForInstance (upval)
                            local v1
                            local Attributes = a1:GetAttributes()

                            if FFlagAXSkipTapDetection
                                and Attributes[UnifiedEventLogConstants.SKIP_TAP_DETECTION] == true then
                                return
                            end

                            if Attributes[UnifiedEventLogConstants.HAS_DEFERRED_ACTION] then
                                markLastActivated(a1)
                            end

                            if FFlagAXMISEnableMultiShoppingUnifiedEvents
                                and Attributes[UnifiedEventLogConstants.HAS_DEFERRED_ACTION]
                                and Attributes[UnifiedEventLogConstants.IS_SELECTED] ~= nil then
                                local v2 = if not FFlagAXFixSearchPurchaseSurface then nil else u2
                                markSelectionListStatus(a1, Attributes[UnifiedEventLogConstants.IS_SELECTED], v2)
                            end

                            if FFlagAXFixSingleItemPurchaseWidgetLogging
                                and FFlagAXMISEnableMultiShoppingUnifiedEvents then
                                v1 = Attributes[UnifiedEventLogConstants.ATTRIBUTE_PREFIX .. "action"]

                                if v1 == UnifiedEventLogEnums.MarketplaceUnifiedAction.PURCHASE_ATTEMPT then
                                    v1 = getDeferredPurchaseSourceTile(CollectionService:GetTagged(UnifiedEventLogConstants.TAG_NAME), a1, Attributes[UnifiedEventLogConstants.ATTRIBUTE_PREFIX .. "itemId"], Attributes[UnifiedEventLogConstants.ATTRIBUTE_PREFIX .. "itemType"])
                                        or a1
                                    local Attributes_2 = v1:GetAttributes()

                                    for i, j in UnifiedEventLoggingUtils.getScreenSize(v1) do
                                        Attributes_2[UnifiedEventLogConstants.ATTRIBUTE_PREFIX .. i] = j
                                    end

                                    for k, n in UnifiedEventLoggingUtils.getElementSizeAndPosition(v1) do
                                        Attributes_2[UnifiedEventLogConstants.ATTRIBUTE_PREFIX .. k] = n
                                    end

                                    LastDeferredSingleItemStore.setSnapshot(Attributes_2)
                                end
                            end

                            v1 = {}

                            if u3 then
                                v1 = Cryo.Dictionary.join(
                                    u3.getAnalyticsMetadata(false),
                                    {keyword = u3.getSearchKeyword(false)}
                                )
                            end

                            if FFlagAXUnifiedImpressionsOnThumbnail then
                                local Attribute = a1:GetAttribute(UnifiedEventLogConstants.ATTRIBUTE_PREFIX .. "surface")
                                local v3 = resolveClickSurface(a1, if not u2 then nil else u2.current)

                                if v3 ~= nil then
                                    v1.surface = v3
                                end

                                if (if Attribute == nil then v3 else Attribute)
                                    ~= UnifiedLoggingSurface.SEARCH_RESULTS then
                                    v1.keyword = nil
                                end
                            elseif u2 and u2.current and u2.current.current then
                                local v4 = AvatarScreenProperties[u2.current.opaque.name]

                                if v4 and v4.analyticsData then
                                    v1.surface = v4.analyticsData.unifiedLoggingSurface
                                end
                            end

                            if FFlagAXMISEnableMultiShoppingUnifiedEvents
                                and Attributes[UnifiedEventLogConstants.HAS_DEFERRED_ACTION] then
                                v1.cartId = CartIdService.getCartId()
                            end

                            if FFlagAXUnifiedImpressionsOnThumbnail then
                                v1 = applyClickStampFieldOverrides(v1, Attributes)
                            end

                            sendUnifiedEventLogForInstance(
                                a1,
                                v1,
                                {includeScreenSize = true, includeElementSizeAndPosition = true}
                            )
                        end)
                        u0[a1] = v2
                    end
                end)
                local InstanceRemovedSignal = CollectionService:GetInstanceRemovedSignal(UnifiedEventLogConstants.TAG_NAME)
                u0.instanceRemoved = InstanceRemovedSignal:Connect(function(a1) -- Line: 262; upvalues: u0 (ref)
                    local v1 = u0[a1]

                    if v1 then
                        v1:Disconnect()
                    end

                    u0[a1] = nil
                end)

                return function() -- Line: 271; upvalues: u0 (ref)
                    for i, j in u0 do
                        j:Disconnect()
                    end

                    u0 = {}
                end
            end,
            {}
        )
    end,
}