-- Script path: game:GetService("CorePackages").Packages._Index["Motion-31ab8d40-0.1.0"].Motion.Utility.useMotion
-- Decompile time: 4.63 ms

local Parent_3 = script.Parent
local Parent = Parent_3.Parent
local Parent_2 = Parent.Parent
local React = require(Parent_2.React)
local useAnimatedValue = require(Parent_3.useAnimatedValue)

require(Parent.Types)

local TimingConfigs = require(Parent_3.TimingConfigs)
local TransitionPreset = require(Parent.Enums.TransitionPreset)

return function(a1)
    -- Line: 20
    -- upvalues: React (val), useAnimatedValue (val), TransitionPreset (val), TimingConfigs (val)
    local v1, v2
    local v3 = {}
    local u33 = {}
    local u34 = React.useRef({})
    local v4 = nil
    local v5 = nil

    for i, j in a1, v4, v5 do
        if type(j) ~= "table" or i ~= "transition" then
            v2, v1 = useAnimatedValue(j)
            v3[i] = v2
            u33[i] = v1
        end
    end

    return v3,
        function(a1, a2)
            -- Line: 40
            -- upvalues: u33 (val), u34 (val), TransitionPreset (upval), TimingConfigs (upval)
            -- types: a2: table?
            local transition, v1, v2, v3

            if not a1 then
                return
            end

            local u121 = 0
            local u3 = {}

            for i in u33 do
                if i ~= "transition" and a1[i] ~= nil then
                    u121 = u121 + 1
                end
            end

            local u13 = 0

            local function propertyOnComplete(a1_2)
                -- Line: 57
                -- upvalues: u3 (val), a1 (val), u13 (ref), a2 (val), u121 (ref)
                -- types: a1_2: string
                u3[a1_2] = a1[a1_2]
                u13 = u13 + 1

                if a2 and a2.onAnimationComplete then
                    a2.onAnimationComplete(a1_2)
                end

                if u13 == u121 and a2 and a2.onAnimationComplete then
                    a2.onAnimationComplete(true)
                end
            end

            local v4 = nil
            local v5 = nil

            for j, k in u33, v4, v5 do
                if j ~= "transition" and a1[j] ~= nil then
                    if u34.current[j] then
                        v1 = u34.current[j]

                        if v1 then
                            task.cancel(v1)
                        end

                        u34.current[j] = nil
                    end

                    transition = a1.transition

                    if not transition then
                        transition = {}
                        transition[TransitionPreset.Default] = (TimingConfigs.getDefaultTransition())
                    end

                    local u66 = table.clone(transition[j] or transition[TransitionPreset.Default] or TimingConfigs.getDefaultTransition())

                    function u66.onComplete()
                        -- Line: 94
                        -- upvalues: j (val), u3 (val), a1 (val), u13 (ref), a2 (val), u121 (ref)
                        u3[j] = a1[j]
                        u13 = u13 + 1

                        if a2 and a2.onAnimationComplete then
                            a2.onAnimationComplete(j)
                        end

                        if u13 == u121 and a2 and a2.onAnimationComplete then
                            a2.onAnimationComplete(true)
                        end
                    end

                    v2 = u66.delay or 0

                    if not (v2 > 0) then
                        k(a1[j], u66)
                    else
                        v3 = task.delay(
                            v2,
                            function() -- Line: 103; upvalues: u34 (upval), j (val), k (val), a1 (val), u66 (val)
                                u34.current[j] = nil
                                k(a1[j], u66)
                            end
                        )
                        u34.current[j] = v3
                    end
                end
            end
        end
end