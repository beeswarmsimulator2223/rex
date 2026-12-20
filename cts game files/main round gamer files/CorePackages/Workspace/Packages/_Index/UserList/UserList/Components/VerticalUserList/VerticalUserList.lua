-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.UserList.UserList.Components.VerticalUserList.VerticalUserList
-- Decompile time: 9.25 ms

local UserList = script:FindFirstAncestor("UserList")
local Parent = UserList.Parent
local React = require(Parent.React)
local Cryo = require(Parent.Cryo)
local View = require(Parent.Foundation).View
local FlatList = require(Parent.VirtualizedList).FlatList

require(UserList.Common.Types)

local Enums = require(UserList.Common.Enums)
local useEntities = require(UserList.Hooks.useEntities)
local useEntitySelectionHandler = require(UserList.Hooks.useEntitySelectionHandler)
local useRenderEntity = require(UserList.Hooks.useRenderEntity)
local useFixedRowLayout = require(UserList.Hooks.useFixedRowLayout)
local FFlagUserListCtaIntegrationEnabled = require(Parent.SharedFlags).FFlagUserListCtaIntegrationEnabled
local FFlagUserListSurfaceExtensions = require(Parent.SharedFlags).FFlagUserListSurfaceExtensions
local FFlagUserListRowSelectionOriginSource = require(UserList.Flags.FFlagUserListRowSelectionOriginSource)
local FFlagUserListDisableVirtualizationConfig = require(UserList.Flags.FFlagUserListDisableVirtualizationConfig)
local FFlagUserListFixedRowHeightConfig = require(Parent.SharedFlags).FFlagUserListFixedRowHeightConfig
local Cta = if not FFlagUserListCtaIntegrationEnabled then nil else require(UserList.Cta)
local u68 = {BackgroundTransparency = 1, ScrollBarThickness = 0, BorderSizePixel = 0}
local u74 = Cryo.Dictionary.join(
    u68,
    {Selectable = false}
)
local u75 = {BackgroundTransparency = 1}

local function keyExtractor(a1, a2) -- Line: 71
    return a1
end

