-- Script path: game:GetService("CorePackages").Packages._Index["Motion-31ab8d40-0.0.7"].Motion.AnimatePresence.PresenceChild
-- Decompile time: 2.40 ms

local Parent = script.Parent.Parent.Parent
local React = require(Parent.React)
local useIdFallback = require(script.Parent.utils).useIdFallback
local PresenceContext = require(script.Parent.PresenceContext)

local function newChildrenMap() -- Line: 36
    return {}
end

return function(a1) -- Line: 40; upvalues: React (val), useIdFallback (val), PresenceContext (val); types: a1: table
    if not a1.children or typeof(a1.children) == "string" then
        error("PresenceChild: children must be a React.Element")
    end

    if not a1.children.type then
        error("PresenceChild: children must be a React.Element")
    end

    if a1.onExitComplete
        and typeof(a1.onExitComplete) ~= "function"
        and not a1.onExitComplete._isMockFunction then
        error("PresenceChild: onExitComplete must be a function")
    end

    local children_2 = a1.children
    local isPresent = a1.isPresent
    local onExitComplete = a1.onExitComplete
    local passThroughData = a1.passThroughData
    local presenceId = a1.presenceId
    local current = React.useRef({}).current
    local v1 = {
        id = presenceId or useIdFallback(),
        isPresent = isPresent ~= false,
        passThroughData = passThroughData,
        onExitComplete = function(a1) -- Line: 76; upvalues: current (val), onExitComplete (val); types: a1: string
            current[a1] = true
            local v1 = true

            for k, v in pairs(current) do
                if not v then
                    v1 = false
                    break
                end
            end

            if v1 and onExitComplete then
                onExitComplete()
            end
        end,
    }

    if isPresent ~= nil then
        for k, v in pairs(current) do
            current[k] = false
        end
    end

    return React.createElement(
        PresenceContext.Provider,
        {value = v1},
        children_2
    )
end