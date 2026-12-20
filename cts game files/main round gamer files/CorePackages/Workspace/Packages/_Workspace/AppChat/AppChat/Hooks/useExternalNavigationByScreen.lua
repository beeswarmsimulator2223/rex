-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AppChat.AppChat.Hooks.useExternalNavigationByScreen
-- Decompile time: 2.34 ms

local Parent = script:FindFirstAncestor("AppChat").Parent
local AppCommonLib = require(Parent.AppCommonLib)
local React = require(Parent.React)
local useCallback = React.useCallback
local useReducer = React.useReducer
local Immutable = AppCommonLib.Immutable

local function externalNavigationByScreenReducer(a1, a2)
    -- Line: 20
    -- upvalues: Immutable (val)
    -- types: a1: table, a2: table
    if a2.callback == nil then
        return Immutable.RemoveFromDictionary(a1, a2.screen)
    end

    assert(a2.callback ~= nil, "")

    return Immutable.Set(a1, a2.screen, a2.callback)
end

return function() -- Line: 29; upvalues: useReducer (val), externalNavigationByScreenReducer (val), useCallback (val)
    local v1, u4 = useReducer(
        externalNavigationByScreenReducer,
        {}
    )
    local v2 = {u4}

    return v1,
        (useCallback(
            function(a1, a2) -- Line: 31; upvalues: u4 (val); types: a1: function?, a2: string
                u4({callback = a1, screen = a2})
            end,
            v2
        ))
end