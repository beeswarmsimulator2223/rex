-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.SocialCarousel.SocialCarousel.Hooks.useColdStartLayoutReady
-- Decompile time: 2.44 ms

local Parent = (script:FindFirstAncestor("SocialCarousel")).Parent
local React = require(Parent.React)

return function(a1, a2, a3, a4)
    -- Line: 7
    -- upvalues: React (val)
    -- types: a1: boolean, a2: userdata, a3: number, a4: number
    local u7 = React.useRef(not a1)
    local u12, u13 = React.useState(not u7.current)
    local useEffect = React.useEffect
    local v1 = {u12, a1, a2.X, a2.Y, a3, a4}

    useEffect(
        function() -- Line: 16; upvalues: u12 (val), u7 (val), a1 (val), a2 (val), a3 (val), u13 (val)
            if not u12 and u7.current then
                if a1
                    and not (a2.X <= 1)
                    and not (a2.Y <= 1)
                    and not (a3 <= 1)
                    and not (a2.X < a3) then
                    local u18 = task.delay(
                        0.5,
                        function() -- Line: 30; upvalues: u13 (upval)
                            u13(true)
                        end
                    )
                    return function() -- Line: 33; upvalues: u18 (val)
                        pcall(task.cancel, u18)
                    end
                end
            end
        end,
        v1
    )

    return u12
end