-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.Moments.Moments.Components.VerticalPager.pagerPressBlockers
-- Decompile time: 1.49 ms

local u0 = {}
return {
    register = function(a1) -- Line: 13; upvalues: u0 (val); types: a1: userdata
        u0[a1] = true
        return function() -- Line: 15; upvalues: u0 (upval), a1 (val)
            u0[a1] = nil
        end
    end,
    isBlocked = function(a1) -- Line: 20; upvalues: u0 (val)
        local AbsolutePosition, AbsoluteSize

        for i in u0 do
            AbsolutePosition = i.AbsolutePosition
            AbsoluteSize = i.AbsoluteSize

            if AbsolutePosition.X <= a1.X
                and a1.X <= AbsolutePosition.X + AbsoluteSize.X
                and AbsolutePosition.Y <= a1.Y
                and a1.Y <= AbsolutePosition.Y + AbsoluteSize.Y then
                return true
            end
        end

        return false
    end,
}