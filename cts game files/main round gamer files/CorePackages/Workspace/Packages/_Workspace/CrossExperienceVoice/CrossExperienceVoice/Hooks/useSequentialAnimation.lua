-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.CrossExperienceVoice.CrossExperienceVoice.Hooks.useSequentialAnimation
-- Decompile time: 3.01 ms

local CrossExperienceVoice = script:FindFirstAncestor("CrossExperienceVoice")
local dependencies = require(CrossExperienceVoice.dependencies)
local React = dependencies.React
local ReactOtter = dependencies.ReactOtter

require(CrossExperienceVoice.Common.Types)

return function(a1) -- Line: 11; upvalues: React (val), ReactOtter (val); types: a1: number
    local u4 = React.useRef(nil)
    local v1, u10 = ReactOtter.useAnimatedBinding(
        a1,
        function() -- Line: 13; upvalues: u4 (val)
            if u4.current then
                u4.current()

                u4.current = nil
            end
        end
    )

    return v1,
        (React.useCallback(
            function(a1, a2)
                -- Line: 20
                -- upvalues: u4 (val), u10 (val), ReactOtter (upval)
                -- types: a1: table, a2: function?
                local animateImpl

                local function animateStep(a1, a2)
                    -- Line: 21
                    -- upvalues: u4 (upval), u10 (upval), ReactOtter (upval)
                    -- types: a2: function
                    u4.current = a2
                    u10(
                        ReactOtter.ease(
                            a1.value,
                            {
                                duration = a1.durationInMs / 1000,
                                easingStyle = a1.easingStyle,
                            }
                        )
                    )
                end

                function animateImpl(a1, a2, a3)
                    -- Line: 29
                    -- upvalues: animateImpl (val), u4 (upval), u10 (upval), ReactOtter (upval)
                    -- types: a1: table, a2: number, a3: function?
                    local v1 = a1[a2]

                    if v1 ~= nil then
                        function u4.current() -- Line: 32; upvalues: a3 (val), a2 (val), animateImpl (upval), a1 (val)
                            if a3 then
                                a3(a2)
                            end

                            animateImpl(a1, a2 + 1, a3)
                        end

                        u10(
                            ReactOtter.ease(
                                v1.value,
                                {
                                    duration = v1.durationInMs / 1000,
                                    easingStyle = v1.easingStyle,
                                }
                            )
                        )
                    end
                end

                return animateImpl(a1, 1, a2)
            end,
            {}
        ))
end