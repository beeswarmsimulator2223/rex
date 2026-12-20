-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AvatarExperienceCommon.AvatarExperienceCommon.Hooks.usePulseAnimationBinding
-- Decompile time: 2.13 ms

local Parent = script:FindFirstAncestor("AvatarExperienceCommon").Parent
local React = require(Parent.React)
local ReactOtter = require(Parent.ReactOtter)
local Otter = require(Parent.Otter)
local useAnimatedBinding = ReactOtter.useAnimatedBinding
local u18 = {frequency = 10, dampingRatio = 1}

return function(a1)
    -- Line: 53
    -- upvalues: React (val), Otter (val), u18 (val), useAnimatedBinding (val)
    -- types: a1: boolean?
    local u4 = React.useRef(nil)
    local v1 = {a1}
    local v2, u15 = useAnimatedBinding(
        {thickness = 0, transparency = 0},
        (React.useCallback(
            function(a1_2) -- Line: 56; upvalues: u4 (val), a1 (val), Otter (upval), u18 (upval); types: a1_2: table
                if u4.current and a1 then
                    if a1_2.thickness == 10 then
                        u4.current({
                            thickness = Otter.instant(1),
                            transparency = Otter.instant(0),
                        })
                        return
                    end

                    if a1_2.thickness == 1 then
                        u4.current({
                            thickness = Otter.ease(10, u18),
                            transparency = Otter.ease(1, u18),
                        })
                    end
                end
            end,
            v1
        ))
    )
    local v3 = {a1}

    React.useEffect(
        function() -- Line: 76; upvalues: a1 (val), u4 (val), u15 (val), Otter (upval), u18 (upval)
            if a1 then
                if not u4.current then
                    u4.current = u15
                end

                u15({
                    thickness = Otter.ease(10, u18),
                    transparency = Otter.ease(1, u18),
                })
            end

            return function() -- Line: 87; upvalues: u15 (upval), Otter (upval)
                u15({thickness = Otter.instant(0), transparency = Otter.instant(0)})
            end
        end,
        v3
    )

    return v2
end