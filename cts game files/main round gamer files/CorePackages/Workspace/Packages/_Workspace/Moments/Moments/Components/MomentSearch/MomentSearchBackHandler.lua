-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.Moments.Moments.Components.MomentSearch.MomentSearchBackHandler
-- Decompile time: 0.84 ms

local u0 = nil
return {
    register = function(a1) -- Line: 5; upvalues: u0 (ref); types: a1: function
        local function handler() -- Line: 6; upvalues: a1 (val)
            a1()
        end

        u0 = handler

        return function() -- Line: 10; upvalues: u0 (upval), handler (val)
            if u0 == handler then
                u0 = nil
            end
        end
    end,
    tryHandle = function() -- Line: 17; upvalues: u0 (ref)
        if u0 == nil then
            return false
        end

        u0()

        return true
    end,
}