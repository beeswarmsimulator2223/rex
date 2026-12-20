-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.InExperienceSideSheet.InExperienceSideSheet.Utils.buildSessionActionButtonLayout
-- Decompile time: 5.08 ms

local InExperienceSideSheet = script:FindFirstAncestor("InExperienceSideSheet")
local Parent = InExperienceSideSheet.Parent
local React = require(Parent.React)
local View = (require(Parent.Foundation)).View
local Enums = require(InExperienceSideSheet.Common.Enums)

require(InExperienceSideSheet.Common.Types)

local ShortcutButton = require(InExperienceSideSheet.Components.ShortcutButton)
local FFlagSideSheetEmphasizeLeave = (require(InExperienceSideSheet.Flags)).FFlagSideSheetEmphasizeLeave
local ButtonWidth = Enums.ButtonWidth

local function createShortcutButton(a1, a2, a3)
    -- Line: 23
    -- upvalues: React (val), ShortcutButton (val), FFlagSideSheetEmphasizeLeave (val)
    -- types: a2: number
    return React.createElement(
        ShortcutButton,
        {
            label = a1.label,
            getShortcutIcon = a1.getShortcutIcon,
            getOnActivated = a1.getOnActivated,
            getIsEnabled = a1.getIsEnabled,
            width = a3,
            layoutOrder = a2,
            isEmphasized = a1.isEmphasized,
            testId = if not FFlagSideSheetEmphasizeLeave then nil else a1.testId,
        }
    )
end

local function buildHalfWidthRowLayoutItem(a1, a2)
    -- Line: 40
    -- upvalues: createShortcutButton (val), ButtonWidth (val), React (val), View (val)
    -- types: a1: table, a2: number
    local v1

    if #a1 == 1 then
        v1 = a1[1]
        return {key = v1.name, node = createShortcutButton(v1, a2, ButtonWidth.Full)}
    end

    v1 = {}

    for i, j in a1 do
        v1[j.name] = (createShortcutButton(j, i, ButtonWidth.Half))
    end

    return {
        key = "HalfWidthRow_" .. a2,
        node = React.createElement(
            View,
            {tag = "row gap-small size-full-0 auto-y", LayoutOrder = a2},
            v1
        ),
    }
end

return function(a1)
    -- Line: 66
    -- upvalues: buildHalfWidthRowLayoutItem (val), ButtonWidth (val), createShortcutButton (val)
    -- types: a1: table
    local v1, width
    local u77 = {}
    local u57 = 0
    local u78 = {}

    local function flushHalfRow()
        -- Line: 71
        -- upvalues: u78 (val), u57 (ref), buildHalfWidthRowLayoutItem (upval), u77 (val)
        if #u78 == 0 then
            return
        end

        u57 = u57 + 1
        local v1 = buildHalfWidthRowLayoutItem(u78, u57)
        u77[v1.key] = v1.node

        table.clear(u78)
    end

    local v2 = a1
    local v3 = nil
    local v4 = nil

    for i, j in v2, v3, v4 do
        width = j.width or ButtonWidth.Full

        if width ~= ButtonWidth.Half then
            if #u78 ~= 0 then
                u57 = u57 + 1
                v1 = buildHalfWidthRowLayoutItem(u78, u57)
                u77[v1.key] = v1.node

                table.clear(u78)
            end

            u57 = u57 + 1
            u77[j.name] = (createShortcutButton(j, u57, ButtonWidth.Full))
        else
            table.insert(u78, j)

            if #u78 == 2 and #u78 ~= 0 then
                u57 = u57 + 1
                v1 = buildHalfWidthRowLayoutItem(u78, u57)
                u77[v1.key] = v1.node

                table.clear(u78)
            end
        end
    end

    if #u78 ~= 0 then
        u57 = u57 + 1
        v2 = buildHalfWidthRowLayoutItem(u78, u57)
        u77[v2.key] = v2.node

        table.clear(u78)
    end

    return u77
end