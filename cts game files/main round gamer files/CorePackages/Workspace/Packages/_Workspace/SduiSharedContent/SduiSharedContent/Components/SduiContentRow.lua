-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.SduiSharedContent.SduiSharedContent.Components.SduiContentRow
-- Decompile time: 7.75 ms

local SduiSharedContent = script:FindFirstAncestor("SduiSharedContent")
local Parent = SduiSharedContent.Parent
local React = require(Parent.React)
local Foundation = require(Parent.Foundation)
local Responsive = require(Parent.Responsive)

require(Parent.SduiCompat)

local FFlagSDUIContentRowSelectable = require(SduiSharedContent.Flags.FFlagSDUIContentRowSelectable)
local FFlagSduiContentRowTrailingHover = require(Parent.SharedFlags).FFlagSduiContentRowTrailingHover
local FFlagSduiContentRowTrailingHoverPointerOnly = require(SduiSharedContent.Flags.FFlagSduiContentRowTrailingHoverPointerOnly)
local View = Foundation.View
local ControlState = Foundation.Enums.ControlState
local CursorType = Foundation.Enums.CursorType
local useCursor = Foundation.Hooks.useCursor

return React.memo(function(a1)
    -- Line: 45
    -- upvalues: FFlagSduiContentRowTrailingHover (val), FFlagSduiContentRowTrailingHoverPointerOnly (val)
    -- upvalues: Responsive (val), React (val), ControlState (val), FFlagSDUIContentRowSelectable (val), useCursor (val)
    -- upvalues: CursorType (val), View (val), Foundation (val)
    -- types: a1: table
    local v1, v2
    local v3 = nil
    local trailingHover = nil

    if FFlagSduiContentRowTrailingHover then
        local u18
        v1 = if not FFlagSduiContentRowTrailingHoverPointerOnly then
            nil
        else
            Responsive.useLastInput() == Responsive.Input.Pointer
        v2, u18 = React.useState(false)
        v3 = React.useCallback(
            function(a1) -- Line: 57; upvalues: u18 (val), ControlState (upval)
                local v1 = true

                if a1 ~= ControlState.Hover then
                    v1 = a1 == ControlState.Pressed
                end

                u18(v1)
            end,
            {}
        )
        trailingHover = if a1.trailingHover == nil then
            a1.trailing
        else
            if not v2 then
                a1.trailing
            else
                if not FFlagSduiContentRowTrailingHoverPointerOnly then
                    a1.trailingHover
                else
                    if not v1 then a1.trailing else a1.trailingHover
    end

    v1 = FFlagSDUIContentRowSelectable and a1.selectable == true
    v2 = if not FFlagSDUIContentRowSelectable then nil else useCursor(CursorType.RoundedRect)
    local createElement = React.createElement
    local v4 = {
        tag = if not a1.tag then "row auto-y gap-large" else a1.tag,
        LayoutOrder = a1.layoutOrder,
        Position = a1.position,
        ZIndex = a1.zIndex,
    }
    v4.Active = a1.onActivated ~= nil
    v4.onActivated = a1.onActivated
    v4.onStateChanged = if not FFlagSduiContentRowTrailingHover then
        nil
    else
        if a1.trailingHover == nil then nil else v3
    v4.selection = {Selectable = v1, SelectionImageObject = if not v1 then nil else v2}
    local v5 = {}
    local stateLayerAffordance = a1.stateLayerAffordance
        or Foundation.Enums.StateLayerAffordance.None
    v5.affordance = stateLayerAffordance
    v4.stateLayer = v5
    v4.testId = a1.testId
    v5 = {
        LeadingColumn = if not a1.leading then
            nil
        else
            React.createElement(
                View,
                {LayoutOrder = 1, tag = a1.leadingTag or "col auto-xy"},
                a1.leading
            ),
    }
    v5.ContentColumn = if not a1.content then
        nil
    else
        React.createElement(
            View,
            {LayoutOrder = 2, tag = a1.contentTag or "col fill gap-small auto-xy"},
            a1.content
        )
    v5.TrailingColumn = if not (if not FFlagSduiContentRowTrailingHover then
        a1.trailing
    else
        trailingHover) then
        nil
    else
        React.createElement(
            View,
            {LayoutOrder = 3, tag = a1.trailingTag or "col auto-xy"},
            if not FFlagSduiContentRowTrailingHover then a1.trailing else trailingHover
        )

    return createElement(View, v4, v5)
end)