local function VerticalUserList(a1)
    -- Line: 75
    -- upvalues: useEntities (val), useEntitySelectionHandler (val), FFlagUserListRowSelectionOriginSource (val)
    -- upvalues: React (val), useRenderEntity (val), Enums (val), FFlagUserListSurfaceExtensions (val)
    -- upvalues: FFlagUserListFixedRowHeightConfig (val), useFixedRowLayout (val), View (val), FlatList (val)
    -- upvalues: keyExtractor (val), FFlagUserListDisableVirtualizationConfig (val), u74 (val), u68 (val), u75 (val)
    -- types: a1: table
    local u62, v1, v2, v3
    local v4 = useEntities(a1.entities)
    local v5 = useEntitySelectionHandler(a1.onRowSelected, if not FFlagUserListRowSelectionOriginSource then nil else a1.rowSelectionConfig)
    local useMemo = React.useMemo
    local v6 = {a1.entities, a1.initialRowCount}
    local u20 = useMemo(
        function() -- Line: 83; upvalues: a1 (val)
            if a1.initialRowCount and a1.initialRowCount < #a1.entities then
                local v1 = {}
                local initialRowCount = a1.initialRowCount

                for i = 1, initialRowCount do
                    table.insert(v1, a1.entities[i])
                end

                return v1
            end

            return a1.entities
        end,
        v6
    )
    local v7 = {u20}
    local u26 = React.useMemo(
        function() -- Line: 95; upvalues: u20 (val)
            local v1 = {}

            for i, j in u20 do
                table.insert(v1, j.id)
            end

            return v1
        end,
        v7
    )
    local u42 = useRenderEntity({
        entitiesMap = v4.entitiesMap,
        onActivated = v5,
        renderRow = a1.renderRow,
        configs = a1.configs,
        layoutMode = Enums.LayoutMode.Vertical,
        firstRowRef = if not FFlagUserListSurfaceExtensions then nil else a1.firstRowRef,
    })

    if not FFlagUserListFixedRowHeightConfig then
        u62 = nil
    else
        v3 = false

        if a1.configs ~= nil then
            v3 = a1.configs.fixedRowHeight == true
        end

        u62 = useFixedRowLayout(v3, not not a1.ListHeaderComponent)
    end

    local v8 = {u42, if not FFlagUserListFixedRowHeightConfig then nil else u62}
    v3 = React.useCallback(
        function(a1) -- Line: 120; upvalues: u42 (val), FFlagUserListFixedRowHeightConfig (upval), u62 (val)
            return u42(a1.item, a1.index, if not FFlagUserListFixedRowHeightConfig then nil else if not u62 then nil else u62.itemSize)
        end,
        v8
    )

    if #a1.entities == 0 then
        return nil
    end

    if not a1.isScrollEnabled then
        local createElement_4 = React.createElement
        v8 = View
        v1 = {tag = "size-full-0 auto-y col gap-xxsmall", LayoutOrder = a1.layoutOrder}
        v2 = {}
        local createElement_5 = React.createElement
        local Fragment = React.Fragment
        local v9 = {u26, u42}
        local v10 = React.useMemo(
            function() -- Line: 182; upvalues: u26 (val), React (upval), View (upval), u42 (val)
                local createElement, v1, v2
                local v3 = {}

                for i, v in ipairs(u26) do
                    createElement = React.createElement
                    v1 = View
                    v2 = {Content = u42(v, i)}
                    v3[i] = (createElement(
                        v1,
                        {tag = "size-full-0 auto-y", key = v, LayoutOrder = i},
                        v2
                    ))
                end

                return v3
            end,
            v9
        )
        v2.EntityRows = createElement_5(
            Fragment,
            {},
            unpack(v10)
        )

        return createElement_4(v8, v1, v2)
    end

    local createElement = React.createElement
    v8 = View
    v1 = {tag = "size-full-0 fill", LayoutOrder = a1.layoutOrder}
    v2 = {}
    local createElement_2 = React.createElement
    local v11 = {
        windowSize = 3,
        initialNumToRender = 10,
        onEndReachedThreshold = 2,
        data = u26,
        renderItem = v3,
        keyExtractor = keyExtractor,
    }
    v11.disableVirtualization = if not FFlagUserListDisableVirtualizationConfig then
        nil
    else
        if not a1.configs then
            nil
        else
            if not a1.configs.disableVirtualization then nil else true
    v11.getItemLayout = if not FFlagUserListFixedRowHeightConfig then
        nil
    else
        if not u62 then nil else u62.getItemLayout
    v11.onEndReached = if not FFlagUserListSurfaceExtensions then nil else a1.onEndReached
    v11.style = if not FFlagUserListSurfaceExtensions then
        u68
    else
        if not a1.configs then
            u68
        else
            if not a1.configs.disableRowActivation then u68 else u74
    v11.contentContainerStyle = u75
    local ListHeaderComponent = if not FFlagUserListFixedRowHeightConfig
        or not u62 or not a1.ListHeaderComponent then
        a1.ListHeaderComponent
    else
        React.createElement(
            View,
            {tag = "size-full-0 auto-y", onAbsoluteSizeChanged = u62.onHeaderSizeChanged},
            {Header = a1.ListHeaderComponent}
        )
    v11.ListHeaderComponent = ListHeaderComponent
    v11.ListFooterComponent = a1.ListFooterComponent
    v2.List = createElement_2(FlatList, v11)

    return createElement(v8, v1, v2)
end

if FFlagUserListCtaIntegrationEnabled then
    return function(a1) -- Line: 200; upvalues: Cta (val), React (val), VerticalUserList (val); types: a1: table
        local v1 = false

        if Cta ~= nil then
            v1 = a1.ctaConfig ~= nil
        end

        if v1 then
            return React.createElement(
                Cta.CtaRenderRowBridge,
                {
                    ctaConfig = a1.ctaConfig,
                    renderRow = a1.renderRow,
                    render = function(a1_2) -- Line: 207; upvalues: a1 (val), React (upval), VerticalUserList (upval)
                        local v1 = table.clone(a1)
                        v1.renderRow = a1_2

                        return React.createElement(VerticalUserList, v1)
                    end,
                }
            )
        end

        return React.createElement(VerticalUserList, a1)
    end
end

return VerticalUserList