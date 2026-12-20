-- Script path: game:GetService("CorePackages").Packages._Index.Foundation.Foundation.Components.Popover.ContentPlugin.usePluginAnchor
-- Decompile time: 6.80 ms

local Foundation = script:FindFirstAncestor("Foundation")
local Parent = Foundation.Parent
local React = require(Parent.React)
local ReactRoblox = require(Parent.ReactRoblox)
local OverlayContext = require(Foundation.Providers.Overlay.OverlayContext)

require(Foundation.Utility.Plugin.StudioUri)
require(Foundation.Components.Types)

local View = require(Foundation.Components.View)
local useUniqueWidget = require(Foundation.Providers.StudioWidgets.useUniqueWidget)

return function(a1, a2)
    -- Line: 19
    -- upvalues: React (val), OverlayContext (val), useUniqueWidget (val), View (val), ReactRoblox (val)
    local u50
    local u5 = React.useContext(OverlayContext)
    local u11 = false

    if a1 ~= nil then
        u11 = typeof(a1) ~= "Instance"
    end

    local v1 = React.useRef(nil)

    if not u11 and typeof(a1) == "Instance" then
        v1.current = a1
    end

    local v2, u25 = React.useState(nil)
    local v3 = React.useRef(nil)
    v3.current = v2
    local v4 = {u25}
    local v5 = React.useCallback(
        function(a1) -- Line: 38; upvalues: u25 (val); types: a1: userdata?
            u25(a1)
        end,
        v4
    )
    local v6 = useUniqueWidget({forwardRef = if not u11 then v1 else v3})
    v4, u50 = React.useState(Vector2.zero)
    local v7, u55 = React.useState(Vector2.one)
    local v8, u60 = React.useState(Vector2.zero)
    local v9 = {a1, u11}

    React.useLayoutEffect(
        function() -- Line: 50; upvalues: u11 (val), a1 (val), u50 (val), u55 (val)
            if u11 and a1 ~= nil then
                local u2 = a1

                local function updateFromAnchor() -- Line: 56; upvalues: u50 (upval), u2 (val), u55 (upval)
                    u50(u2.AbsolutePosition)
                    u55(u2.AbsoluteSize)
                end

                u50(u2.AbsolutePosition)
                u55(u2.AbsoluteSize)

                local u17 = (u2:GetPropertyChangedSignal("AbsolutePosition")):Connect(updateFromAnchor)
                local u25 = (u2:GetPropertyChangedSignal("AbsoluteSize")):Connect(updateFromAnchor)

                return function() -- Line: 66; upvalues: u17 (val), u25 (val)
                    u17:Disconnect()
                    u25:Disconnect()
                end
            end
        end,
        v9
    )

    local useLayoutEffect_2 = React.useLayoutEffect
    v9 = {u5.requestOverlay, u11}

    useLayoutEffect_2(
        function() -- Line: 72; upvalues: u11 (val), u5 (val)
            if u11 then
                u5.requestOverlay()
            end
        end,
        v9
    )

    local useLayoutEffect_3 = React.useLayoutEffect
    v9 = {u5.instance, u11}

    useLayoutEffect_3(
        function() -- Line: 78; upvalues: u11 (val), u5 (val), u60 (val)
            if not u11 then
                return
            end

            local instance = u5.instance

            if instance ~= nil and instance:IsA("GuiObject") then
                u60(instance.AbsolutePosition)

                local u18 = (instance:GetPropertyChangedSignal("AbsolutePosition")):Connect(function()
                    -- Line: 89
                    -- upvalues: u60 (upval), instance (val)
                    u60(instance.AbsolutePosition)
                end)

                return function() -- Line: 95; upvalues: u18 (val)
                    u18:Disconnect()
                end
            end

            u60(Vector2.zero)
        end,
        v9
    )

    local v10 = false

    if a1 ~= nil then
        v10 = not u11 or u5.instance ~= nil
    end

    local v11 = nil

    if u11 and u5.instance then
        v11 = ReactRoblox.createPortal(
            React.createElement(
                View,
                {
                    Visible = true,
                    Position = UDim2.fromOffset(v4.X - v8.X, v4.Y - v8.Y),
                    Size = UDim2.fromOffset(v7.X, v7.Y),
                    ref = v5,
                }
            ),
            u5.instance
        )
    end

    return {
        uri = if a2 == nil then v6.uri else a2,
        element = v11,
        isVirtual = u11,
        isReady = if a2 == nil then v10 else true,
    }
end