-- Script path: game:GetService("CorePackages").Packages._Index.Foundation.Foundation.Components.BaseMenu.BaseMenu
-- Decompile time: 9.83 ms

local Foundation = script:FindFirstAncestor("Foundation")
local Parent = Foundation.Parent
local React = require(Parent.React)
local Flags = require(Foundation.Utility.Flags)
local View = require(Foundation.Components.View)
local useScaledValue = require(Foundation.Utility.useScaledValue)
local useBindable = require(Foundation.Utility.useBindable)
local withCommonProps = require(Foundation.Utility.withCommonProps)
local withDefaults = require(Foundation.Utility.withDefaults)

require(Foundation.Enums.ControlState)

local Radius = require(Foundation.Enums.Radius)
require(Foundation.Components.Types)

local InputSize = require(Foundation.Enums.InputSize)
local BaseMenuContext = require(script.Parent.BaseMenuContext)
local BaseMenuScrollContainer = require(script.Parent.BaseMenuScrollContainer)
local useSubmenuHover = require(script.Parent.useSubmenuHover)
local DeclarativeBaseMenuContent = require(script.Parent.DeclarativeBaseMenuContent)
local u69 = {size = InputSize.Medium}
local u71 = {[Radius.Small] = "radius-small", [Radius.Medium] = "radius-medium"}

return React.memo(
    React.forwardRef(function(a1, a2)
        -- Line: 71
        -- upvalues: React (val), u69 (val), withDefaults (val), useBindable (val), useScaledValue (val)
        -- upvalues: useSubmenuHover (val), Flags (val), DeclarativeBaseMenuContent (val), u71 (val)
        -- upvalues: BaseMenuContext (val), BaseMenuScrollContainer (val), withCommonProps (val), View (val)
        local v1
        local v2, u6 = React.useBinding(false)
        local v3 = table.clone(u69)
        v3.Visible = v2
        local u13 = withDefaults(a1, v3)
        local u16 = useBindable(u13.width)
        local v4 = useBindable(u13.maxHeight)
        local u22 = useScaledValue(260)
        local u25 = useScaledValue(320)
        local u29, u30 = React.useState(false)
        local u32 = useSubmenuHover()

        React.useEffect(
            function() -- Line: 83; upvalues: u6 (val)
                task.delay(
                    0,
                    function() -- Line: 84; upvalues: u6 (upval)
                        u6(true)
                    end
                )
            end,
            {}
        )

        local u42 = React.useCallback(
            function() -- Line: 89; upvalues: u30 (val)
                u30(true)
            end,
            {}
        )

        if Flags.FoundationPopoverPluginSettleRenders then
            local u49 = #u32.openPath > 0
            local useEffect_2 = React.useEffect
            v1 = {u13.isOpen, u49, u32.reset}

            useEffect_2(
                function() -- Line: 96; upvalues: u13 (val), u49 (val), u32 (val)
                    if u13.isOpen == false and u49 then
                        u32.reset()
                    end
                end,
                v1
            )
        end

        local v5 = {u16, u22}
        local u71_2 = React.useMemo(
            function() -- Line: 104; upvalues: u16 (val), Flags (upval), u22 (val)
                return u16:map(function(a1) -- Line: 105; upvalues: Flags (upval), u22 (upval); types: a1: userdata?
                    if a1 then
                        return a1.Offset
                    end

                    if Flags.FoundationBaseMenuContentSizing then
                        return 0
                    end

                    return u22
                end)
            end,
            v5
        )
        local useMemo_2 = React.useMemo
        v1 = {u16, u25, u13.couldGrow}
        local u82 = useMemo_2(
            function() -- Line: 113; upvalues: u16 (val), Flags (upval), u13 (val), u25 (val)
                return u16:map(function(a1)
                    -- Line: 114
                    -- upvalues: Flags (upval), u13 (upval), u25 (upval)
                    -- types: a1: userdata?
                    if Flags.FoundationBaseMenuContentSizing then
                        return not a1 or u13.couldGrow == true
                    end

                    local v1 = not a1

                    if not v1 then
                        v1 = false

                        if u13.couldGrow == true then
                            v1 = a1.Offset < u25
                        end
                    end

                    return v1
                end)
            end,
            v1
        )
        local v6 = {u82, u71_2, u25}
        v5 = React.useMemo(
            function() -- Line: 122; upvalues: React (upval), u82 (val), u71_2 (val), Flags (upval), u25 (val)
                return {
                    MinSize = (React.joinBindings({u82, u71_2})):map(function(a1) -- Line: 124; upvalues: Flags (upval)
                        local v1 = a1[1]
                        local v2 = a1[2]

                        if not v1 then
                            return nil
                        end

                        if Flags.FoundationBaseMenuContentSizing and v2 == 0 then
                            return nil
                        end

                        return (Vector2.new(v2, 0))
                    end),
                    MaxSize = if not Flags.FoundationBaseMenuContentSizing then
                        u82:map(function(a1) -- Line: 136; upvalues: u25 (upval)
                            if a1 then
                                return (Vector2.new(u25, (1 / 0)))
                            end

                            return nil
                        end)
                    else
                        nil,
                }
            end,
            v6
        )
        local children = u13.children

        if not children and u13.items then
            children = React.createElement(
                DeclarativeBaseMenuContent,
                {items = u13.items, size = u13.size}
            )
        end

        v6 = if u13.radius == nil then "" else u71[u13.radius]
        local useMemo_4 = React.useMemo
        local v7 = {
            u13.onActivated,
            u13.onNestedLeafActivated,
            u13.size,
            u29,
            u32.openPath,
            u32.openAtDepth,
            u32.closeAtDepth,
            u32.reset,
            u13.maxHeight,
        }
        local v8 = useMemo_4(
            function() -- Line: 153; upvalues: u13 (val), u29 (val), u42 (val), u32 (val)
                return {
                    depth = 1,
                    onActivated = u13.onActivated,
                    onNestedLeafActivated = u13.onNestedLeafActivated,
                    size = u13.size,
                    hasLeading = u29,
                    setHasLeading = u42,
                    hoverOpenPath = u32.openPath,
                    hoverOpenAtDepth = u32.openAtDepth,
                    hoverCloseAtDepth = u32.closeAtDepth,
                    hoverReset = u32.reset,
                    maxHeight = u13.maxHeight,
                }
            end,
            v7
        )
        local v9 = React.createElement(
            BaseMenuContext.Provider,
            {value = v8},
            children
        )

        if u13.maxHeight then
            return React.createElement(
                BaseMenuScrollContainer,
                {
                    maxHeight = v4,
                    autoSize = u82,
                    width = u16,
                    scrollViewProps = withCommonProps(
                        u13,
                        {
                            ref = a2,
                            sizeConstraint = v5,
                            scrollingFrameRef = u13.scrollingFrameRef,
                            tag = ("stroke-standard stroke-default %*"):format(v6),
                        }
                    ),
                },
                v9
            )
        end

        return React.createElement(
            View,
            withCommonProps(
                u13,
                {
                    tag = ("col stroke-standard stroke-default %*"):format(v6),
                    AutomaticSize = u82:map(function(a1) -- Line: 202
                        if a1 then
                            return Enum.AutomaticSize.XY
                        end

                        return Enum.AutomaticSize.Y
                    end),
                    Size = React.joinBindings({u82, u16}):map(function(a1) -- Line: 205
                        local v1 = a1[1]
                        local v2 = a1[2]

                        if v1 then
                            return nil
                        end

                        return (UDim2.new(v2, UDim.new()))
                    end),
                    ref = a2,
                    sizeConstraint = v5,
                }
            ),
            v9
        )
    end)
)