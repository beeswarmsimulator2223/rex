-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.GenericChallenges.GenericChallenges.Utils.addRawValueMethodToEnum
-- Decompile time: 1.02 ms

return function(a1, a2) -- Line: 9
    local u2 = {}

    for k, v in pairs(a2) do
        u2[a1[k]] = v
    end

    local v1 = getmetatable(a1)
    local __index = v1.__index

    function v1.__index(a1, a2) -- Line: 17; upvalues: u2 (val), __index (val)
        if a2 == "toRawValue" then
            return function(a1) -- Line: 19; upvalues: u2 (upval)
                return u2[a1]
            end
        end

        return __index[a2]
    end
end