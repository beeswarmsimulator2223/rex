-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.BuildExperience.BuildExperience.Components.BuildChatCarousel.BuildChatGameCardVideo
-- Decompile time: 4.60 ms

local Parent = script:FindFirstAncestor("BuildExperience").Parent
local Foundation = require(Parent.Foundation)
local React = require(Parent.React)
local getVideoFillSize = require(script.Parent.getVideoFillSize)
local View = Foundation.View

return function(a1) -- Line: 21; upvalues: React (val), getVideoFillSize (val), View (val); types: a1: table
    local u4 = React.useRef(nil)
    local u8 = React.useRef(nil)
    local v1, u13 = React.useState(nil)
    local u18 = React.useCallback(
        function() -- Line: 28; upvalues: u4 (val), u8 (val), u13 (val), getVideoFillSize (upval)
            local current = u4.current
            local current_2 = u8.current

            if current ~= nil and current_2 ~= nil then
                local Resolution = current_2.Resolution

                if current.AbsoluteSize.X ~= 0
                    and Resolution.X ~= 0
                    and Resolution.Y ~= 0 then
                    u13(getVideoFillSize(current.AbsoluteSize, Resolution))
                end
            end
        end,
        {}
    )
    local useCallback_2 = React.useCallback
    local v2 = {u18, a1.onLoaded}
    local v3 = useCallback_2(
        function() -- Line: 41; upvalues: u18 (val), a1 (val)
            u18()
            a1.onLoaded()
        end,
        v2
    )

    React.useEffect(
        function() -- Line: 47; upvalues: u8 (val)
            local current = u8.current
            return function() -- Line: 49; upvalues: current (val)
                if current ~= nil then
                    current.Video = ""
                end
            end
        end,
        {}
    )

    local useEffect_2 = React.useEffect
    local v4 = {a1.isPlaying}

    useEffect_2(
        function() -- Line: 60; upvalues: u8 (val), a1 (val)
            local current = u8.current

            if current == nil then
                return
            end

            if not a1.isPlaying then
                current.Playing = false
                current.TimePosition = 0

                return
            end

            local u6 = nil
            local play = nil

            function play() -- Line: 78; upvalues: u6 (ref), current (val), play (ref)
                u6 = nil
                current.Playing = true

                if not current.Playing and u6 == nil then
                    u6 = task.delay(0.25, play)
                end
            end

            local u17 = (current:GetPropertyChangedSignal("Playing")):Connect(function()
                -- Line: 73
                -- upvalues: current (val), u6 (ref), play (ref)
                if not current.Playing and u6 == nil then
                    u6 = task.delay(0.25, play)
                end
            end)
            u6 = task.defer(play)

            return function() -- Line: 87; upvalues: u17 (val), u6 (ref)
                u17:Disconnect()

                if u6 ~= nil then
                    task.cancel(u6)
                end
            end
        end,
        v4
    )

    return React.createElement(
        View,
        {tag = "size-full", onAbsoluteSizeChanged = u18, ref = u4},
        {
            VideoFrame = React.createElement(
                "VideoFrame",
                {
                    AnchorPoint = Vector2.new(0.5, 0.5),
                    BackgroundTransparency = 1,
                    Looped = true,
                    Position = UDim2.fromScale(0.5, 0.5),
                    Size = v1 or UDim2.fromScale(1, 1),
                    Visible = v1 ~= nil,
                    Video = a1.video,
                    Volume = 0,
                    ref = u8,
                    [React.Change.Resolution] = u18,
                    [React.Event.Loaded] = v3,
                }
            ),
        }
    )
end