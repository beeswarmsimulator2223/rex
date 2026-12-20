-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AvatarExperienceCommon.AvatarExperienceCommon.Components.TimeoutBanner.useTimeoutBannerProps
-- Decompile time: 7.70 ms

local AvatarExperienceCommon = script:FindFirstAncestor("AvatarExperienceCommon")
local Parent = AvatarExperienceCommon.Parent
local React = require(Parent.React)
local useSignalState = require(Parent.SignalsReact).useSignalState
local useLocalization = require(Parent.Localization).Hooks.useLocalization
local useNavigation = require(Parent.Navigation).useNavigation
local AvatarScreen = require(Parent.AvatarExperienceNavigation).Enums.AvatarScreen
local getTimeoutStatusStore = require(AvatarExperienceCommon.Stores.TimeoutStatusStore.getTimeoutStatusStore)
local formatTimeoutEndTime = require(AvatarExperienceCommon.Utils.formatTimeoutEndTime)
local useIsAvatarChangeTimeoutActive = require(AvatarExperienceCommon.Hooks.useIsAvatarChangeTimeoutActive)
local showAvatarChangeFeatureRestriction = require(AvatarExperienceCommon.Utils.showAvatarChangeFeatureRestriction)
local FFlagAXUseUFRForTimeoutPromptInApp = require(Parent.AvatarExperienceFlags).FFlagAXUseUFRForTimeoutPromptInApp
local FFlagAXTimeoutAcknowledgementGating = (require(Parent.AvatarExperienceFlags)).FFlagAXTimeoutAcknowledgementGating

return function(a1)
    -- Line: 33
    -- upvalues: getTimeoutStatusStore (val), useSignalState (val), useNavigation (val), React (val)
    -- upvalues: formatTimeoutEndTime (val), useLocalization (val), AvatarScreen (val)
    -- upvalues: FFlagAXTimeoutAcknowledgementGating (val), useIsAvatarChangeTimeoutActive (val)
    -- upvalues: FFlagAXUseUFRForTimeoutPromptInApp (val), showAvatarChangeFeatureRestriction (val)
    -- types: a1: table?
    local shouldFetch = if not a1 then
        false
    else
        if a1.shouldFetch == nil then false else a1.shouldFetch
    local shouldNavigateOnClick = if not a1 then
        true
    else
        if a1.shouldNavigateOnClick == nil then true else a1.shouldNavigateOnClick
    local u10 = getTimeoutStatusStore()
    local v1 = useSignalState(u10.getStatus)
    local v2 = useSignalState(u10.getIsTimedOut)
    local u18 = useNavigation()
    local v3 = {shouldFetch, u10}

    React.useEffect(
        function() -- Line: 44; upvalues: shouldFetch (val), u10 (val)
            if shouldFetch then
                u10.fetchStatus()
            end
        end,
        v3
    )

    local v4 = formatTimeoutEndTime(v1.timeoutAction and v1.timeoutAction.endTime or v1.details and v1.details.endDate)
    v3 = useLocalization({
        messageText = if not v4 then
            "Feature.Timeout.WarningBanner.DisabledMessage"
        else
            {"Feature.Timeout.WarningBanner.DisabledUntilMessage", time = v4},
    })
    local v5 = {u18}
    local v6 = React.useCallback(
        function() -- Line: 59; upvalues: u18 (val), AvatarScreen (upval)
            u18.navigate(AvatarScreen.TimeoutStatusPrompt)
        end,
        v5
    )
    local v7 = v2

    if FFlagAXTimeoutAcknowledgementGating then
        v5 = useIsAvatarChangeTimeoutActive()
        v7 = v2 and v5
    end

    if FFlagAXUseUFRForTimeoutPromptInApp then
        return {
            messageText = v3.messageText,
            onBannerActivated = if not shouldNavigateOnClick then nil else showAvatarChangeFeatureRestriction,
            shouldShow = v7,
        }
    end

    return {
        messageText = v3.messageText,
        onBannerActivated = if not shouldNavigateOnClick then nil else v6,
        shouldShow = v7,
    }
end