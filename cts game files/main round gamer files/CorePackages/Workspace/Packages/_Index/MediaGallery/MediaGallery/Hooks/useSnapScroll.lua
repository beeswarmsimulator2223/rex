-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.MediaGallery.MediaGallery.Hooks.useSnapScroll
-- Decompile time: 5.72 ms

local MediaGallery = script:FindFirstAncestor("MediaGallery")
local Parent = MediaGallery.Parent
local Otter = require(Parent.Otter)
local React = require(Parent.React)

require(Parent.ReactOtter)

local Signal = (require(Parent.AppCommonLib)).Signal
require(MediaGallery.MediaGalleryTypes)

return function(a1) -- Line: 51; upvalues: React (val), Signal (val), Otter (val); types: a1: table
    local u5, u6 = React.useState(a1.targetIndex or 1)
    local u10 = React.useRef(u5)
    u10.current = u5
    local u17, u18 = React.useBinding(Vector2.new(0, 0))
    local v1 = React.useRef(nil)
    local u26 = React.useRef(false)
    local u30 = React.useRef(nil)
    local useCallback = React.useCallback
    local v2 = {a1.itemPadding}
    local u36 = useCallback(
        function(a1_2) -- Line: 65; upvalues: u17 (val), a1 (val); types: a1_2: number
            if a1_2 == 1 then
                return Vector2.new(0, 0)
            end

            return Vector2.new(u17:getValue().X + a1.itemPadding, 0)
        end,
        v2
    )
    local u42, u43 = React.useBinding(u36(u5))
    local v3 = {u36, u5}

    React.useEffect(
        function() -- Line: 79; upvalues: u17 (val), u43 (val), u36 (val), u5 (val)
            if 0 < u17:getValue().X then
                u43(u36(u5))
            end
        end,
        v3
    )

    local u56 = React.useRef(Signal.new())
    local useCallback_2 = React.useCallback
    local v4 = {
        a1.itemCount,
        a1.itemPadding,
        a1.springConfig,
        a1.onScrollComplete,
        u42,
    }
    local v5 = useCallback_2(
        function(a1_2, a2)
            -- Line: 88
            -- upvalues: u26 (val), u42 (val), u17 (val), a1 (val), u10 (val), u56 (val), u30 (val), Otter (upval)
            -- upvalues: u43 (val), u6 (val)
            -- types: a2: boolean?
            local u26_2, u31

            if u26.current then
                return
            end

            local u7 = u42:getValue()
            local v1 = u17:getValue().X + a1.itemPadding
            local current = u10.current

            if a1_2 ~= "Right" then
                u26_2 = current - 1
                u31 = u7 - Vector2.new(v1, 0)
            else
                u26_2 = current + 1
                u31 = u7 + Vector2.new(v1, 0)
            end

            if not (u26_2 < 1) and not (a1.itemCount < u26_2) then
                u26.current = true
                u56.current:fire(u26_2)

                if u30.current then
                    u30.current:destroy()
                end

                local v2 = Otter.createSingleMotor(0)
                u30.current = v2

                v2:onStep(function(a1) -- Line: 121; upvalues: u43 (upval), u7 (val), u31 (ref); types: a1: number
                    u43(u7:Lerp(u31, a1))
                end)

                v2:onComplete(function()
                    -- Line: 125
                    -- upvalues: u26 (upval), u30 (upval), u10 (upval), u26_2 (ref), u6 (upval), a1 (upval), a2 (val)
                    u26.current = false
                    u30.current = nil
                    u10.current = u26_2

                    u6(u26_2)

                    if a1.onScrollComplete then
                        a1.onScrollComplete(u26_2, a2)
                    end
                end)

                if not a1.springConfig then
                    v2:setGoal((Otter.instant(1)))
                else
                    v2:setGoal((Otter.spring(1, a1.springConfig)))
                end
            end
        end,
        v4
    )
    local v6 = {u36}
    v3 = React.useCallback(
        function(a1)
            -- Line: 151
            -- upvalues: u18 (val), u26 (val), u43 (val), u36 (val), u10 (val)
            -- types: a1: userdata
            u18(a1.AbsoluteSize)

            if not u26.current then
                u43(u36(u10.current))
            end
        end,
        v6
    )
    local useEffect_2 = React.useEffect
    local v7 = {a1.targetIndex}

    useEffect_2(
        function() -- Line: 159; upvalues: u6 (val), a1 (val)
            u6(a1.targetIndex or 1)
        end,
        v7
    )

    React.useEffect(
        function() -- Line: 165; upvalues: u30 (val)
            return function() -- Line: 166; upvalues: u30 (upval)
                if u30.current then
                    u30.current:destroy()

                    u30.current = nil
                end
            end
        end,
        {}
    )

    return {
        currentIndex = u5,
        canvasPosition = u42,
        scrolledSignal = u56.current,
        scrollingFrameRef = v1,
        absoluteSizeBinding = u17,
        scrollInDirection = v5,
        onAbsoluteSizeChanged = v3,
    }
end