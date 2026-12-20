-- Script path: game:GetService("CoreGui").RobloxGui.Modules.AvatarEditorPrompts.Components.ItemsList.ListSection
-- Decompile time: 3.39 ms

local CorePackages = game:GetService("CorePackages")
local Cryo = require(CorePackages.Packages.Cryo)
local Roact = require(CorePackages.Packages.Roact)
local RoactGamepad = require(CorePackages.Packages.RoactGamepad)
local t = require(CorePackages.Packages.t)
local RoactFitComponents = (require(CorePackages.Packages.AvatarExperienceDeps)).RoactFitComponents
local ListEntry = require(script.Parent.ListEntry)
local u35 = Roact.PureComponent:extend("ListSection")
u35.validateProps = t.strictInterface({
    headerText = t.string,
    items = t.array(t.string),
    layoutOrder = t.integer,
    isFirstSection = t.boolean,
    isLastSection = t.boolean,
    NextSelectionLeft = t.optional(t.table),
    NextSelectionRight = t.optional(t.table),
    NextSelectionUp = t.optional(t.table),
    NextSelectionDown = t.optional(t.table),
    forwardRef = t.table,
})

function u35.init(a1) -- Line: 29; upvalues: RoactGamepad (val)
    a1.listRefCache = RoactGamepad.createRefCache()
end

function u35.render(a1)
    -- Line: 33
    -- upvalues: Roact (val), RoactGamepad (val), ListEntry (val), RoactFitComponents (val)
    local createElement_3, lastEntryPositionChanged, v1, v2
    local v3 = {}
    local createElement = Roact.createElement
    local v4 = RoactGamepad.Focusable[ListEntry]
    local v5 = {text = a1.props.headerText, hasBullet = false, layoutOrder = 0}
    v5.positionChangedCallback = a1.props.isFirstSection and a1.firstEntryPositionChanged or nil
    v5.NextSelectionDown = #a1.props.items > 0 and a1.listRefCache[1] or nil
    v5[Roact.Ref] = a1.listRefCache[0]
    v3[0] = (createElement(v4, v5))

    for i, v in ipairs(a1.props.items) do
        lastEntryPositionChanged = nil

        if a1.props.isLastSection and i == #a1.props.items then
            lastEntryPositionChanged = a1.lastEntryPositionChanged
        end

        createElement_3 = Roact.createElement
        v2 = RoactGamepad.Focusable[ListEntry]
        v1 = {
            text = v,
            hasBullet = true,
            layoutOrder = i,
            positionChangedCallback = lastEntryPositionChanged,
            NextSelectionUp = a1.listRefCache[i - 1],
        }
        v1.NextSelectionDown = not (i == #a1.props.items) and a1.listRefCache[i + 1]
            or nil
        v1[Roact.Ref] = a1.listRefCache[i]
        v3[i] = (createElement_3(v2, v1))
    end

    return Roact.createElement(
        RoactGamepad.Focusable[RoactFitComponents.FitFrameVertical],
        {
            width = UDim.new(1, 0),
            FillDirection = Enum.FillDirection.Vertical,
            VerticalAlignment = Enum.VerticalAlignment.Top,
            BackgroundTransparency = 1,
            LayoutOrder = a1.props.layoutOrder,
            defaultChild = a1.listRefCache[0],
            NextSelectionLeft = a1.props.NextSelectionLeft,
            NextSelectionRight = a1.props.NextSelectionRight,
            NextSelectionUp = a1.props.NextSelectionUp,
            NextSelectionDown = a1.props.NextSelectionDown,
            [Roact.Ref] = a1.props.forwardRef,
        },
        v3
    )
end

return Roact.forwardRef(function(a1, a2) -- Line: 84; upvalues: Roact (val), u35 (val), Cryo (val)
    return Roact.createElement(
        u35,
        Cryo.Dictionary.join(
            a1,
            {forwardRef = a2}
        )
    )
end)