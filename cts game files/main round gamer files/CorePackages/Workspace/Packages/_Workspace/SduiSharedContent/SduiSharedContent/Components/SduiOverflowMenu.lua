-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.SduiSharedContent.SduiSharedContent.Components.SduiOverflowMenu
-- Decompile time: 8.23 ms

local Parent = script:FindFirstAncestor("SduiSharedContent").Parent
local React = require(Parent.React)
local AppBlox = require(Parent.AppBlox)
local OverflowMenu = AppBlox.OverflowMenu
local getOverflowMenuSignalStore = AppBlox.getOverflowMenuSignalStore
local useBackButtonBinding = (require(Parent.SduiSharedUtilities)).useBackButtonBinding
local useUidRefString = require(Parent.SduiCoreSystem).useUidRefString

require(Parent.SduiCompat)

local Foundation = require(Parent.Foundation)
local FFlagLuaAppSduiGameTileFeedback = require(Parent.SharedFlags).FFlagLuaAppSduiGameTileFeedback
local FFlagSduiOverflowMenuHideWhenEmpty = (require(Parent.SharedFlags)).FFlagSduiOverflowMenuHideWhenEmpty

local function addMenuItemTelemetry(a1) -- Line: 58; types: a1: table
    local v1
    local v2 = {}

    for i, j in a1 do
        if typeof(j.id) == "string" and j.id ~= "" then
            table.insert(v2, j.id)
        end
    end

    local u50 = table.concat(v2, ",")
    local v3 = {}
    local v4 = nil
    local v5 = nil

    for k, n in a1, v4, v5 do
        if not n.onActivated or typeof(n.id) ~= "string" then
            table.insert(v3, n)
        elseif n.id ~= "" then
            v1 = table.clone(n)

            function v1.onActivated(a1, a2, a3)
                -- Line: 75
                -- upvalues: n (val), u50 (val)
                -- types: a2: userdata?, a3: table?
                n.onActivated(
                    nil,
                    nil,
                    {menuItemId = n.id, availableMenuItemIds = u50}
                )
            end

            table.insert(v3, v1)
        else
            table.insert(v3, n)
        end
    end

    return v3
end

return React.memo(function(a1)
    -- Line: 87
    -- upvalues: useUidRefString (val), FFlagLuaAppSduiGameTileFeedback (val), React (val), addMenuItemTelemetry (val)
    -- upvalues: getOverflowMenuSignalStore (val), useBackButtonBinding (val), FFlagSduiOverflowMenuHideWhenEmpty (val)
    -- upvalues: Foundation (val), OverflowMenu (val)
    -- types: a1: table
    local v1
    local v2 = useUidRefString()
    local menuKey = if not FFlagLuaAppSduiGameTileFeedback or not a1.menuKey then
        ("sdui-overflow-menu-%*"):format(v2.current)
    else
        a1.menuKey
    local anchorPoint = a1.anchorPoint or Vector2.new(0, 0)
    local position = a1.position or UDim2.new(0, 0, 0, 0)
    local hasOverflowButton = nil
    local shouldShowAnchor = nil

    if FFlagLuaAppSduiGameTileFeedback then
        hasOverflowButton = if a1.hasOverflowButton ~= nil then a1.hasOverflowButton else true
        shouldShowAnchor = if a1.shouldShowAnchor ~= nil then a1.shouldShowAnchor else true
    end

    local v3 = nil

    if FFlagLuaAppSduiGameTileFeedback then
        local useMemo = React.useMemo
        v1 = {a1.items, a1.includeMenuItemTelemetry}
        v3 = useMemo(
            function() -- Line: 105; upvalues: a1 (val), addMenuItemTelemetry (upval)
                if not a1.includeMenuItemTelemetry then
                    return a1.items
                end

                return (addMenuItemTelemetry(a1.items))
            end,
            v1
        )
    end

    v1 = {menuKey}
    local v4 = useBackButtonBinding(
        (React.useCallback(
            function() -- Line: 115; upvalues: getOverflowMenuSignalStore (upval), menuKey (val)
                getOverflowMenuSignalStore().closeMenu(menuKey)
            end,
            v1
        ))
    )
    local items = if not FFlagLuaAppSduiGameTileFeedback then a1.items else v3
    local v5 = 0
    local v6 = items

    for i in v6 do
        v5 = v5 + 1
    end

    if v5 ~= #items then
        v6 = {}

        for j, k in items do
            table.insert(v6, k)
        end

        items = v6
    end

    if FFlagSduiOverflowMenuHideWhenEmpty and #items == 0 then
        return nil
    end

    local v7 = {anchorPoint = if not (a1.layoutOrder ~= nil) then anchorPoint else nil}
    v7.anchorPosition = if not v6 then position else nil
    v7.menuItems = items
    v7.menuKey = menuKey
    v7.buttonVariant = a1.buttonVariant
    v7.buttonIconSize = a1.buttonSize
    v7.buttonIcon = a1.buttonIcon
    v7.buttonIconBackgroundStyle = a1.buttonIconBackgroundStyle
    v7.menuItemSize = a1.menuItemSize
    v7.popoverAlign = a1.popoverAlign
    v7.popoverSide = a1.popoverSide
    v7.menuWidth = a1.menuWidth
    v7.hasOverflowButton = if not FFlagLuaAppSduiGameTileFeedback then true else hasOverflowButton
    v7.shouldShowAnchor = if not FFlagLuaAppSduiGameTileFeedback then true else shouldShowAnchor
    v7.buttonIsCircular = a1.buttonIsCircular
    v7.buttonTag = a1.buttonTag
    v7.setFocusRef = if not FFlagLuaAppSduiGameTileFeedback then
        v4
    else
        if not a1.setFocusRef then v4 else a1.setFocusRef
    v7.onMenuOpenChanged = if not FFlagLuaAppSduiGameTileFeedback then nil else a1.onMenuOpenChanged
    v7.zIndex = if not FFlagLuaAppSduiGameTileFeedback then nil else a1.zIndex

    if v6 then
        return React.createElement(
            Foundation.View,
            {tag = "auto-xy", LayoutOrder = a1.layoutOrder},
            {OverflowMenu = React.createElement(OverflowMenu, v7)}
        )
    end

    return React.createElement(OverflowMenu, v7)
end)