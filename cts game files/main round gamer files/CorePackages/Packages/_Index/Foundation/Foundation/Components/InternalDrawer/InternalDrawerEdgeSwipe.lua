-- Script path: game:GetService("CorePackages").Packages._Index.Foundation.Foundation.Components.InternalDrawer.InternalDrawerEdgeSwipe
-- Decompile time: 3.74 ms

local Foundation = script:FindFirstAncestor("Foundation")
local Parent = Foundation.Parent
local React = require(Parent.React)
local ReactRoblox = require(Parent.ReactRoblox)
local InternalDrawerOpenPhase = require(Foundation.Enums.InternalDrawerOpenPhase)
local InternalDrawerSide = require(Foundation.Enums.InternalDrawerSide)

require(script.Parent.Types)

local edgeSwipeHandlers = require(script.Parent.edgeSwipeHandlers)
local getTestIdTag = require(Foundation.Utility.getTestIdTag)
local swipeMath = require(script.Parent.swipeMath)
local useHardwareInsets = require(Foundation.Components.Sheet.useHardwareInsets)
local useOverlay = require(Foundation.Providers.Overlay.useOverlay)
local useSwipeSession = require(script.Parent.useSwipeSession)
local useTokens = require(Foundation.Providers.Style.useTokens)

return function(a1)
    -- Line: 36
    -- upvalues: useOverlay (val), useHardwareInsets (val), useTokens (val), React (val), swipeMath (val)
    -- upvalues: InternalDrawerOpenPhase (val), useSwipeSession (val), edgeSwipeHandlers (val), InternalDrawerSide (val)
    -- upvalues: getTestIdTag (val), ReactRoblox (val)
    -- types: a1: table
    local v1 = useOverlay()
    local v2 = useHardwareInsets(v1)
    local v3 = useTokens()
    local u11 = React.useRef(nil)
    local edgeWidth = a1.config.edgeWidth
    local v4, v5 = swipeMath.resolveThresholds(a1.config)
    local setPhase = a1.setPhase

    useSwipeSession(
        {
            side = a1.side,
            travel = a1.travel,
            isOpen = a1.isOpen,
            distanceFraction = v4,
            velocityThreshold = v5,
            onPress = function() -- Line: 51; upvalues: setPhase (val), InternalDrawerOpenPhase (upval)
                setPhase(InternalDrawerOpenPhase.Pressed)
            end,
            onPressEnd = function() -- Line: 54; upvalues: setPhase (val), InternalDrawerOpenPhase (upval)
                setPhase(InternalDrawerOpenPhase.Idle)
            end,
            onClaim = function() -- Line: 57; upvalues: setPhase (val), InternalDrawerOpenPhase (upval)
                setPhase(InternalDrawerOpenPhase.Dragging)
            end,
            onDragCancel = function() -- Line: 60; upvalues: setPhase (val), InternalDrawerOpenPhase (upval)
                setPhase(InternalDrawerOpenPhase.Settling)
            end,
            onCommit = function() -- Line: 63; upvalues: setPhase (val), InternalDrawerOpenPhase (upval)
                setPhase(InternalDrawerOpenPhase.Requested)
            end,
            setDrag = a1.setDrag,
        },
        function(a1) -- Line: 68; upvalues: u11 (val); types: a1: table
            return {latest = a1, edgeRef = u11}
        end,
        edgeSwipeHandlers,
        not a1.isOpen
    )

    local v6 = a1.side == InternalDrawerSide.End
    local v7 = if not v1 then nil else v1:FindFirstAncestorWhichIsA("ScreenGui")
    local v8 = false

    if v7 ~= nil then
        v8 = v7.ScreenInsets == Enum.ScreenInsets.DeviceSafeInsets
    end

    local v9 = math.max(a1.outerBleed, if v8 then if not v6 then v2.left else v2.right else 0)
    local v10 = (if edgeWidth == nil then v3.Size.Size_600 else edgeWidth) + v9
    local v11 = if not v6 then UDim2.fromOffset(-v9, 0) else UDim2.new(1, v9, 0, 0)
    local v12 = {
        Active = false,
        AnchorPoint = Vector2.new(if not v6 then 0 else 1, 0),
        Size = UDim2.new(0, v10, 1, 0),
        Position = v11,
        BackgroundTransparency = 1,
        BorderSizePixel = 0,
        Selectable = false,
        ZIndex = a1.zIndex,
        Visible = not a1.isOpen,
        ref = u11,
    }
    v12[React.Tag] = (getTestIdTag(a1.testId, "edge"))

    return v1 and ReactRoblox.createPortal(React.createElement("Frame", v12), v1)
end