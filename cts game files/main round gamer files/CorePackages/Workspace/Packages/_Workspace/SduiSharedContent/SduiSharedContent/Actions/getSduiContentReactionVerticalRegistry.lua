-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.SduiSharedContent.SduiSharedContent.Actions.getSduiContentReactionVerticalRegistry
-- Decompile time: 3.18 ms

local function createSduiContentReactionVerticalRegistry() -- Line: 25
    local u0 = {}
    return {
        getVertical = function(a1) -- Line: 28; upvalues: u0 (val); types: a1: string
            return u0[a1]
        end,
        registerVertical = function(a1, a2) -- Line: 32; upvalues: u0 (val); types: a1: string, a2: table
            u0[a1] = a2
        end,
        debug_clear = function() -- Line: 36; upvalues: u0 (val)
            table.clear(u0)
        end,
    }
end

local u1 = nil

return function() -- Line: 49; upvalues: u1 (ref), createSduiContentReactionVerticalRegistry (val)
    if u1 == nil then
        u1 = createSduiContentReactionVerticalRegistry()
    end

    return u1
end