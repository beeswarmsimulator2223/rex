-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.CapturesCommon.CapturesCommon.Components.ZoomView
-- Decompile time: 0.98 ms

local Parent_2 = script.Parent.Parent
local Parent = Parent_2.Parent
local Foundation = require(Parent.Foundation)
local React = require(Parent.React)
local View = Foundation.View
local useZoomController = require(Parent_2.Hooks.useZoomController)

return function(a1) -- Line: 17; upvalues: useZoomController (val), React (val), View (val); types: a1: table
    local u7, v1 = useZoomController(if a1.active == nil then true else a1.active)
    local useEffect = React.useEffect
    local v2 = {u7, a1.onZoomStatusChanged}

    useEffect(
        function() -- Line: 22; upvalues: a1 (val), u7 (val)
            if a1.onZoomStatusChanged then
                a1.onZoomStatusChanged(u7)
            end
        end,
        v2
    )

    return React.createElement(
        View,
        {
            tag = "anchor-center-center position-center-center size-full bg-action-subtle",
            ZIndex = 1,
            ref = v1,
        },
        {ZoomItem = React.createElement(React.Fragment, nil, a1.children)}
    )
end