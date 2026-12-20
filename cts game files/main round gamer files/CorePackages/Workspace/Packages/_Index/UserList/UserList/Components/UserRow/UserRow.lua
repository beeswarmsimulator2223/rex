-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.UserList.UserList.Components.UserRow.UserRow
-- Decompile time: 10.38 ms

local UserList = script:FindFirstAncestor("UserList")
local Parent = UserList.Parent
local React = require(Parent.React)
local Foundation = require(Parent.Foundation)
local convertToFoundationPresenceEnum = require(Parent.SocialCommon).Utils.convertToFoundationPresenceEnum

require(UserList.Common.Types)

local Enums = require(UserList.Common.Enums)
local useUserDataValues = require(UserList.Hooks.useUserDataValues)
local useRowCtaFromClientActions = require(UserList.Hooks.useRowCtaFromClientActions)
local useContextualInfoFromSource = require(UserList.Hooks.useContextualInfoFromSource)
local BaseRow = require(script.Parent.BaseRow)
local FFlagUserRowCtaAnalytics = require(Parent.SharedFlags).FFlagUserRowCtaAnalytics
local UserProfiles = require(Parent.UserProfiles)
local useIsRobloxSubscriber = UserProfiles.Hooks.useIsRobloxSubscriber
local useIsVerified = UserProfiles.Hooks.useIsVerified
local FFlagEnableBlackbirdCheck = require(Parent.SharedFlags).FFlagEnableBlackbirdCheck
local FFlagTrustedFriendStarEnabled = require(Parent.SharedFlags).FFlagTrustedFriendStarEnabled
local ContextInfoTypes = Enums.ContextInfoTypes
local FFlagUserListCtaIntegrationEnabled = require(Parent.SharedFlags).FFlagUserListCtaIntegrationEnabled
local FFlagUserListSurfaceExtensions = require(Parent.SharedFlags).FFlagUserListSurfaceExtensions
local FFlagProfilePlatformSeededPymk = require(Parent.SharedFlags).FFlagProfilePlatformSeededPymk
local FFlagUserListClientRowProps = require(Parent.SharedFlags).FFlagUserListClientRowProps

local function u78() -- Line: 69
end

