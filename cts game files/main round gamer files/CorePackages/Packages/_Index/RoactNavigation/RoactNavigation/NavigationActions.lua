-- Script path: game:GetService("CorePackages").Packages._Index.RoactNavigation.RoactNavigation.NavigationActions
-- Decompile time: 2.19 ms

local NavigationSymbol = require(script.Parent.NavigationSymbol)
local BACK = NavigationSymbol("BACK")
local INIT = NavigationSymbol("INIT")
local NAVIGATE = NavigationSymbol("NAVIGATE")
local SET_PARAMS = NavigationSymbol("SET_PARAMS")
local v1 = {Back = BACK, Init = INIT, Navigate = NAVIGATE, SetParams = SET_PARAMS}
local v2 = {
    __index = function(a1, a2) -- Line: 24
        error(("%q is not a valid member of NavigationActions"):format((tostring(a2))), 2)
    end,
}

setmetatable(v1, v2)

function v1.back(a1) -- Line: 30; upvalues: BACK (val)
    local v1 = a1 or {}
    return {type = BACK, key = v1.key, immediate = v1.immediate}
end

function v1.init(a1) -- Line: 40; upvalues: INIT (val)
    return {type = INIT, params = (a1 or {}).params}
end

function v1.navigate(a1) -- Line: 49; upvalues: NAVIGATE (val)
    local v1 = a1 or {}
    return {
        type = NAVIGATE,
        routeName = v1.routeName,
        params = v1.params,
        action = v1.action,
        key = v1.key,
    }
end

function v1.setParams(a1) -- Line: 61; upvalues: SET_PARAMS (val)
    local v1 = a1 or {}
    return {preserveFocus = true, type = SET_PARAMS, key = v1.key, params = v1.params}
end

return v1