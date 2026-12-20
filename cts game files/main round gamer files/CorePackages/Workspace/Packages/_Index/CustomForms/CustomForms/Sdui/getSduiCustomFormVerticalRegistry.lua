-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.CustomForms.CustomForms.Sdui.getSduiCustomFormVerticalRegistry
-- Decompile time: 0.54 ms

local function createSduiCustomFormVerticalRegistry() -- Line: 55
    local u0 = {}
    return {
        getVertical = function(a1) -- Line: 58; upvalues: u0 (val); types: a1: string
            return u0[a1]
        end,
        registerVertical = function(a1, a2) -- Line: 62; upvalues: u0 (val); types: a1: string, a2: table
            u0[a1] = a2
        end,
        debug_clear = function() -- Line: 66; upvalues: u0 (val)
            table.clear(u0)
        end,
    }
end

local u1 = nil

return function() -- Line: 79; upvalues: u1 (ref), createSduiCustomFormVerticalRegistry (val)
    if u1 == nil then
        u1 = createSduiCustomFormVerticalRegistry()
    end

    return u1
end