-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.HttpStore.HttpStore.createMockInstance
-- Decompile time: 0.74 ms

local Parent_2 = script.Parent.Parent
local createMockHttpStore = require(Parent_2.InternalHttpStore).createMockHttpStore

return function() -- Line: 67; upvalues: createMockHttpStore (val)
    local u1 = createMockHttpStore()
    return {
        get = function() -- Line: 72; upvalues: u1 (val)
            return u1
        end,
        _create = function() -- Line: 75; upvalues: u1 (val)
            return u1
        end,
        _dispose = function() -- Line: 78; upvalues: u1 (val)
            u1.reset()
        end,
        setResponse = u1.setResponse,
        reset = u1.reset,
        mockStore = u1,
    }
end