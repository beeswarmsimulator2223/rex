-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.GenericAbuseReporting.GenericAbuseReporting.createControllableThrowingMock
-- Decompile time: 1.84 ms

local Parent = (script:FindFirstAncestor("GenericAbuseReporting")).Parent
local React = require(Parent.React)

return function() -- Line: 24; upvalues: React (val)
    local u0 = {renderCount = 0}
    return {
        reset = function() -- Line: 27; upvalues: u0 (val)
            u0.mode = nil
            u0.renderCount = 0
        end,
        setMode = function(a1) -- Line: 32; upvalues: u0 (val); types: a1: string?
            u0.mode = a1
        end,
        wrap = function(a1) -- Line: 36; upvalues: u0 (val), React (upval); types: a1: function
            return function(a1_2) -- Line: 37; upvalues: u0 (upval), React (upval), a1 (val)
                local u10
                local v1 = u0
                v1.renderCount = v1.renderCount + 1
                local renderCount = u0.renderCount
                _, u10 = React.useState(0)
                local v2 = {renderCount}

                React.useEffect(
                    function() -- Line: 42; upvalues: u0 (upval), renderCount (val), u10 (val)
                        if u0.mode == "afterFirst" and renderCount == 1 then
                            u10(1)
                        end
                    end,
                    v2
                )

                if u0.mode == "always" then
                    error("simulated render error (pre-handle)")
                elseif u0.mode == "afterFirst" and renderCount > 1 then
                    error("simulated render error (post-handle)")
                end

                return a1(a1_2)
            end
        end,
    }
end