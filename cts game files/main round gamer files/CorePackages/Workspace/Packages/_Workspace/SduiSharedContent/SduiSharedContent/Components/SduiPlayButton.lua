-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.SduiSharedContent.SduiSharedContent.Components.SduiPlayButton
-- Decompile time: 12.82 ms

local SduiSharedContent = script:FindFirstAncestor("SduiSharedContent")
local Parent = SduiSharedContent.Parent
local Cryo = require(Parent.Cryo)
local React = require(Parent.React)
local PlayButton = (require(Parent.GamePlayButton)).PlayButton
local SduiCoreSystem = require(Parent.SduiCoreSystem)
local executeAction = SduiCoreSystem.executeAction
local findAnalyticsField = SduiCoreSystem.findAnalyticsField
local SduiActionType = SduiCoreSystem.SduiActionType
local getSduiActionHandlerRegistry = SduiCoreSystem.getSduiActionHandlerRegistry
local useSduiReportExperienceLaunched = require(SduiSharedContent.Components.useSduiReportExperienceLaunched)
local getSduiFocusActivationStore = require(Parent.SduiSharedUtilities).getSduiFocusActivationStore
local AppPage = require(Parent.RobloxAppEnums).AppPage
local FFlagLuaAppLaunchWhenLoadingEdp = require(Parent.SharedFlags).FFlagLuaAppLaunchWhenLoadingEdp
local FFlagEnableGameJoinEarlyAccess = require(Parent.SharedFlags).FFlagEnableGameJoinEarlyAccess
local FFlagLuaAppPlayButtonShowedMaturityRating = require(Parent.SharedFlags).FFlagLuaAppPlayButtonShowedMaturityRating
local FFlagLuaAppSduiGameTileLaunchData = (require(Parent.SharedFlags)).FFlagLuaAppSduiGameTileLaunchData

return React.memo(function(a1)
    -- Line: 93
    -- upvalues: React (val), getSduiActionHandlerRegistry (val), SduiActionType (val)
    -- upvalues: FFlagLuaAppSduiGameTileLaunchData (val), findAnalyticsField (val)
    -- upvalues: useSduiReportExperienceLaunched (val), executeAction (val), getSduiFocusActivationStore (val)
    -- upvalues: FFlagEnableGameJoinEarlyAccess (val), AppPage (val), PlayButton (val), Cryo (val)
    -- upvalues: FFlagLuaAppLaunchWhenLoadingEdp (val), FFlagLuaAppPlayButtonShowedMaturityRating (val)
    -- types: a1: table
    local analyticsContext = a1.analyticsContext
    local useCallback = React.useCallback
    local v1 = {
        a1.sduiContext,
        a1.analyticsContext,
        if not FFlagLuaAppSduiGameTileLaunchData then nil else a1.openGameDetailsActionParams,
    }
    local v2 = useCallback(
        function()
            -- Line: 97
            -- upvalues: getSduiActionHandlerRegistry (upval), SduiActionType (upval)
            -- upvalues: FFlagLuaAppSduiGameTileLaunchData (upval), a1 (val)
            local v1 = getSduiActionHandlerRegistry().getActionHandlerConfig(SduiActionType.OpenGameDetails)

            if v1 and v1.handler then
                v1.handler(
                    if not FFlagLuaAppSduiGameTileLaunchData or not a1.openGameDetailsActionParams then
                        nil
                    else
                        {
                            actionType = SduiActionType.OpenGameDetails,
                            actionParams = a1.openGameDetailsActionParams,
                        },
                    a1.analyticsContext,
                    a1.sduiContext
                )
            end
        end,
        v1
    )
    local placeId = a1.placeId or a1.rootPlaceId
    v1 = a1.rootPlaceId or placeId
    local universeId = a1.universeId
    local v3 = findAnalyticsField("eventContext", analyticsContext.analyticsData, "ExperienceTile")
    local v4 = findAnalyticsField("referralSource", analyticsContext.analyticsData)
    local v5 = useSduiReportExperienceLaunched(a1.sduiContext, a1.analyticsContext, universeId, placeId, v1, a1.appliedFilters, if not a1.experienceJoinData then nil else a1.experienceJoinData.launchData)
    local useCallback_2 = React.useCallback
    local v6 = {analyticsContext, a1.sduiContext, a1.onActivatedEffect}
    local v7 = useCallback_2(
        function()
            -- Line: 139
            -- upvalues: a1 (val), SduiActionType (upval), executeAction (upval), analyticsContext (val)
            if a1.onActivatedEffect then
                a1.onActivatedEffect()
            end

            local v1 = {actionType = SduiActionType.PlayButtonClick}
            executeAction(v1, analyticsContext, a1.sduiContext)
        end,
        v6
    )
    local useCallback_3 = React.useCallback
    local v8 = {a1.tag}
    local v9 = useCallback_3(
        function(a1_2) -- Line: 160; upvalues: a1 (val), getSduiFocusActivationStore (upval); types: a1_2: function
            local tag = a1.tag

            if tag == nil then
                return function() -- Line: 163
                end
            end

            return getSduiFocusActivationStore().register(tag, a1_2)
        end,
        v8
    )
    local anchorPoint = a1.anchorPoint
    local layoutOrder = a1.layoutOrder
    local position = a1.position
    local v10 = findAnalyticsField("launchSource", analyticsContext.analyticsData)
    local v11 = a1.fetchDelayInSeconds or 0.1
    local v12 = FFlagEnableGameJoinEarlyAccess

    if v12 then
        v12 = true

        if a1.sduiContext.appPage ~= AppPage.ExperienceDetail then
            v12 = a1.sduiContext.appPage == AppPage.GameDetail
        end
    end

    local createElement = React.createElement
    local join = Cryo.Dictionary.join
    local v13 = {
        AnchorPoint = anchorPoint,
        LayoutOrder = layoutOrder,
        Position = position,
        tag = a1.tag,
        expandWidthForSecondaryPlayButton = a1.expandWidthForSecondaryPlayButton,
        preferSecondaryPlayButton = a1.preferSecondaryPlayButton,
        onRegisterActivation = v9,
        fetchDelayInSeconds = v11,
        universeId = a1.universeId,
        placeId = a1.placeId,
        useUIBloxButton = a1.enableUiBloxButton,
        reportExperienceLaunched = v5,
    }
    v13.onPurchaseRequiredCallback = if not a1.openGameDetailsOnPurchaseRequired then nil else v2
    v13.onActivated = v7
    v13.referralSource = v4
    v13.eventContext = v3
    v13.launchSource = v10
    v13.launchWhenLoading = if not FFlagLuaAppLaunchWhenLoadingEdp then nil else a1.launchWhenLoading
    v13.launchOnReleaseAfterUnmount = a1.launchOnReleaseAfterUnmount
    v13.enableEarlyAccessPlusTooltip = if not FFlagEnableGameJoinEarlyAccess then
        nil
    else
        if not v12 then nil else true
    v13.enableEarlyAccessState = if not FFlagEnableGameJoinEarlyAccess then
        if not FFlagEnableGameJoinEarlyAccess then nil else if not v12 then nil else true
    else
        if a1.enableEarlyAccessState == nil then
            if not FFlagEnableGameJoinEarlyAccess then nil else if not v12 then nil else true
        else
            a1.enableEarlyAccessState
    local hasShownCompleteIarcRating = if not FFlagLuaAppPlayButtonShowedMaturityRating then
        Cryo.None
    else
        a1.hasShownCompleteIarcRating
    v13.hasShownCompleteIarcRating = hasShownCompleteIarcRating

    return createElement(PlayButton, join(a1, v13))
end)