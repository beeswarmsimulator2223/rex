-- Script path: game:GetService("CorePackages").Packages._Index.ReactOtter.ReactOtter.useMotor
-- Decompile time: 1.63 ms

local Parent = script.Parent.Parent
local React = require(Parent.React)
local Otter = require(Parent.Otter)

return function(a1, a2, a3) -- Line: 13; upvalues: React (val), Otter (val)
    local u6 = React.useRef(nil)
    local v1 = React.useRef(nil)

    if not u6.current then
        local u25 = if typeof(a1) ~= "number" then
            Otter.createGroupMotor(a1)
        else
            Otter.createSingleMotor(a1)

        function v1.current(a1) -- Line: 26; upvalues: u25 (ref)
            u25:setGoal(a1)
        end

        u6.current = u25
    end

    local v2 = {a2, a3}
    React.useEffect(
        function() -- Line: 34; upvalues: u6 (val), a3 (val), a2 (val)
            local u11 = nil
            local u18 = nil

            if u6.current then
                if a3 then
                    u11 = u6.current:onComplete(a3)
                end

                u18 = u6.current:onStep(a2)
            end

            return function() -- Line: 43; upvalues: u11 (ref), u18 (ref)
                if u11 then
                    u11()
                end

                if u18 then
                    u18()
                end
            end
        end,
        v2
    )

    local useEffect_2 = React.useEffect
    v2 = {u6.current}

    useEffect_2(
        function() -- Line: 54; upvalues: u6 (val)
            return function() -- Line: 55; upvalues: u6 (upval)
                if u6.current then
                    u6.current:destroy()

                    u6.current = nil
                end
            end
        end,
        v2
    )

    return v1.current
end