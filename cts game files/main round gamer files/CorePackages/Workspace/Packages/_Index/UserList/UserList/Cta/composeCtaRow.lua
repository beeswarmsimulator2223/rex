-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.UserList.UserList.Cta.composeCtaRow
-- Decompile time: 3.05 ms

local UserList = script:FindFirstAncestor("UserList")
local Parent = UserList.Parent

require(Parent.React)

local FFlagUserRowCtaAnalytics = require(Parent.SharedFlags).FFlagUserRowCtaAnalytics
local FFlagUserListCtaAnalyticsEnabled = require(Parent.SharedFlags).FFlagUserListCtaAnalyticsEnabled

require(Parent.DataHydration)
require(UserList.Common.Types)

local FFlagUserListSurfacePresenceWins = (require(Parent.SharedFlags)).FFlagUserListSurfacePresenceWins

return function(a1, a2, a3, a4)
    -- Line: 28
    -- upvalues: FFlagUserRowCtaAnalytics (val), FFlagUserListCtaAnalyticsEnabled (val)
    -- upvalues: FFlagUserListSurfacePresenceWins (val)
    -- types: a1: table
    local v1 = false

    if a2 ~= nil then
        v1 = false

        if a2.showLoadingPlaceholder ~= false then
            v1 = a2.primaryCtaMinWidth ~= nil
        end
    end

    local u17 = if not a4.isLoading or not v1 or not a2 then
        nil
    else
        {minWidth = a2.primaryCtaMinWidth, maxWidth = a2.primaryCtaMaxWidth}
    local userPresenceType = if not a3 then nil else a3.userPresenceType
    local analytics = nil
    local onCtaActivated = nil

    if FFlagUserRowCtaAnalytics and a2 then
        analytics = a2.analytics

        if FFlagUserListCtaAnalyticsEnabled then
            onCtaActivated = a2.onCtaActivated
        end
    end

    local renderRow = a1.renderRow

    if not renderRow then
        return (a1.createRow({
            analytics = if not FFlagUserRowCtaAnalytics then nil else analytics,
            isSelfProfileCta = if not FFlagUserRowCtaAnalytics then nil else a4.isSelfProfileCta,
            onCtaActivated = if not FFlagUserRowCtaAnalytics then nil else onCtaActivated,
            presence = userPresenceType,
            primaryCta = a4.primaryCta,
            secondaryCta = a4.secondaryCta,
            ctaLoading = u17,
        }))
    end

    local createRow = a1.createRow

    return (renderRow(
        function(a1)
            -- Line: 58
            -- upvalues: FFlagUserRowCtaAnalytics (upval), analytics (ref), a4 (val), onCtaActivated (ref)
            -- upvalues: userPresenceType (val), FFlagUserListSurfacePresenceWins (upval), u17 (val), createRow (val)
            local v1 = table.clone(a1)

            if FFlagUserRowCtaAnalytics then
                local analytics_2 = v1.analytics or analytics
                v1.analytics = analytics_2
                v1.isSelfProfileCta = a4.isSelfProfileCta
                v1.onCtaActivated = onCtaActivated
            end

            v1.presence = userPresenceType

            if FFlagUserListSurfacePresenceWins and a1.presence ~= nil then
                v1.presence = a1.presence
            end

            v1.primaryCta = a4.primaryCta
            v1.secondaryCta = a4.secondaryCta
            v1.ctaLoading = u17

            return createRow(v1)
        end,
        a1.entity,
        a1.index or 0
    ))
end