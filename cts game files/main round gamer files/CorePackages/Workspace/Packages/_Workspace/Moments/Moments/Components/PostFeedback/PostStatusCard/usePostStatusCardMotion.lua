-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.Moments.Moments.Components.PostFeedback.PostStatusCard.usePostStatusCardMotion
-- Decompile time: 3.69 ms

local Parent = script:FindFirstAncestor("Moments").Parent
local Foundation = require(Parent.Foundation)
local React = require(Parent.React)
local ReactOtter = require(Parent.ReactOtter)
local usePreferences = Foundation.Hooks.usePreferences
local u17 = {dampingRatio = 1, frequency = 3}

return function(a1)
    -- Line: 30
    -- upvalues: usePreferences (val), React (val), ReactOtter (val), u17 (val)
    -- types: a1: string?
    local reducedMotion = usePreferences().reducedMotion
    local u7 = React.useRef(nil)

    local function finishHiding() -- Line: 34; upvalues: u7 (val)
        local current = u7.current
        u7.current = nil

        if current ~= nil then
            current()
        end
    end

    local v1 = React.useCallback(
        function(a1) -- Line: 42; upvalues: u7 (val); types: a1: number
            if a1 <= 0 then
                local current = u7.current
                u7.current = nil

                if current ~= nil then
                    current()
                end
            end
        end,
        {}
    )
    local v2, u19 = ReactOtter.useAnimatedBinding(0, v1)
    local v3 = {a1, reducedMotion}

    React.useEffect(
        function()
            -- Line: 50
            -- upvalues: u7 (val), a1 (val), u19 (val), ReactOtter (upval), reducedMotion (val), u17 (upval)
            local current = u7.current
            u7.current = nil

            if current ~= nil then
                current()
            end

            if a1 == nil then
                u19(ReactOtter.instant(0))
                return
            end

            if reducedMotion then
                u19(ReactOtter.instant(1))
                return
            end

            u19(ReactOtter.spring(1, u17))
        end,
        v3
    )

    React.useEffect(
        function() -- Line: 62; upvalues: finishHiding (val)
            return finishHiding
        end,
        {}
    )

    v3 = {reducedMotion, u19}

    return {
        shown = v2,
        hide = React.useCallback(
            function(a1)
                -- Line: 66
                -- upvalues: reducedMotion (val), u7 (val), u19 (val), ReactOtter (upval), u17 (upval)
                -- types: a1: function
                if reducedMotion then
                    a1()
                    return
                end

                u7.current = a1
                u19(ReactOtter.spring(0, u17))
            end,
            v3
        ),
    }
end