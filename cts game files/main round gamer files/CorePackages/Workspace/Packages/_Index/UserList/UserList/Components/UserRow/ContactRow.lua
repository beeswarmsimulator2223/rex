-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.UserList.UserList.Components.UserRow.ContactRow
-- Decompile time: 2.69 ms

local UserList = script:FindFirstAncestor("UserList")
local Parent = UserList.Parent
local React = require(Parent.React)
local FFlagUserRowCtaAnalytics = require(Parent.SharedFlags).FFlagUserRowCtaAnalytics

require(UserList.Common.Types)
require(UserList.Common.Enums)

local BaseRow = require(script.Parent.BaseRow)
local useContactsData = require(UserList.Hooks.useContactsData)
local FFlagUserListSurfaceExtensions = require(Parent.SharedFlags).FFlagUserListSurfaceExtensions
local FFlagProfilePlatformSeededPymk = (require(Parent.SharedFlags)).FFlagProfilePlatformSeededPymk

return React.memo(function(a1)
    -- Line: 42
    -- upvalues: useContactsData (val), React (val), BaseRow (val), FFlagUserRowCtaAnalytics (val)
    -- upvalues: FFlagUserListSurfaceExtensions (val), FFlagProfilePlatformSeededPymk (val)
    -- types: a1: table
    local v1 = useContactsData(a1.entityId)

    if v1 == nil then
        return nil
    end

    local title = if not a1.loadingState then
        v1.isLoading
    else
        if a1.loadingState.title == nil then v1.isLoading else a1.loadingState.title
    local loadingState = a1.loadingState and a1.loadingState.contextualInfo
    local createElement = React.createElement
    local v2 = {avatarThumbnailUrl = v1.avatarThumbnailUrl}
    v2.analytics = if not FFlagUserRowCtaAnalytics then nil else a1.analytics
    v2.analyticsIndex = if not FFlagUserRowCtaAnalytics then nil else a1.analyticsIndex
    v2.analyticsTargetId = if not FFlagUserRowCtaAnalytics then nil else a1.entityId
    v2.isSelfProfileCta = if not FFlagUserRowCtaAnalytics then nil else a1.isSelfProfileCta
    v2.onCtaActivated = if not FFlagUserRowCtaAnalytics then nil else a1.onCtaActivated
    v2.title = v1.name
    v2.layoutMode = a1.layoutMode
    v2.onActivated = a1.onActivated
    v2.isTitleLoading = title
    v2.isContextualInfoLoading = loadingState
    v2.contextualInfo = a1.contextualInfo
    v2.primaryCta = a1.primaryCta
    v2.secondaryCta = a1.secondaryCta
    v2.trailingContent = a1.trailingContent
    v2.layoutOrder = a1.layoutOrder
    v2.disableRowActivation = if not FFlagUserListSurfaceExtensions then
        nil
    else
        if not a1.configs then nil else a1.configs.disableRowActivation
    v2.textTruncation = if not FFlagProfilePlatformSeededPymk then
        nil
    else
        if not a1.configs then nil else a1.configs.textTruncation

    return createElement(BaseRow, v2)
end)