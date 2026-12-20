-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.ChatUIPrimitives.ChatUIPrimitives.Components.ExpressionTray.ExpressionSheetView
-- Decompile time: 5.59 ms

local GuiService = game:GetService("GuiService")
local ChatUIPrimitives = script:FindFirstAncestor("ChatUIPrimitives")
local Parent = ChatUIPrimitives.Parent
local Foundation = require(Parent.Foundation)
local React = require(Parent.React)
local ReactRoblox = require(Parent.ReactRoblox)
local ReactUtils = require(Parent.ReactUtils)
local Otter = require(Parent.Otter)
local useDismissOnEscapeOrMenu = require(ChatUIPrimitives.Hooks.useDismissOnEscapeOrMenu)
local FFlagExpChatExpressionTrayReducedMotion = require(ChatUIPrimitives.Flags.FFlagExpChatExpressionTrayReducedMotion)
local useEventConnection = ReactUtils.useEventConnection
local u35 = {dampingRatio = 1, frequency = 3.5}

local function getSafeInsets() -- Line: 43; upvalues: GuiService (val)
    local InsetArea = GuiService:GetInsetArea(Enum.ScreenInsets.DeviceSafeInsets)
    local InsetArea_2 = GuiService:GetInsetArea(Enum.ScreenInsets.None)

    return {
        left = math.max(0, InsetArea.Min.X - InsetArea_2.Min.X),
        right = math.max(0, InsetArea_2.Max.X - InsetArea.Max.X),
        bottom = math.max(0, InsetArea_2.Max.Y - InsetArea.Max.Y),
    }
end

local function insetsEqual(a1, a2) -- Line: 53; types: a1: table, a2: table
    local v1 = false

    if a1.left == a2.left then
        v1 = false

        if a1.right == a2.right then
            v1 = a1.bottom == a2.bottom
        end
    end

    return v1
end

return React.memo(function(a1)
    -- Line: 57
    -- upvalues: Foundation (val), FFlagExpChatExpressionTrayReducedMotion (val), React (val), getSafeInsets (val)
    -- upvalues: useEventConnection (val), Otter (val), u35 (val), useDismissOnEscapeOrMenu (val), ReactRoblox (val)
    -- types: a1: table
    local v1 = Foundation.Hooks.useOverlay()
    local reducedMotion = false

    if FFlagExpChatExpressionTrayReducedMotion then
        reducedMotion = Foundation.Hooks.usePreferences().reducedMotion
    end

    local isOpen = a1.isOpen
    local v2 = a1.height or 240
    local v3, u20 = React.useState(false)
    local u24, u25 = React.useBinding(1)
    local u29 = React.useRef(nil)
    local v4, u34 = React.useState(getSafeInsets)
    local v5 = React.useCallback(
        function() -- Line: 74; upvalues: u34 (val), getSafeInsets (upval)
            u34(function(a1) -- Line: 75; upvalues: getSafeInsets (upval)
                local v1 = getSafeInsets()
                local v2 = false

                if a1.left == v1.left then
                    v2 = false

                    if a1.right == v1.right then
                        v2 = a1.bottom == v1.bottom
                    end
                end

                if v2 then
                    return a1
                end

                return v1
            end)
        end,
        {}
    )

    useEventConnection(if v1 == nil then nil else v1:GetPropertyChangedSignal("AbsoluteSize"), v5)

    local u55 = v2 + v4.bottom
    local v6 = {isOpen, reducedMotion}

    React.useEffect(
        function()
            -- Line: 87
            -- upvalues: reducedMotion (ref), u29 (val), u25 (val), isOpen (val), u20 (val), Otter (upval), u24 (val)
            -- upvalues: u35 (upval)
            if reducedMotion then
                if u29.current then
                    u29.current:destroy()

                    u29.current = nil
                end

                u25(if not isOpen then 1 else 0)
                u20(isOpen)

                return
            end

            if not isOpen then
                if u29.current then
                    local v1 = u35
                    u29.current:setGoal((Otter.spring(1, v1)))

                    u29.current:onComplete(function() -- Line: 106; upvalues: u20 (upval)
                        u20(false)
                    end)
                end

                return
            end

            u20(true)

            if u29.current then
                u29.current:destroy()
            end

            local v2 = Otter.createSingleMotor(u24:getValue())
            u29.current = v2

            v2:onStep(u25)

            local v3 = u35
            v2:setGoal((Otter.spring(0, v3)))
        end,
        v6
    )

    React.useEffect(
        function() -- Line: 112; upvalues: u29 (val)
            return function() -- Line: 113; upvalues: u29 (upval)
                if u29.current then
                    u29.current:destroy()

                    u29.current = nil
                end
            end
        end,
        {}
    )

    useDismissOnEscapeOrMenu(isOpen, a1.onPressedOutside)

    if v3 and v1 ~= nil then
        local v7
        local createPortal = ReactRoblox.createPortal
        local createElement = React.createElement
        local View = Foundation.View
        local v8 = {}

        if not isOpen then
            v7 = nil
        else
            local createElement_2 = React.createElement
            local v9 = {
                Text = "",
                AutoButtonColor = false,
                BackgroundTransparency = 1,
                Size = UDim2.fromScale(1, 1),
                ZIndex = 1,
            }
            v9[React.Event.Activated] = a1.onPressedOutside
            v7 = createElement_2("TextButton", v9)
        end

        v8.Backdrop = v7
        v8.Tray = React.createElement(
            Foundation.View,
            {
                ZIndex = 2,
                tag = "anchor-bottom-center stroke-standard stroke-default clip bg-surface-200",
                Position = u24:map(function(a1) -- Line: 144; upvalues: u55 (val); types: a1: number
                    return UDim2.new(0.5, 0, 1, (math.round(a1 * u55)))
                end),
                Size = UDim2.new(1, 0, 0, u55),
                padding = {
                    bottom = UDim.new(0, v4.bottom),
                    left = UDim.new(0, v4.left),
                    right = UDim.new(0, v4.right),
                },
                onActivated = function() -- Line: 155
                end,
                stateLayer = {affordance = Foundation.Enums.StateLayerAffordance.None},
            },
            {Container = a1.content}
        )

        return (createPortal(
            createElement(
                View,
                {tag = "size-full"},
                v8
            ),
            v1
        ))
    end

    return nil
end)