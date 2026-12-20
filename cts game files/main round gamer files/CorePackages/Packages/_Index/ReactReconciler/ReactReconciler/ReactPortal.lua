-- Script path: game:GetService("CorePackages").Packages._Index.ReactReconciler.ReactReconciler.ReactPortal
-- Decompile time: 0.79 ms

local Parent = script.Parent.Parent
local REACT_PORTAL_TYPE = require(Parent.Shared).ReactSymbols.REACT_PORTAL_TYPE

require(Parent.Shared)

return {
    createPortal = function(a1, a2, a3, a4) -- Line: 19; upvalues: REACT_PORTAL_TYPE (val); types: a4: string?
        if a4 ~= nil then
            a4 = tostring(a4)
        end

        return {
            ["$$typeof"] = REACT_PORTAL_TYPE,
            key = a4,
            children = a1,
            containerInfo = a2,
            implementation = a3,
        }
    end,
}