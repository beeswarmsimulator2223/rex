-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.AuthCommon.AuthCommon.Stores.GetCountryCodeListStore.createCountryCodeListStore
-- Decompile time: 0.98 ms

local AuthCommon = script:FindFirstAncestor("AuthCommon")
local Parent = AuthCommon.Parent

require(Parent.Signals)

local createSessionScopedSignal = require(Parent.SignalsUtils).createSessionScopedSignal
require(AuthCommon.Common.Types)

return function() -- Line: 14; upvalues: createSessionScopedSignal (val)
    local v1, u3 = createSessionScopedSignal({})
    return {
        getCountryCodeList = v1,
        setCountryCodeList = function(a1) -- Line: 17; upvalues: u3 (val)
            u3(a1)
        end,
        reset = function() -- Line: 21; upvalues: u3 (val)
            u3({})
        end,
    }
end