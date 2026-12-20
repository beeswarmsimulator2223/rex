-- Script path: game:GetService("CorePackages").Packages._Index["Motion-31ab8d40-0.1.0"].Motion.AnimatePresence.PresenceProvider
-- Decompile time: 3.13 ms

local Motion = script:FindFirstAncestor("Motion")
local Parent = Motion.Parent
local React = require(Parent.React)
local PresenceContext = require(Motion.AnimatePresence.PresenceContext)
local useIdFallback = require(Motion.AnimatePresence.utils).useIdFallback

return function(a1) -- Line: 30; upvalues: useIdFallback (val), React (val), PresenceContext (val); types: a1: table
    if a1 == nil then
        error("PresenceProvider: props cannot be nil")
    end

    local children = a1.children
    local isPresent = a1.isPresent

    if isPresent == nil then
        isPresent = true
    end

    local passThroughData = a1.passThroughData
    local u22 = nil
    local success, err = pcall(function() -- Line: 53; upvalues: u22 (ref), useIdFallback (upval)
        u22 = useIdFallback()
    end)

    if not success then
        warn("PresenceProvider: Error generating ID:", err)

        u22 = "presence-" .. useIdFallback()
    end

    local u36 = nil
    local success_2, err_2 = pcall(function() -- Line: 64; upvalues: u36 (ref), React (upval)
        u36 = React.useRef({})
    end)

    if not success_2 then
        warn("PresenceProvider: Error creating childrenPresence ref:", err_2)

        u36 = {current = {}}
    end

    local u42 = {id = u22, isPresent = isPresent}

    function u42.register(a1) -- Line: 95; upvalues: u36 (ref)
        u36.current[a1] = false
        return function() -- Line: 99; upvalues: u36 (upval), a1 (val)
            u36.current[a1] = nil
        end
    end

    function u42.onExitComplete(a1_2) -- Line: 74; upvalues: u36 (ref), a1 (val)
        if u36.current then
            u36.current[a1_2] = true
        end

        local v1 = true

        for k, v in pairs(u36.current) do
            if not v then
                v1 = false
                break
            end
        end

        if v1 and a1.onExitComplete then
            a1.onExitComplete()
        end
    end

    u42.passThroughData = passThroughData
    local u50 = nil
    local success_3, err_3 = pcall(function()
        -- Line: 114
        -- upvalues: u50 (ref), React (upval), PresenceContext (upval), u42 (val), children (val)
        u50 = React.createElement(
            PresenceContext.Provider,
            {value = u42},
            children
        )
    end)

    if not success_3 then
        warn("PresenceProvider: Error creating PresenceContext.Provider:", err_3)
    end

    return u50 or React.createElement(
        React.Fragment,
        {},
        children
    )
end