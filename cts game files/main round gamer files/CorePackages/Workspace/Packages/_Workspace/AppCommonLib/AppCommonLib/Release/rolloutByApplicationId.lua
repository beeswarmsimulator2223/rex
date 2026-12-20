-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AppCommonLib.AppCommonLib.Release.rolloutByApplicationId
-- Decompile time: 1.23 ms

local getNumericalApplicationId = require(script.Parent.getNumericalApplicationId)

local function getRolloutEnabledForUser(a1, a2)
    -- Line: 9
    -- upvalues: getNumericalApplicationId (val)
    -- types: a1: function
    local v1 = a1()
    local v2 = getNumericalApplicationId(a2)

    if v2 == nil then
        return v1 >= 100
    end

    return v2 % 100 + 1 <= v1
end

return function(a1, a2) -- Line: 28; upvalues: getNumericalApplicationId (val); types: a1: function
    local v1 = a1()
    local v2 = getNumericalApplicationId(a2)
    local u9 = if v2 ~= nil then v2 % 100 + 1 <= v1 else v1 >= 100

    return function() -- Line: 34; upvalues: u9 (val)
        return u9
    end
end