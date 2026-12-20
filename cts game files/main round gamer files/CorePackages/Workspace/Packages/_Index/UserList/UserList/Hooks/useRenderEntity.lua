-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.UserList.UserList.Hooks.useRenderEntity
-- Decompile time: 7.15 ms

local UserList = script:FindFirstAncestor("UserList")
local Parent = UserList.Parent
local React = require(Parent.React)
local FFlagUserRowCtaAnalytics = require(Parent.SharedFlags).FFlagUserRowCtaAnalytics
local View = (require(Parent.Foundation)).View

require(UserList.Common.Types)

local EntityRow = require(UserList.Components.UserRow).EntityRow
local FFlagUserListCtaIntegrationEnabled = require(Parent.SharedFlags).FFlagUserListCtaIntegrationEnabled
local FFlagUserListSurfaceExtensions = require(Parent.SharedFlags).FFlagUserListSurfaceExtensions
local FFlagUserListClientRowProps = (require(Parent.SharedFlags)).FFlagUserListClientRowProps

return function(a1)
    -- Line: 43
    -- upvalues: FFlagUserListSurfaceExtensions (val), React (val), View (val), EntityRow (val)
    -- upvalues: FFlagUserRowCtaAnalytics (val), FFlagUserListCtaIntegrationEnabled (val)
    -- upvalues: FFlagUserListClientRowProps (val)
    -- types: a1: table
    local onActivated = a1.onActivated
    local renderRow = a1.renderRow
    local entitiesMap = a1.entitiesMap
    local configs = a1.configs
    local layoutMode = a1.layoutMode
    local firstRowRef = if not FFlagUserListSurfaceExtensions then nil else a1.firstRowRef

    return (React.useCallback(
        function(a1, a2, a3)
            -- Line: 52
            -- upvalues: entitiesMap (val), renderRow (val), onActivated (val), React (upval), View (upval)
            -- upvalues: FFlagUserListSurfaceExtensions (upval), firstRowRef (val), EntityRow (upval)
            -- upvalues: FFlagUserRowCtaAnalytics (upval), FFlagUserListCtaIntegrationEnabled (upval), configs (val)
            -- upvalues: layoutMode (val), FFlagUserListClientRowProps (upval)
            -- types: a1: string, a2: number, a3: userdata?
            local u4 = entitiesMap[a1]

            if not u4 then
                return nil
            end

            if renderRow then
                return (renderRow(
                    function(a1)
                        -- Line: 61
                        -- upvalues: u4 (val), a2 (val), onActivated (upval), React (upval), View (upval), a3 (val)
                        -- upvalues: FFlagUserListSurfaceExtensions (upval), firstRowRef (upval), EntityRow (upval)
                        -- upvalues: FFlagUserRowCtaAnalytics (upval), FFlagUserListCtaIntegrationEnabled (upval)
                        -- upvalues: configs (upval), layoutMode (upval), FFlagUserListClientRowProps (upval)
                        local v1 = if not a1.onRowActivated then
                            onActivated
                        else
                            function() -- Line: 64; upvalues: a1 (val), u4 (upval), a2 (upval)
                                a1.onRowActivated(u4.id, u4.type, a2)
                            end
                        local createElement = React.createElement
                        local v2 = View
                        local v3 = {tag = "size-full-full", Size = a3, LayoutOrder = a2}
                        v3.ref = if not FFlagUserListSurfaceExtensions then
                            nil
                        else
                            if a2 ~= 1 then nil else firstRowRef

                        return createElement(
                            v2,
                            v3,
                            {
                                (React.createElement(
                                    EntityRow,
                                    {
                                        entity = u4,
                                        analytics = if not FFlagUserRowCtaAnalytics then nil else a1.analytics,
                                        analyticsIndex = if not FFlagUserRowCtaAnalytics then nil else a2,
                                        isSelfProfileCta = if not FFlagUserRowCtaAnalytics then nil else a1.isSelfProfileCta,
                                        onCtaActivated = if not FFlagUserRowCtaAnalytics then nil else a1.onCtaActivated,
                                        onActivated = v1,
                                        primaryCta = a1.primaryCta,
                                        secondaryCta = a1.secondaryCta,
                                        ctaLoading = if not FFlagUserListCtaIntegrationEnabled then
                                            nil
                                        else
                                            a1.ctaLoading,
                                        contextualInfo = a1.contextualInfo,
                                        loadingState = a1.loadingState,
                                        presence = a1.presence,
                                        shouldShowNewIndicator = a1.shouldShowNewIndicator,
                                        trailingContent = a1.trailingContent,
                                        configs = configs,
                                        layoutMode = layoutMode,
                                        primaryClientAction = if not FFlagUserListClientRowProps then
                                            nil
                                        else
                                            a1.primaryClientAction,
                                        secondaryClientAction = if not FFlagUserListClientRowProps then
                                            nil
                                        else
                                            a1.secondaryClientAction,
                                        onClientActionSuccess = if not FFlagUserListClientRowProps then
                                            nil
                                        else
                                            a1.onClientActionSuccess,
                                        contextualInfoSource = if not FFlagUserListClientRowProps then
                                            nil
                                        else
                                            a1.contextualInfoSource,
                                        rowSize = if not FFlagUserListClientRowProps then nil else a1.rowSize,
                                        showToast = if not FFlagUserListClientRowProps then nil else a1.showToast,
                                        friendshipOriginSourceType = if not FFlagUserListClientRowProps then
                                            nil
                                        else
                                            a1.friendshipOriginSourceType,
                                    }
                                )),
                            }
                        )
                    end,
                    u4,
                    a2
                ))
            end

            local createElement = React.createElement
            local v1 = View
            local v2 = {tag = "size-full-full", Size = a3, LayoutOrder = a2}
            v2.ref = if not FFlagUserListSurfaceExtensions then
                nil
            else
                if a2 ~= 1 then nil else firstRowRef

            return (createElement(
                v1,
                v2,
                {
                    React.createElement(
                        EntityRow,
                        {
                            entity = u4,
                            onActivated = onActivated,
                            configs = configs,
                            layoutMode = layoutMode,
                        }
                    ),
                }
            ))
        end,
        {
            onActivated,
            renderRow,
            entitiesMap,
            configs,
            layoutMode,
            if not FFlagUserListSurfaceExtensions then nil else firstRowRef,
        }
    ))
end