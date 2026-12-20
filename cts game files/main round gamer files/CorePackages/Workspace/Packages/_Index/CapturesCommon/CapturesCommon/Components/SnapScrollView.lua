-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.CapturesCommon.CapturesCommon.Components.SnapScrollView
-- Decompile time: 3.82 ms

local Parent_2 = script.Parent.Parent
local Parent = Parent_2.Parent
local Cryo = require(Parent.Cryo)
local Foundation = require(Parent.Foundation)
local React = require(Parent.React)

require(Parent_2.Enums.NavigationType)
require(Parent_2.Signal)

local View = Foundation.View
local useCallback = React.useCallback
local useEffect = React.useEffect
local useSnapScrollController = require(Parent_2.Hooks.useSnapScrollController)
local useState = React.useState

return function(a1)
    -- Line: 33
    -- upvalues: useState (val), useSnapScrollController (val), useCallback (val), useEffect (val), React (val)
    -- upvalues: Cryo (val), View (val)
    -- types: a1: table
    local v1, u7 = useState(Vector2.new(0, 0))
    local active = if a1.active == nil then true else a1.active
    local v2 = a1.initialIndex or 1
    local u16 = a1.itemAbsoluteSize or v1
    local u18 = a1.windowSize or 3
    local u26, v3, v4, u29, u30 = useSnapScrollController(active, v2, u16, #a1.contents)
    local v5 = useCallback(
        function(a1) -- Line: 44; upvalues: u7 (val); types: a1: userdata
            u7(a1.AbsoluteSize)
        end,
        {}
    )
    local v6 = {u26, a1.onIndexChanged}

    useEffect(
        function() -- Line: 48; upvalues: a1 (val), u26 (val)
            if a1.onIndexChanged then
                a1.onIndexChanged(u26)
            end
        end,
        v6
    )

    local useMemo = React.useMemo
    v6 = {u26, u16, a1.contents, a1.renderContent, u18}
    local v7 = useMemo(
        function()
            -- Line: 54
            -- upvalues: Cryo (upval), a1 (val), u26 (val), u18 (val), React (upval), View (upval), u16 (val)
            return Cryo.List.map(
                a1.contents,
                function(a1_2, a2)
                    -- Line: 55
                    -- upvalues: u26 (upval), u18 (upval), React (upval), View (upval), u16 (upval), a1 (upval)
                    if not (a2 < u26 - u18) and not (u26 + u18 < a2) then
                        return a1.renderContent(a1_2, a2)
                    end

                    return React.createElement(
                        View,
                        {
                            tag = "anchor-top-center bg-action-subtle position-top-center",
                            key = ("PLACEHOLDER-%*"):format(a2),
                            LayoutOrder = a2,
                            Size = UDim2.fromOffset(u16.X, u16.Y),
                        }
                    )
                end
            )
        end,
        v6
    )
    local v8 = {a1.scrollToIndexSignal, u29}

    useEffect(
        function() -- Line: 68; upvalues: a1 (val), u29 (val)
            if not a1.scrollToIndexSignal then
                return
            end

            local u7 = a1.scrollToIndexSignal:connect(u29)

            return function() -- Line: 74; upvalues: u7 (val)
                u7:disconnect()
            end
        end,
        v8
    )

    v8 = {a1.triggerNavigationSignal, u30}
    useEffect(
        function() -- Line: 79; upvalues: a1 (val), u30 (val)
            if not a1.triggerNavigationSignal then
                return
            end

            local u7 = a1.triggerNavigationSignal:connect(u30)

            return function() -- Line: 85; upvalues: u7 (val)
                u7:disconnect()
            end
        end,
        v8
    )

    return React.createElement(
        View,
        {
            tag = "anchor-top-center bg-action-subtle position-top-center size-full",
            onAbsoluteSizeChanged = v5,
            ref = v3,
        },
        {
            MotionView = React.createElement(
                View,
                {
                    LayoutOrder = 1,
                    tag = "align-x-center anchor-top-center bg-action-subtle col no-clip position-top-center",
                    ref = v4,
                    Size = UDim2.fromScale(1, #a1.contents),
                },
                v7
            ),
        }
    )
end