local function UserRow(a1)
    -- Line: 71
    -- upvalues: useUserDataValues (val), FFlagEnableBlackbirdCheck (val), useIsRobloxSubscriber (val)
    -- upvalues: FFlagTrustedFriendStarEnabled (val), useIsVerified (val), Foundation (val)
    -- upvalues: convertToFoundationPresenceEnum (val), FFlagUserListClientRowProps (val), ContextInfoTypes (val)
    -- upvalues: React (val), BaseRow (val), FFlagUserRowCtaAnalytics (val), FFlagUserListCtaIntegrationEnabled (val)
    -- upvalues: FFlagUserListSurfaceExtensions (val), Enums (val), FFlagProfilePlatformSeededPymk (val)
    -- types: a1: table
    local contextualInfo
    local v1 = useUserDataValues(a1.entityId)
    local v2 = nil

    if FFlagEnableBlackbirdCheck then
        v2 = useIsRobloxSubscriber(if not a1.entityId then nil else a1.entityId)
    end

    local v3 = FFlagTrustedFriendStarEnabled

    if v3 then
        v3 = false

        if a1.configs ~= nil then
            v3 = a1.configs.showInsignia == true
        end
    end

    local v4 = if not FFlagTrustedFriendStarEnabled then
        nil
    else
        useIsVerified(if not v3 then nil else a1.entityId)
    local combinedName = if v1.combinedName == "" then nil else v1.combinedName
    local showSubtitle = if not a1.configs then
        true
    else
        if a1.configs.showSubtitle == nil then true else a1.configs.showSubtitle
    local v5 = if v1.username == "" then nil else ("@%*"):format(v1.username)
    local showPresence = if not a1.configs then
        true
    else
        if a1.configs.showPresence == nil then true else a1.configs.showPresence
    local None = Foundation.Enums.UserPresence.None

    if showPresence and a1.presence then
        None = convertToFoundationPresenceEnum(a1.presence)
    end

    local title = if not a1.loadingState then
        v1.isLoading
    else
        if a1.loadingState.title == nil then v1.isLoading else a1.loadingState.title
    local subtitle = if not a1.loadingState then
        v1.isLoading
    else
        if a1.loadingState.subtitle == nil then
            v1.isLoading
        else
            a1.loadingState.subtitle

    if not FFlagUserListClientRowProps then
        contextualInfo = a1.loadingState and a1.loadingState.contextualInfo
    elseif not a1.loadingState then
        contextualInfo = false

        if a1.contextualInfo == nil then
            contextualInfo = false

            if a1.contextualInfoSource ~= nil then
                contextualInfo = a1.contextualInfoSource.type == ContextInfoTypes.Loading
            end
        end
    else
        contextualInfo = a1.loadingState.contextualInfo

        if not contextualInfo then
            contextualInfo = false

            if a1.contextualInfo == nil then
                contextualInfo = false

                if a1.contextualInfoSource ~= nil then
                    contextualInfo = a1.contextualInfoSource.type == ContextInfoTypes.Loading
                end
            end
        end
    end

    local contextualInfo_2 = if not a1.configs
        or not a1.configs.showUsernameAsContextualFallback or a1.contextualInfo then
        a1.contextualInfo
    else
        {text = v5}
    local createElement = React.createElement
    local v6 = {userId = a1.entityId}
    v6.analytics = if not FFlagUserRowCtaAnalytics then nil else a1.analytics
    v6.analyticsIndex = if not FFlagUserRowCtaAnalytics then nil else a1.analyticsIndex
    v6.isSelfProfileCta = if not FFlagUserRowCtaAnalytics then nil else a1.isSelfProfileCta
    v6.onCtaActivated = if not FFlagUserRowCtaAnalytics then nil else a1.onCtaActivated
    v6.userPresenceType = None
    v6.title = combinedName
    v6.subtitle = if not showSubtitle then nil else v5
    v6.layoutMode = a1.layoutMode
    v6.rowSize = if not FFlagUserListClientRowProps then nil else a1.rowSize
    v6.onActivated = a1.onActivated
    v6.isTitleLoading = title
    v6.isSubtitleLoading = subtitle
    v6.isContextualInfoLoading = contextualInfo
    v6.contextualInfo = contextualInfo_2
    v6.primaryCta = a1.primaryCta
    v6.secondaryCta = a1.secondaryCta
    v6.shouldShowNewIndicator = a1.shouldShowNewIndicator
    v6.ctaLoading = if not FFlagUserListCtaIntegrationEnabled then nil else a1.ctaLoading
    v6.trailingContent = a1.trailingContent
    v6.layoutOrder = a1.layoutOrder
    v6.trustedConnectionIndicatorEnabled = if not FFlagUserListSurfaceExtensions then
        a1.layoutMode == Enums.RowLayoutMode.Wide
    else
        if not a1.configs then
            a1.layoutMode == Enums.RowLayoutMode.Wide
        else
            if a1.configs.showTrustedFriendIndicator ~= false then
                a1.layoutMode == Enums.RowLayoutMode.Wide
            else
                false
    v6.isRobloxSubscriber = if not FFlagEnableBlackbirdCheck then nil else v2
    v6.showInsignia = if not FFlagTrustedFriendStarEnabled then nil else if not v3 then nil else true
    v6.isVerified = if not FFlagTrustedFriendStarEnabled then nil else if not v3 then nil else v4
    v6.disableRowActivation = if not FFlagUserListSurfaceExtensions then
        nil
    else
        if not a1.configs then nil else a1.configs.disableRowActivation
    v6.textTruncation = if not FFlagProfilePlatformSeededPymk then
        nil
    else
        if not a1.configs then nil else a1.configs.textTruncation

    return createElement(BaseRow, v6)
end

local function UserRowWithContextualInfoSource(a1)
    -- Line: 161
    -- upvalues: useContextualInfoFromSource (val), React (val), UserRow (val)
    -- types: a1: table
    local v1 = useContextualInfoFromSource(a1.contextualInfoSource)

    if v1 == nil then
        return React.createElement(UserRow, a1)
    end

    local v2 = table.clone(a1)
    v2.contextualInfo = v1

    return React.createElement(UserRow, v2)
end

local function renderUserRow(a1)
    -- Line: 171
    -- upvalues: React (val), UserRowWithContextualInfoSource (val), UserRow (val)
    -- types: a1: table
    if a1.contextualInfo == nil and a1.contextualInfoSource ~= nil then
        return React.createElement(UserRowWithContextualInfoSource, a1)
    end

    return React.createElement(UserRow, a1)
end

local function UserRowWithClientActions(a1)
    -- Line: 178
    -- upvalues: useRowCtaFromClientActions (val), u78 (val), renderUserRow (val)
    -- types: a1: table
    local v1 = {
        userId = a1.entityId,
        primaryClientAction = a1.primaryClientAction,
        secondaryClientAction = a1.secondaryClientAction,
        onClientActionSuccess = a1.onClientActionSuccess,
    }
    local showToast = a1.showToast or u78
    v1.showToast = showToast
    v1.friendshipOriginSourceType = a1.friendshipOriginSourceType
    local v2 = useRowCtaFromClientActions(v1)
    v1 = table.clone(a1)
    v1.primaryCta = v2.primaryCta
    v1.secondaryCta = v2.secondaryCta

    return renderUserRow(v1)
end

if FFlagUserListClientRowProps then
    return (React.memo(function(a1)
        -- Line: 193
        -- upvalues: React (val), UserRowWithClientActions (val), renderUserRow (val)
        -- types: a1: table
        if a1.primaryClientAction == nil and a1.secondaryClientAction == nil then
            return renderUserRow(a1)
        end

        return React.createElement(UserRowWithClientActions, a1)
    end))
end

return (React.memo(UserRow))