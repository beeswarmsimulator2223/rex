-- Script path: game:GetService("CorePackages").Packages._Index.FocusBehaviors.FocusBehaviors
-- Decompile time: 2.81 ms

require(script.Parent.FocusNavigation)

local composeFocusBehaviors = require(script.composeFocusBehaviors)

local function mostRecentDescendantBehavior() -- Line: 16
    local u0 = nil
    return {
        onDescendantFocusChanged = function(a1) -- Line: 20; upvalues: u0 (ref)
            u0 = if not a1 then u0 else a1
        end,
        getTargets = function() -- Line: 23; upvalues: u0 (ref)
            if u0 then
                return {u0}
            end

            return {}
        end,
    }
end

return {
    default = function(a1) -- Line: 8; types: a1: userdata?
        return {
            getTargets = function() -- Line: 10; upvalues: a1 (val)
                if a1 then
                    return {a1}
                end

                return {}
            end,
        }
    end,
    mostRecent = mostRecentDescendantBehavior,
    mostRecentOrDefault = function(a1)
        -- Line: 29
        -- upvalues: composeFocusBehaviors (val), mostRecentDescendantBehavior (val)
        -- types: a1: userdata?
        return composeFocusBehaviors(
            mostRecentDescendantBehavior(),
            {
                getTargets = function() -- Line: 10; upvalues: a1 (val)
                    if a1 then
                        return {a1}
                    end

                    return {}
                end,
            }
        )
    end,
    composeFocusBehaviors = composeFocusBehaviors,
}