-- Script path: game:GetService("CorePackages").Packages._Index.FocusBehaviors.FocusBehaviors.composeFocusBehaviors
-- Decompile time: 1.56 ms

local Parent_2 = script.Parent.Parent
require(Parent_2.FocusNavigation)

return function(...) -- Line: 5
    local u0 = {}
    u0[1] = ...

    return {
        onDescendantFocusChanged = function(a1) -- Line: 8; upvalues: u0 (val)
            for i, j in u0 do
                if j.onDescendantFocusChanged then
                    j.onDescendantFocusChanged(a1)
                end
            end
        end,
        getTargets = function() -- Line: 15; upvalues: u0 (val)
            local v1 = {}
            local v2 = nil
            local v3 = nil

            for i, j in u0, v2, v3 do
                for k, n in (j.getTargets()) do
                    table.insert(v1, n)
                end
            end

            return v1
        end,
    }
end