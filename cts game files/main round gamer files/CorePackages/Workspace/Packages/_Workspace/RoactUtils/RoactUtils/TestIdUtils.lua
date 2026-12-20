-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.RoactUtils.RoactUtils.TestIdUtils
-- Decompile time: 1.43 ms

local Parent = (script:FindFirstAncestor("RoactUtils")).Parent
local FFlagLuaAppAddTestIdsForArrow = require(Parent.SharedFlags).FFlagLuaAppAddTestIdsForArrow

return {
    getTestId = function(a1, a2) -- Line: 19; upvalues: FFlagLuaAppAddTestIdsForArrow (val); types: a1: string?
        if not FFlagLuaAppAddTestIdsForArrow or not a1 then
            return nil
        end

        local v1 = ("data-testid=--%*"):format(a1)

        if a2 then
            v1 = ("%*-%*"):format(v1, (tostring(a2)))
        end

        return v1
    end,
}