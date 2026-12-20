-- Script path: game:GetService("CorePackages").Packages._Index.ReactGlobals.ReactGlobals["ReactGlobals.global"]
-- Decompile time: 2.79 ms

local Parent_2 = script.Parent.Parent

if not require(Parent_2.SafeFlags).createGetFFlag("ReactIsolatedGlobalsEnabled")() then
    return _G
end

local function loadFromGlobal(a1, a2) -- Line: 49; types: a1: string
    local v1 = _G[a1]

    if v1 ~= nil then
        return v1
    end

    return a2
end

local v1 = {}
local __DEV__ = _G.__DEV__
v1.__DEV__ = if __DEV__ == nil then false else __DEV__
local __PROFILE__ = _G.__PROFILE__
v1.__PROFILE__ = if __PROFILE__ == nil then false else __PROFILE__
local __EXPERIMENTAL__ = _G.__EXPERIMENTAL__
v1.__EXPERIMENTAL__ = if __EXPERIMENTAL__ == nil then false else __EXPERIMENTAL__
local __DEBUG__ = _G.__DEBUG__
v1.__DEBUG__ = if __DEBUG__ == nil then false else __DEBUG__
local __YOLO__ = _G.__YOLO__
v1.__YOLO__ = if __YOLO__ == nil then false else __YOLO__
local __DISABLE_ALL_WARNINGS_EXCEPT_PROP_VALIDATION__ = _G.__DISABLE_ALL_WARNINGS_EXCEPT_PROP_VALIDATION__
v1.__DISABLE_ALL_WARNINGS_EXCEPT_PROP_VALIDATION__ = if __DISABLE_ALL_WARNINGS_EXCEPT_PROP_VALIDATION__ == nil then
    false
else
    __DISABLE_ALL_WARNINGS_EXCEPT_PROP_VALIDATION__
local __REACT_DEVTOOLS_GLOBAL_HOOK__ = _G.__REACT_DEVTOOLS_GLOBAL_HOOK__
v1.__REACT_DEVTOOLS_GLOBAL_HOOK__ = if __REACT_DEVTOOLS_GLOBAL_HOOK__ == nil then
    nil
else
    __REACT_DEVTOOLS_GLOBAL_HOOK__
local __REACT_DEVTOOLS_ATTACH__ = _G.__REACT_DEVTOOLS_ATTACH__
v1.__REACT_DEVTOOLS_ATTACH__ = if __REACT_DEVTOOLS_ATTACH__ == nil then nil else __REACT_DEVTOOLS_ATTACH__
local __REACT_DEVTOOLS_APPEND_COMPONENT_STACK__ = _G.__REACT_DEVTOOLS_APPEND_COMPONENT_STACK__
v1.__REACT_DEVTOOLS_APPEND_COMPONENT_STACK__ = if __REACT_DEVTOOLS_APPEND_COMPONENT_STACK__ == nil then
    false
else
    __REACT_DEVTOOLS_APPEND_COMPONENT_STACK__
local __REACT_DEVTOOLS_BREAK_ON_CONSOLE_ERRORS__ = _G.__REACT_DEVTOOLS_BREAK_ON_CONSOLE_ERRORS__
v1.__REACT_DEVTOOLS_BREAK_ON_CONSOLE_ERRORS__ = if __REACT_DEVTOOLS_BREAK_ON_CONSOLE_ERRORS__ == nil then
    false
else
    __REACT_DEVTOOLS_BREAK_ON_CONSOLE_ERRORS__
local __REACT_DEVTOOLS_COMPONENT_FILTERS__ = _G.__REACT_DEVTOOLS_COMPONENT_FILTERS__
v1.__REACT_DEVTOOLS_COMPONENT_FILTERS__ = if __REACT_DEVTOOLS_COMPONENT_FILTERS__ == nil then
    nil
else
    __REACT_DEVTOOLS_COMPONENT_FILTERS__
local __LOCALSTORAGE__ = _G.__LOCALSTORAGE__
v1.__LOCALSTORAGE__ = if __LOCALSTORAGE__ == nil then nil else __LOCALSTORAGE__
local __SESSIONSTORAGE__ = _G.__SESSIONSTORAGE__
v1.__SESSIONSTORAGE__ = if __SESSIONSTORAGE__ == nil then nil else __SESSIONSTORAGE__
local __COMPAT_WARNINGS__ = _G.__COMPAT_WARNINGS__
v1.__COMPAT_WARNINGS__ = if __COMPAT_WARNINGS__ == nil then false else __COMPAT_WARNINGS__
local __TESTEZ_RUNNING_TEST__ = _G.__TESTEZ_RUNNING_TEST__
v1.__TESTEZ_RUNNING_TEST__ = if __TESTEZ_RUNNING_TEST__ == nil then false else __TESTEZ_RUNNING_TEST__
local __ROACT_17_MOCK_SCHEDULER__ = _G.__ROACT_17_MOCK_SCHEDULER__
v1.__ROACT_17_MOCK_SCHEDULER__ = if __ROACT_17_MOCK_SCHEDULER__ == nil then
    false
else
    __ROACT_17_MOCK_SCHEDULER__
local __ROACT_17_INLINE_ACT__ = _G.__ROACT_17_INLINE_ACT__
v1.__ROACT_17_INLINE_ACT__ = if __ROACT_17_INLINE_ACT__ == nil then false else __ROACT_17_INLINE_ACT__

return v1