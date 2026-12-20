-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AvatarExperienceCommon.AvatarExperienceCommon.Components.ContextualActionButton.ContextualActionButton
-- Decompile time: 6.45 ms

local Parent = script:FindFirstAncestor("AvatarExperienceCommon").Parent
local React = require(Parent.React)
local Foundation = require(Parent.Foundation)
local useTokens = Foundation.Hooks.useTokens
local u14 = {affordance = Foundation.Enums.StateLayerAffordance.None}

local function getHoverTransparency(a1) -- Line: 13
    if a1 then
        return 0
    end

    return 0.2
end

local function useHoverBinding() -- Line: 17; upvalues: React (val), Foundation (val)
    local v1, u4 = React.useBinding(false)
    return v1,
        (React.useCallback(
            function(a1) -- Line: 21; upvalues: Foundation (upval), u4 (val)
                if a1 == Foundation.Enums.ControlState.Default then
                    u4(false)
                    return
                end

                if a1 == Foundation.Enums.ControlState.Hover then
                    u4(true)
                end
            end,
            {}
        ))
end

return React.forwardRef(function(a1, a2)
    -- Line: 45
    -- upvalues: useTokens (val), useHoverBinding (val), React (val), Foundation (val), u14 (val)
    -- upvalues: getHoverTransparency (val)
    -- types: a1: table
    local u3 = useTokens()
    local v1, v2 = useHoverBinding()
    local useCallback = React.useCallback
    local v3 = {a1.isActive, u3}
    local v4 = useCallback(
        function(a1_2) -- Line: 50; upvalues: u3 (val), a1 (val)
            if a1_2 then
                return u3.Color.Shift.Shift_200
            end

            if a1.isActive then
                return u3.Color.Shift.Shift_400
            end

            return {Transparency = 1, Color3 = u3.Color.Shift.Shift_200.Color3}
        end,
        v3
    )
    local createElement = React.createElement
    local View = Foundation.View
    local v5 = {
        tag = "radius-circle clip auto-xy",
        ref = a2,
        backgroundStyle = u3.Color.OverMedia.OverMedia_0,
        LayoutOrder = a1.LayoutOrder,
        stateLayer = u14,
        onStateChanged = if not a1.disabled then v2 else nil,
        onActivated = a1.onActivated,
        disabled = a1.disabled,
        selection = {Selectable = a1.Selectable or false},
    }
    local v6 = {}
    local createElement_2 = React.createElement
    local View_2 = Foundation.View
    local v7 = {tag = "padding-small radius-circle clip auto-xy"}
    local v8 = if not a1.size then
        UDim2.fromScale(1, 1)
    else
        UDim2.new(a1.size, a1.size)
    v7.Size = v8
    local GroupTransparencyOverwrite = a1.GroupTransparencyOverwrite or v1:map(getHoverTransparency)
    v7.GroupTransparency = GroupTransparencyOverwrite
    v7.backgroundStyle = v1:map(v4)
    v6.HoverHandler = createElement_2(
        View_2,
        v7,
        {Children = React.createElement(React.Fragment, nil, a1.children)}
    )

    return createElement(View, v5, v6)
end)