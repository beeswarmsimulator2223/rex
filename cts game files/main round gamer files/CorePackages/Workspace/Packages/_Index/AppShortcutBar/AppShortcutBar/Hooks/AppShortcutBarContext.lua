-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.AppShortcutBar.AppShortcutBar.Hooks.AppShortcutBarContext
-- Decompile time: 2.71 ms

local AppShortcutBar = script:FindFirstAncestor("AppShortcutBar")
local Parent = AppShortcutBar.Parent
local React = require(Parent.React)

require(Parent.FocusNavigationUtils)

local v1 = require(AppShortcutBar.Stores.GetButtonHoldStore)(false)
local v2 = {ButtonHoldStarted = "ButtonHoldStarted", ButtonHoldEnded = "ButtonHoldEnded"}
local u20 = {}

u20[v2.ButtonHoldStarted] = function(a1, a2) -- Line: 40; types: a1: table, a2: table
    local v1 = table.clone(a1)
    v1.heldProgress[a2.eventName] = a2.progress

    return v1
end

u20[v2.ButtonHoldEnded] = function(a1, a2) -- Line: 45; types: a1: table, a2: table
    local v1 = table.clone(a1)
    v1.heldProgress[a2.eventName] = nil

    return v1
end

local function registryReducer(a1, a2) -- Line: 52; upvalues: u20 (val); types: a1: table
    local v1 = u20[a2.type]

    if v1 then
        return v1(a1, a2.payload)
    end

    error("Unknown action: " .. a2.type)
end

local u28 = React.createContext(nil)

return {
    Context = u28,
    Provider = function(a1) -- Line: 62; upvalues: React (val), registryReducer (val), u28 (val); types: a1: table
        local v1, v2 = React.useReducer(
            registryReducer,
            {heldProgress = {}}
        )
        return React.createElement(
            u28.Provider,
            {value = {state = v1, dispatch = v2}},
            a1.children
        )
    end,
    useDispatchButtonHoldStarted = v1.useDispatchButtonHoldStarted,
    useDispatchButtonHoldEnded = v1.useDispatchButtonHoldEnded,
    useHeldProgressByEvent = v1.useHeldProgressByEvent,
    AppShortcutBarStateActionEnum = v2,
}