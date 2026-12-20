-- Script path: game:GetService("CorePackages").Packages._Index.RoactNavigation.RoactNavigation.routers.StackActions
-- Decompile time: 1.90 ms

local Parent_2 = script.Parent.Parent
local Parent = Parent_2.Parent
local Object = require(Parent.LuauPolyfill).Object
local NavigationSymbol = require(Parent_2.NavigationSymbol)
local POP = NavigationSymbol("POP")
local POP_TO_TOP = NavigationSymbol("POP_TO_TOP")
local PUSH = NavigationSymbol("PUSH")
local RESET = NavigationSymbol("RESET")
local REPLACE = NavigationSymbol("REPLACE")
local COMPLETE_TRANSITION = NavigationSymbol("COMPLETE_TRANSITION")
local v1 = {
    Pop = POP,
    PopToTop = POP_TO_TOP,
    Push = PUSH,
    Reset = RESET,
    Replace = REPLACE,
    CompleteTransition = COMPLETE_TRANSITION,
}
local v2 = {
    __index = function(a1, a2) -- Line: 34
        error(("%q is not a valid member of StackActions"):format((tostring(a2))), 2)
    end,
}

setmetatable(v1, v2)

function v1.pop(a1) -- Line: 40; upvalues: POP (val), Object (val)
    local v1 = {type = POP}

    if a1 then
        return (Object.assign(v1, a1))
    end

    return v1
end

function v1.popToTop(a1) -- Line: 46; upvalues: POP_TO_TOP (val), Object (val)
    local v1 = {type = POP_TO_TOP}

    if a1 then
        return (Object.assign(v1, a1))
    end

    return v1
end

function v1.push(a1) -- Line: 52; upvalues: PUSH (val), Object (val)
    local v1 = {type = PUSH}

    if a1 then
        return (Object.assign(v1, a1))
    end

    return v1
end

function v1.reset(a1) -- Line: 59; upvalues: RESET (val), Object (val)
    local v1 = {type = RESET}

    if a1 then
        return (Object.assign(v1, a1))
    end

    return v1
end

function v1.replace(a1) -- Line: 65; upvalues: REPLACE (val), Object (val)
    local v1 = {preserveFocus = true, type = REPLACE}

    if a1 then
        return (Object.assign(v1, a1))
    end

    return v1
end

function v1.completeTransition(a1) -- Line: 70; upvalues: COMPLETE_TRANSITION (val), Object (val)
    local v1 = {preserveFocus = true, type = COMPLETE_TRANSITION}

    if a1 then
        return (Object.assign(v1, a1))
    end

    return v1
end

return v1