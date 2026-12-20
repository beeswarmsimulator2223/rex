-- Script path: game:GetService("CorePackages").Packages._Index.Foundation.Foundation.Components.InternalDrawer.InternalDrawer
-- Decompile time: 4.99 ms

local Foundation = script:FindFirstAncestor("Foundation")
local Parent = Foundation.Parent
local Dash = require(Parent.Dash)
local React = require(Parent.React)
local InternalDrawerOpenPhase = require(Foundation.Enums.InternalDrawerOpenPhase)
local ScrollBarVisibility = require(Foundation.Enums.ScrollBarVisibility)
local withDefaults = require(Foundation.Utility.withDefaults)
local InternalDrawerEdgeSwipe = require(script.Parent.InternalDrawerEdgeSwipe)
local InternalDrawerOverlay = require(script.Parent.InternalDrawerOverlay)

require(script.Parent.Types)

local drawerMotion = require(script.Parent.drawerMotion)
local useInternalDrawerVariants = require(script.Parent.useInternalDrawerVariants)
local useSurfaceWidth = require(script.Parent.useSurfaceWidth)
local u54 = {
    outerBleed = 0,
    scrolls = true,
    testId = "--foundation-internal-drawer",
    scrollBarVisibility = ScrollBarVisibility.None,
}

return React.memo(
    React.forwardRef(function(a1, a2)
        -- Line: 28
        -- upvalues: withDefaults (val), u54 (val), useInternalDrawerVariants (val), useSurfaceWidth (val), React (val)
        -- upvalues: InternalDrawerOpenPhase (val), drawerMotion (val), Dash (val), InternalDrawerEdgeSwipe (val)
        -- upvalues: InternalDrawerOverlay (val)
        local v1
        local u5 = withDefaults(a1, u54)
        _, v1 = useSurfaceWidth(u5.width, (useInternalDrawerVariants(u5.layout, u5.side)).surface.margin, u5.outerBleed)
        local v2, u21 = React.useState(u5.isOpen)
        local u26, u27 = React.useState(InternalDrawerOpenPhase.Idle)
        local u31 = React.useRef(u26)
        u31.current = u26
        local u35 = React.useRef(u5.isOpen)
        local v3, v4 = drawerMotion.useDrag()

        if u5.isOpen and not v2 then
            u21(true)
        end

        if u5.isOpen then
            u35.current = true

            if u26 ~= InternalDrawerOpenPhase.Idle then
                u27(InternalDrawerOpenPhase.Idle)
            end
        end

        local useEffect = React.useEffect
        local v5 = {u26, u5.isOpen}

        useEffect(
            function() -- Line: 49; upvalues: u26 (val), InternalDrawerOpenPhase (upval), u5 (val), u27 (val)
                if u26 == InternalDrawerOpenPhase.Requested and not u5.isOpen then
                    u27(InternalDrawerOpenPhase.Settling)
                end
            end,
            v5
        )

        local onCloseComplete = u5.onCloseComplete
        local v6 = {onCloseComplete}
        local v7 = React.useCallback(
            function()
                -- Line: 56
                -- upvalues: u35 (val), u21 (val), u27 (val), InternalDrawerOpenPhase (upval), onCloseComplete (val)
                local current = u35.current
                u35.current = false

                u21(false)
                u27(InternalDrawerOpenPhase.Idle)

                if current and onCloseComplete then
                    onCloseComplete()
                end
            end,
            v6
        )
        local onRequestOpen = u5.onRequestOpen
        local v8 = {onRequestOpen}
        v6 = React.useCallback(
            function(a1)
                -- Line: 67
                -- upvalues: InternalDrawerOpenPhase (upval), u31 (val), u27 (val), onRequestOpen (val)
                if a1 == InternalDrawerOpenPhase.Idle
                    and u31.current ~= InternalDrawerOpenPhase.Pressed then
                    return
                end

                u27(a1)

                if a1 == InternalDrawerOpenPhase.Requested and onRequestOpen ~= nil then
                    onRequestOpen()
                end
            end,
            v8
        )
        local v9 = v2 or u26 ~= InternalDrawerOpenPhase.Idle

        if not v9 and u5.swipeToOpen == nil then
            return nil
        end

        return React.createElement(
            React.Fragment,
            nil,
            {
                Edge = if u5.swipeToOpen == nil then
                    nil
                else
                    React.createElement(
                        InternalDrawerEdgeSwipe,
                        {
                            config = u5.swipeToOpen,
                            side = u5.side,
                            outerBleed = u5.outerBleed,
                            travel = v1,
                            isOpen = u5.isOpen,
                            zIndex = u5.elevation.zIndex,
                            setPhase = v6,
                            setDrag = v4,
                            testId = u5.testId,
                        }
                    ),
                Overlay = if not v9 then
                    nil
                else
                    React.createElement(
                        InternalDrawerOverlay,
                        (Dash.join(
                            u5,
                            {
                                ref = a2,
                                onExited = v7,
                                drag = v3,
                                setDrag = v4,
                                openPhase = u26,
                            }
                        ))
                    ),
            }
        )
    end)
)