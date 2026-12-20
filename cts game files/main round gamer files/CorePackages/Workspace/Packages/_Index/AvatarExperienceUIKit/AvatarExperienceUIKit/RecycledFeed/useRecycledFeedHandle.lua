-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.AvatarExperienceUIKit.AvatarExperienceUIKit.RecycledFeed.useRecycledFeedHandle
-- Decompile time: 6.47 ms

local TweenService = game:GetService("TweenService")
local Parent = script:FindFirstAncestor("AvatarExperienceUIKit").Parent
local React = require(Parent.React)

require(Parent.ViewRecycler)
require(script.Parent.RecycledFeedTypes)

local getUserSettings = require(script.Parent.Parent.Utils.getUserSettings)
local FFlagViewRecyclerReact084 = require(script.Parent.FFlagViewRecyclerReact084)
local u34 = {animated = true, frequency = 5, jumpDistance = 2}
local u39 = TweenInfo.new(0.3, Enum.EasingStyle.Quad, Enum.EasingDirection.Out)

return function(a1, a2, a3)
    -- Line: 27
    -- upvalues: React (val), getUserSettings (val), FFlagViewRecyclerReact084 (val), u34 (val), TweenService (val)
    -- upvalues: u39 (val)
    -- types: a1: table, a2: table?, a3: function?
    local u6 = React.useRef(nil)
    local u10 = React.useRef(a3)
    u10.current = a3
    local u14 = React.useRef(nil)
    local u18 = React.useRef(nil)
    local u23 = React.useCallback(
        function() -- Line: 39; upvalues: u18 (val)
            local current = u18.current

            if current then
                u18.current = nil
                current:Cancel()
                current:Destroy()
            end
        end,
        {}
    )
    local u27 = React.useRef({})
    local u32 = React.useCallback(
        function() -- Line: 50; upvalues: u27 (val)
            for i, j in u27.current do
                j:Disconnect()
            end

            u27.current = {}
        end,
        {}
    )
    local v1 = {u23, u32}
    local v2 = React.useCallback(
        function(a1)
            -- Line: 56
            -- upvalues: u23 (val), u32 (val), u6 (val), u27 (val), u10 (val), u14 (val)
            -- types: a1: userdata?
            u23()
            u32()

            u6.current = a1

            if a1 ~= nil then
                u27.current = {
                    a1.InputBegan:Connect(function(a1) -- Line: 63; upvalues: u23 (upval); types: a1: userdata
                        if a1.UserInputType == Enum.UserInputType.Touch
                            or a1.UserInputType == Enum.UserInputType.MouseWheel then
                            u23()
                        end
                    end),
                    (a1.InputChanged:Connect(function(a1) -- Line: 71; upvalues: u23 (upval); types: a1: userdata
                        if a1.UserInputType == Enum.UserInputType.MouseWheel then
                            u23()
                        end
                    end)),
                }
            end

            local current = if a1 == nil then u14.current else u10.current
            u14.current = if a1 == nil then nil else current

            if current then
                current(a1)
            end
        end,
        v1
    )
    local v3 = {a3}

    React.useLayoutEffect(
        function() -- Line: 88; upvalues: u14 (val), u6 (val), a3 (val)
            local current = u14.current
            local current_2 = u6.current

            if current_2 ~= nil and current ~= a3 then
                u14.current = a3

                if current then
                    current(nil)
                end

                if a3 then
                    a3(current_2)
                end
            end
        end,
        v3
    )

    v3 = {u23, u32}
    React.useEffect(
        function() -- Line: 103; upvalues: u23 (val), u32 (val)
            return function() -- Line: 104; upvalues: u23 (upval), u32 (upval)
                u23()
                u32()
            end
        end,
        v3
    )

    v3 = {u23}
    local u58 = React.useCallback(
        function(a1_2, a2)
            -- Line: 110
            -- upvalues: u23 (val), a1 (val), u6 (val), getUserSettings (upval), FFlagViewRecyclerReact084 (upval)
            -- upvalues: u34 (upval), TweenService (upval), u39 (upval), u18 (val)
            -- types: a1_2: number, a2: boolean?
            u23()

            local current = a1.current
            local current_2 = u6.current

            if current == nil then
                return
            end

            if a2 and current_2 ~= nil and not getUserSettings().ReducedMotion then
                if FFlagViewRecyclerReact084 then
                    if a1_2 <= 0 then
                        current.scrollToStart(u34)
                        return
                    end

                    current.scrollToOffset(a1_2, u34)

                    return
                end

                local v1 = current_2.CanvasPosition.Y + a1_2
                    - current.getScrollState().scrollOffset
                local u38 = TweenService:Create(
                    current_2,
                    u39,
                    {
                        CanvasPosition = Vector2.new(current_2.CanvasPosition.X, v1),
                    }
                )

                u38.Completed:Connect(function(a1_3)
                    -- Line: 138
                    -- upvalues: u18 (upval), u38 (val), a1 (upval), a1_2 (val)
                    if a1_3 == Enum.PlaybackState.Completed and u18.current == u38 then
                        u18.current = nil
                        u38:Destroy()

                        local current = a1.current

                        if current and a1_2 <= 0 then
                            current.scrollToStart()
                            return
                        end

                        if current then
                            current.scrollToOffset(a1_2)
                        end
                    end
                end)

                u18.current = u38
                u38:Play()

                return
            end

            if a1_2 <= 0 then
                current.scrollToStart()
                return
            end

            current.scrollToOffset(a1_2)
        end,
        v3
    )
    local v4 = {a2, u58, u23}

    React.useLayoutEffect(
        function() -- Line: 156; upvalues: a2 (val), u58 (val), a1 (val), u23 (val)
            if a2 == nil then
                return nil
            end

            local u2 = {scrollToOffset = u58}

            function u2.captureScrollAnchorSnapshot() -- Line: 162; upvalues: a1 (upval)
                local current = a1.current

                if current then
                    return (current.captureScrollAnchorSnapshot())
                end

                return nil
            end

            function u2.restoreScrollAnchorSnapshot(a1_2) -- Line: 166; upvalues: u23 (upval), a1 (upval)
                u23()

                local current = a1.current

                if current == nil then
                    return false
                end

                current.restoreScrollAnchorSnapshot(a1_2)

                return true
            end

            a2.current = u2

            return function() -- Line: 177; upvalues: a2 (upval), u2 (val)
                if a2.current == u2 then
                    a2.current = nil
                end
            end
        end,
        v4
    )

    return v2
end