-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.UserList.UserList.Components.UserRow.EntityRow
-- Decompile time: 4.54 ms

local UserList = script:FindFirstAncestor("UserList")
local Parent = UserList.Parent
local React = require(Parent.React)
local FFlagUserRowCtaAnalytics = require(Parent.SharedFlags).FFlagUserRowCtaAnalytics
local Enums = require(UserList.Common.Enums)

require(UserList.Common.Types)

local UserRow = require(script.Parent.UserRow)
local ContactRow = require(script.Parent.ContactRow)
local FFlagUserListCtaIntegrationEnabled = require(Parent.SharedFlags).FFlagUserListCtaIntegrationEnabled
local FFlagUserListClientRowProps = (require(Parent.SharedFlags)).FFlagUserListClientRowProps

return React.memo(function(a1)
    -- Line: 60
    -- upvalues: React (val), Enums (val), ContactRow (val), FFlagUserRowCtaAnalytics (val), UserRow (val)
    -- upvalues: FFlagUserListCtaIntegrationEnabled (val), FFlagUserListClientRowProps (val)
    -- types: a1: table
    local entity = a1.entity
    local useCallback = React.useCallback
    local v1 = {a1.onActivated, entity.id, entity.type}
    local v2 = useCallback(
        function() -- Line: 63; upvalues: a1 (val), entity (val)
            if a1.onActivated then
                a1.onActivated(entity.id, entity.type)
            end
        end,
        v1
    )
    local Compact = if a1.layoutMode ~= Enums.LayoutMode.Horizontal then
        Enums.RowLayoutMode.Wide
    else
        Enums.RowLayoutMode.Compact

    if entity.type == Enums.EntityType.Contact then
        return React.createElement(
            ContactRow,
            {
                entityId = entity.id,
                analytics = if not FFlagUserRowCtaAnalytics then nil else a1.analytics,
                analyticsIndex = if not FFlagUserRowCtaAnalytics then nil else a1.analyticsIndex,
                isSelfProfileCta = if not FFlagUserRowCtaAnalytics then nil else a1.isSelfProfileCta,
                onCtaActivated = if not FFlagUserRowCtaAnalytics then nil else a1.onCtaActivated,
                layoutMode = Compact,
                onActivated = v2,
                layoutOrder = a1.layoutOrder,
                primaryCta = a1.primaryCta,
                secondaryCta = a1.secondaryCta,
                contextualInfo = a1.contextualInfo,
                loadingState = a1.loadingState,
                trailingContent = a1.trailingContent,
                configs = a1.configs,
            }
        )
    end

    return React.createElement(
        UserRow,
        {
            entityId = entity.id,
            analytics = if not FFlagUserRowCtaAnalytics then nil else a1.analytics,
            analyticsIndex = if not FFlagUserRowCtaAnalytics then nil else a1.analyticsIndex,
            isSelfProfileCta = if not FFlagUserRowCtaAnalytics then nil else a1.isSelfProfileCta,
            onCtaActivated = if not FFlagUserRowCtaAnalytics then nil else a1.onCtaActivated,
            layoutMode = Compact,
            onActivated = v2,
            primaryCta = a1.primaryCta,
            secondaryCta = a1.secondaryCta,
            ctaLoading = if not FFlagUserListCtaIntegrationEnabled then nil else a1.ctaLoading,
            contextualInfo = a1.contextualInfo,
            layoutOrder = a1.layoutOrder,
            loadingState = a1.loadingState,
            presence = a1.presence,
            shouldShowNewIndicator = a1.shouldShowNewIndicator,
            trailingContent = a1.trailingContent,
            configs = a1.configs,
            primaryClientAction = if not FFlagUserListClientRowProps then nil else a1.primaryClientAction,
            secondaryClientAction = if not FFlagUserListClientRowProps then nil else a1.secondaryClientAction,
            onClientActionSuccess = if not FFlagUserListClientRowProps then nil else a1.onClientActionSuccess,
            contextualInfoSource = if not FFlagUserListClientRowProps then nil else a1.contextualInfoSource,
            rowSize = if not FFlagUserListClientRowProps then nil else a1.rowSize,
            showToast = if not FFlagUserListClientRowProps then nil else a1.showToast,
            friendshipOriginSourceType = if not FFlagUserListClientRowProps then nil else a1.friendshipOriginSourceType,
        }
    )
end)