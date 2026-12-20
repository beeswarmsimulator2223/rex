-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.BuildExperience.BuildExperience.WorldTouchControls.createWorldTouchInput
-- Decompile time: 1.27 ms

return function() -- Line: 9
    local zero = Vector2.zero
    local u1 = 0

    return {
        getMove = function() -- Line: 13; upvalues: zero (ref)
            return zero
        end,
        setMove = function(a1) -- Line: 16; upvalues: zero (ref); types: a1: userdata
            zero = a1
        end,
        getElevate = function() -- Line: 19; upvalues: u1 (ref)
            return u1
        end,
        setElevate = function(a1) -- Line: 22; upvalues: u1 (ref); types: a1: number
            u1 = math.clamp(a1, -1, 1)
        end,
        reset = function() -- Line: 25; upvalues: zero (ref), u1 (ref)
            zero = Vector2.zero
            u1 = 0
        end,
    }
end