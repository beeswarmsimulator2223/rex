-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.FocusNavigationUtils.FocusNavigationUtils.FocusNavigableSurfaceRegistry
-- Decompile time: 4.67 ms

local Parent = script:FindFirstAncestor("FocusNavigationUtils").Parent
local React = require(Parent.React)
local useFocusGuiObject = (require(Parent.ReactFocusNavigation)).useFocusGuiObject
local u13 = {}

function u13.registered(a1, a2) -- Line: 33; types: a1: table, a2: table
    local v1 = a1[a2.name] or {}

    for i, j in v1 do
        if j == a2.guiObject then
            return a1
        end
    end

    local v2 = table.clone(a1)
    local v3 = table.clone(v1)

    table.insert(v3, a2.guiObject)

    v2[a2.name] = v3

    return v2
end

function u13.deRegistered(a1, a2) -- Line: 48; types: a1: table, a2: table
    local v1 = a1[a2.name]

    if v1 and #v1 ~= 0 then
        local v2 = {}

        for i, j in v1 do
            if j ~= a2.guiObject then
                table.insert(v2, j)
            end
        end

        local v3 = table.clone(a1)

        if #v2 == 0 then
            v3[a2.name] = nil
            return v3
        end

        v3[a2.name] = v2

        return v3
    end

    return a1
end

local function registryReducer(a1, a2) -- Line: 72; upvalues: u13 (val); types: a1: table
    local v1 = u13[a2.type]

    if v1 then
        return v1(a1, a2.payload)
    end

    error("Unknown action: " .. a2.type)
end

local u19 = React.createContext(nil)

return {
    Provider = function(a1) -- Line: 82; upvalues: React (val), registryReducer (val), u19 (val); types: a1: table
        local v1, v2 = React.useReducer(
            registryReducer,
            {}
        )
        return React.createElement(
            u19.Provider,
            {value = {state = v1, dispatch = v2}},
            a1.children
        )
    end,
    registryContext = u19,
    useRegisterFocusNavigableSurface = function() -- Line: 117; upvalues: React (val), u19 (val)
        local v1 = React.useContext(u19)
        local dispatch = if not v1 then nil else v1.dispatch

        return React.useCallback(
            function(a1, a2) -- Line: 120; upvalues: dispatch (val); types: a1: string, a2: userdata
                if dispatch then
                    dispatch({type = "registered", payload = {name = a1, guiObject = a2}})
                end
            end,
            {dispatch}
        )
    end,
    useDeRegisterFocusNavigableSurface = function() -- Line: 133; upvalues: React (val), u19 (val)
        local v1 = React.useContext(u19)
        local dispatch = if not v1 then nil else v1.dispatch

        return React.useCallback(
            function(a1, a2) -- Line: 136; upvalues: dispatch (val); types: a1: string, a2: userdata?
                if dispatch then
                    dispatch({type = "deRegistered", payload = {name = a1, guiObject = a2}})
                end
            end,
            {dispatch}
        )
    end,
    useRegistryEntry = function(a1) -- Line: 89; upvalues: React (val), u19 (val); types: a1: string
        local v1 = React.useContext(u19)

        if v1 == nil then
            return nil
        end

        local v2 = v1.state[a1]

        if v2 ~= nil and #v2 ~= 0 then
            return v2[#v2]
        end

        return nil
    end,
    useRegistryEntries = function(a1) -- Line: 107; upvalues: React (val), u19 (val); types: a1: string
        local v1 = React.useContext(u19)

        if v1 == nil then
            return nil
        end

        return v1.state[a1]
    end,
    useFocusRegistryEntry = function(a1) -- Line: 149; upvalues: useFocusGuiObject (val), React (val), u19 (val); types: a1: string
        local u14
        local u2 = useFocusGuiObject()
        local v1 = React.useContext(u19)

        if v1 ~= nil then
            local v2 = v1.state[a1]
            u14 = if v2 == nil then nil else if #v2 ~= 0 then v2[#v2] else nil
        else
            u14 = nil
        end

        return React.useCallback(
            function() -- Line: 152; upvalues: u14 (val), u2 (val)
                if u14 then
                    u2(u14)
                end
            end,
            {u2, u14}
        )
    end,
}