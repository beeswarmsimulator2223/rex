-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.UserList.UserList.Components.VerticalUserList.VerticalUserListSection
-- Decompile time: 3.44 ms

local UserList = script:FindFirstAncestor("UserList")
local Parent = UserList.Parent
local React = require(Parent.React)

require(UserList.Common.Enums)

local View = (require(Parent.Foundation)).View
require(UserList.Common.Types)

local UserListHeader = require(UserList.Components.UserListHeader)
local UserListFooter = require(UserList.Components.UserListFooter)
local VerticalUserList = require(script.Parent.VerticalUserList)
local FFlagUserListCtaIntegrationEnabled = require(Parent.SharedFlags).FFlagUserListCtaIntegrationEnabled
local FFlagUserListSurfaceExtensions = require(Parent.SharedFlags).FFlagUserListSurfaceExtensions
local FFlagUserListRowSelectionOriginSource = require(UserList.Flags.FFlagUserListRowSelectionOriginSource)

return function(a1)
    -- Line: 47
    -- upvalues: React (val), View (val), UserListHeader (val), UserListFooter (val), VerticalUserList (val)
    -- upvalues: FFlagUserListRowSelectionOriginSource (val), FFlagUserListCtaIntegrationEnabled (val)
    -- upvalues: FFlagUserListSurfaceExtensions (val)
    -- types: a1: table
    local v1 = if not a1.header then
        nil
    else
        React.createElement(
            View,
            {
                tag = "size-full-0 auto-y padding-bottom-small",
                LayoutOrder = if a1.isScrollEnabled then nil else 1,
            },
            {HeaderContent = React.createElement(UserListHeader, a1.header)}
        )
    local v2 = if not a1.hasMore or not a1.onLoadMore then
        nil
    else
        React.createElement(
            View,
            {
                tag = "size-full-0 auto-y padding-top-large",
                LayoutOrder = if a1.isScrollEnabled then nil else 3,
            },
            {
                FooterContent = React.createElement(
                    UserListFooter,
                    {hasMore = a1.hasMore, onLoadMore = a1.onLoadMore}
                ),
            }
        )

    if #a1.entities == 0 then
        return nil
    end

    if a1.isScrollEnabled then
        return React.createElement(
            VerticalUserList,
            {
                isScrollEnabled = true,
                entities = a1.entities,
                initialRowCount = a1.initialRowCount,
                onRowSelected = a1.onRowSelectedOverride,
                rowSelectionConfig = if not FFlagUserListRowSelectionOriginSource then nil else a1.rowSelectionConfig,
                ListHeaderComponent = v1,
                ListFooterComponent = v2,
                renderRow = a1.renderRow,
                ctaConfig = if not FFlagUserListCtaIntegrationEnabled then nil else a1.ctaConfig,
                layoutOrder = a1.layoutOrder,
                configs = a1.configs,
                onEndReached = if not FFlagUserListSurfaceExtensions then nil else a1.onEndReached,
                firstRowRef = if not FFlagUserListSurfaceExtensions then nil else a1.firstRowRef,
            }
        )
    end

    return React.createElement(
        View,
        {tag = "col size-full-0 auto-y", LayoutOrder = a1.layoutOrder},
        {
            Header = v1,
            List = React.createElement(
                VerticalUserList,
                {
                    layoutOrder = 2,
                    isScrollEnabled = false,
                    entities = a1.entities,
                    initialRowCount = a1.initialRowCount,
                    onRowSelected = a1.onRowSelectedOverride,
                    rowSelectionConfig = if not FFlagUserListRowSelectionOriginSource then nil else a1.rowSelectionConfig,
                    renderRow = a1.renderRow,
                    ctaConfig = if not FFlagUserListCtaIntegrationEnabled then nil else a1.ctaConfig,
                    configs = a1.configs,
                    firstRowRef = if not FFlagUserListSurfaceExtensions then nil else a1.firstRowRef,
                }
            ),
            Footer = v2,
        }
    )
end