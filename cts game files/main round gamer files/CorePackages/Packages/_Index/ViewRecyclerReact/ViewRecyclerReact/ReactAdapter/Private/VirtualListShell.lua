-- Script path: game:GetService("CorePackages").Packages._Index.ViewRecyclerReact.ViewRecyclerReact.ReactAdapter.Private.VirtualListShell
-- Decompile time: 5.72 ms

local ViewRecyclerReact = script:FindFirstAncestor("ViewRecyclerReact")
local ViewRecycler = require(ViewRecyclerReact.Parent.ViewRecycler)
local ViewRecyclerRoblox = require(ViewRecyclerReact.Parent.ViewRecyclerRoblox)
local Axis = ViewRecycler.Axis
local React = require(ViewRecyclerReact.Parent.React)
local ScrollbarOverlay = ViewRecyclerRoblox.Internal.ScrollbarOverlay
local createElement = React.createElement

return function(a1)
    -- Line: 21
    -- upvalues: React (val), ScrollbarOverlay (val), Axis (val), createElement (val)
    -- types: a1: table
    local v1
    local u116 = React.useRef(nil)

    local function refreshScrollBar() -- Line: 23; upvalues: u116 (val), a1 (val), ScrollbarOverlay (upval)
        local current = u116.current

        if current ~= nil then
            u116.current = nil
            current()
        end

        local current_2 = a1.internalRef.current
        local current_3 = a1.viewportOverlayRef.current

        if current_2 ~= nil and current_3 ~= nil then
            u116.current = ScrollbarOverlay.connect(current_2, current_3, a1.axis)
        end
    end

    local v2 = {Size = UDim2.fromScale(1, 1)}
    v2.ScrollingDirection = if a1.axis ~= Axis.X then
        Enum.ScrollingDirection.Y
    else
        Enum.ScrollingDirection.X
    v2[React.Tag] = a1.tag
    local v3 = {BackgroundTransparency = 1, Size = UDim2.fromScale(1, 1)}
    local v4 = {
        CanvasSize = true,
        CanvasPosition = true,
        ref = true,
        [React.Tag] = true,
        [React.Change.AbsoluteWindowSize] = true,
        [React.Change.CanvasPosition] = true,
    }

    if a1.scrollingFrameProps ~= nil then
        local v5 = nil
        v1 = nil

        for i, j in a1.scrollingFrameProps, v5, v1 do
            if v2[i] ~= nil or v4[i] then
                error((("VirtualList: %* is already used by ViewRecycler"):format((tostring(i)))))
            end

            if i == "AnchorPoint" or i == "LayoutOrder" or i == "Position" then
                v3[i] = j
            elseif i ~= "Rotation" then
                v2[i] = j
            else
                v3[i] = j
            end
        end
    end

    if v2.Visible ~= nil then
        v3.Visible = v2.Visible
    end

    if v2.ZIndex ~= nil then
        v3.ZIndex = v2.ZIndex
    end

    local useCallback = React.useCallback
    v1 = {
        a1.axis,
        a1.internalRef,
        a1.onScrollingFrameChanged,
        a1.viewportOverlayRef,
    }
    v2.ref = useCallback(
        function(a1_2) -- Line: 73; upvalues: a1 (val), u116 (val), ScrollbarOverlay (upval); types: a1_2: userdata?
            a1.internalRef.current = a1_2
            a1.onScrollingFrameChanged(a1_2)

            local current = u116.current

            if current ~= nil then
                u116.current = nil
                current()
            end

            local current_2 = a1.internalRef.current
            local current_3 = a1.viewportOverlayRef.current

            if current_2 ~= nil and current_3 ~= nil then
                u116.current = ScrollbarOverlay.connect(current_2, current_3, a1.axis)
            end
        end,
        v1
    )

    return createElement(
        "Frame",
        v3,
        {
            ScrollingFrame = createElement("ScrollingFrame", v2),
            ViewRecyclerOverlay = createElement(
                "Frame",
                {
                    Active = false,
                    BackgroundTransparency = 1,
                    ClipsDescendants = true,
                    Name = "ViewRecyclerOverlay",
                    Selectable = false,
                    ZIndex = v2.ZIndex,
                    ref = React.useCallback(
                        function(a1_2)
                            -- Line: 80
                            -- upvalues: a1 (val), u116 (val), ScrollbarOverlay (upval)
                            -- types: a1_2: userdata?
                            a1.viewportOverlayRef.current = a1_2
                            a1.onViewportOverlayChanged(a1_2)

                            local current = u116.current

                            if current ~= nil then
                                u116.current = nil
                                current()
                            end

                            local current_2 = a1.internalRef.current
                            local current_3 = a1.viewportOverlayRef.current

                            if current_2 ~= nil and current_3 ~= nil then
                                u116.current = ScrollbarOverlay.connect(current_2, current_3, a1.axis)
                            end
                        end,
                        {
                            a1.axis,
                            a1.internalRef,
                            a1.onViewportOverlayChanged,
                            a1.viewportOverlayRef,
                        }
                    ),
                }
            ),
        }
    )
end