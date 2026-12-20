-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.SduiSharedContent.SduiSharedContent.Components.SduiDropdownChip
-- Decompile time: 9.30 ms

local SduiSharedContent = script:FindFirstAncestor("SduiSharedContent")
local Parent = SduiSharedContent.Parent
local Foundation = require(Parent.Foundation)
local React = require(Parent.React)
local SduiCoreSystem = require(Parent.SduiCoreSystem)
local useDropdownChipFocusNavigation = require(SduiSharedContent.Components.useDropdownChipFocusNavigation)
local Chip = Foundation.Chip
local Menu = Foundation.Menu
local reportUnifiedLoggingAction = SduiCoreSystem.reportUnifiedLoggingAction
local u22 = {actionType = "OpenDropdownChip"}

local function compact(a1) -- Line: 44; types: a1: table
    local v1 = {}
    local v2 = a1

    for i = 1, (table.maxn(a1)) do
        if v2[i] ~= nil then
            table.insert(v1, v2[i])
        end
    end

    return v1
end

local function getFocusedItemIndex(a1) -- Line: 55; types: a1: table
    local v1 = nil

    for i, j in a1 do
        if not j.isDisabled then
            if j.isChecked then
                return i
            end

            v1 = v1 or i
        end
    end

    return v1
end

return React.memo(function(a1)
    -- Line: 68
    -- upvalues: React (val), useDropdownChipFocusNavigation (val), compact (val), reportUnifiedLoggingAction (val)
    -- upvalues: u22 (val), Menu (val), Chip (val)
    -- types: a1: table
    local v1, u5 = React.useState(false)
    local v2 = useDropdownChipFocusNavigation(u5)
    local closeMenu = v2.closeMenu
    local setFocusedItemRef = v2.setFocusedItemRef
    local items = a1.items
    local v3 = {items, closeMenu, setFocusedItemRef}
    local v4 = React.useMemo(
        function() -- Line: 75; upvalues: compact (upval), items (val), closeMenu (val), setFocusedItemRef (val)
            local id, v1
            local v2 = items or {}
            local v3 = compact(v2)
            local v4 = nil
            local v5 = nil
            local v6 = nil

            for i, j in v3, v5, v6 do
                if not j.isDisabled then
                    if not j.isChecked then
                        v4 = v4 or i
                        continue
                    else
                        v2 = i
                    end

                    v4 = {}
                    v5 = nil
                    v6 = nil

                    for k, n in v3, v5, v6 do
                        v1 = {}
                        id = n.id or tostring(k)
                        v1.id = id
                        v1.text = n.text
                        v1.isChecked = n.isChecked
                        v1.isDisabled = n.isDisabled

                        function v1.onActivated() -- Line: 85; upvalues: closeMenu (upval), n (val)
                            closeMenu()

                            if n.onActivated then
                                n.onActivated()
                            end
                        end

                        v1.ref = if k ~= v2 then nil else setFocusedItemRef

                        table.insert(v4, v1)
                    end

                    return v4
                end
            end

            v2 = v4
            v4 = {}
            v5 = nil
            v6 = nil

            for m, i5 in v3, v5, v6 do
                v1 = {}
                id = i5.id or tostring(m)
                v1.id = id
                v1.text = i5.text
                v1.isChecked = i5.isChecked
                v1.isDisabled = i5.isDisabled

                function v1.onActivated() -- Line: 85; upvalues: closeMenu (upval), i5 (val)
                    closeMenu()

                    if i5.onActivated then
                        i5.onActivated()
                    end
                end

                v1.ref = if m ~= v2 then nil else setFocusedItemRef

                table.insert(v4, v1)
            end

            return v4
        end,
        v3
    )
    local sduiContext = a1.sduiContext
    local analyticsContext = a1.analyticsContext
    local u25 = #v4 > 0

    return React.createElement(
        Menu,
        {
            isOpen = v1,
            items = v4,
            onPressedOutside = closeMenu,
            ref = v2.menuRef,
            LayoutOrder = a1.layoutOrder,
            AnchorPoint = a1.anchorPoint,
            Position = a1.position,
            Visible = a1.visible,
            ZIndex = a1.zIndex,
        },
        {
            Chip = React.createElement(
                Chip,
                {
                    trailing = "chevron-small-down",
                    text = a1.text,
                    isChecked = a1.isChecked,
                    onActivated = if not v1 then
                        (React.useCallback(
                            function()
                                -- Line: 100
                                -- upvalues: u25 (val), u5 (val), analyticsContext (val)
                                -- upvalues: reportUnifiedLoggingAction (upval), sduiContext (val), u22 (upval)
                                if not u25 then
                                    return
                                end

                                u5(true)

                                if analyticsContext then
                                    reportUnifiedLoggingAction(sduiContext, u22, analyticsContext)
                                end
                            end,
                            {u25, sduiContext, analyticsContext}
                        ))
                    else
                        closeMenu,
                    ref = v2.chipRef,
                    testId = a1.testId,
                }
            ),
        }
    )
end)