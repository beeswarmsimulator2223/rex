-- Script path: game:GetService("CorePackages").Packages._Index.ReactRoblox.ReactRoblox.client.ReactRobloxComponentTree
-- Decompile time: 5.49 ms

local Parent = script.Parent.Parent.Parent
require(script.Parent["ReactRobloxHostTypes.roblox"])
require(Parent.ReactReconciler)

local Shared = require(Parent.Shared)
local u15 = nil
local u16 = nil
local u17 = nil
local u18 = nil
local u19 = nil
local u20 = nil
local invariant = Shared.invariant
local v1 = {}
local u23 = {}
local u24 = {}
local u25 = {}
local v2 = string.sub(tostring((math.random())), 3)
local u35 = "__reactFiber$" .. v2
local u38 = "__reactContainer$" .. v2

function v1.precacheFiberNode(a1, a2) -- Line: 66; upvalues: u24 (val)
    u24[a2] = a1
end

function v1.uncacheFiberNode(a1) -- Line: 73; upvalues: u24 (val), u25 (val)
    u24[a1] = nil
    u25[a1] = nil
end

function v1.markContainerAsRoot(a1, a2) -- Line: 80; upvalues: u23 (val)
    u23[a2] = a1
end

function v1.unmarkContainerAsRoot(a1) -- Line: 86; upvalues: u23 (val)
    u23[a1] = nil
end

function v1.isContainerMarkedAsRoot(a1) -- Line: 92; upvalues: u23 (val)
    return not not u23[a1]
end

function v1.getClosestInstanceFromNode(a1) -- Line: 106; upvalues: u24 (val), u20 (ref); types: a1: userdata
    local alternate, v1, v2
    local v3 = u24[a1]

    if v3 then
        return v3
    end

    local Parent = a1.Parent
    local v4 = a1

    while Parent do
        v3 = u24[Parent]

        if v3 then
            alternate = v3.alternate

            if v3.child ~= nil then
                if u20 == nil then
                    u20 = require(script.Parent.ReactRobloxHostConfig).getParentSuspenseInstance
                end

                v1 = u20(v4)

                while v1 ~= nil do
                    v2 = u24[v1]

                    if v2 then
                        return v2
                    end

                    v1 = u20(v1)
                end

                return v3
            end

            if alternate ~= nil and alternate.child ~= nil then
                if u20 == nil then
                    u20 = require(script.Parent.ReactRobloxHostConfig).getParentSuspenseInstance
                end

                v1 = u20(v4)

                while v1 ~= nil do
                    v2 = u24[v1]

                    if v2 then
                        return v2
                    end

                    v1 = u20(v1)
                end
            end

            return v3
        end

        Parent = Parent.Parent
    end

    return nil
end

function v1.getInstanceFromNode(a1)
    -- Line: 190
    -- upvalues: u15 (ref), u16 (ref), Shared (val), u17 (ref), u18 (ref), u19 (ref), u24 (val), u23 (val), u35 (val)
    -- upvalues: u38 (val)
    local v1

    if u15 == nil then
        u15 = require(script.Parent.Parent["ReactReconciler.roblox"]).ReactWorkTags
        u16 = u15.HostComponent

        if not Shared.ReactFeatureFlags.fixGetInstanceFromNode then
            u17 = u15.HostComponent
            u18 = u15.HostComponent
            u19 = u15.HostComponent
        else
            u17 = u15.HostText
            u18 = u15.HostRoot
            u19 = u15.SuspenseComponent
        end
    end

    if not (if not Shared.ReactFeatureFlags.fixGetInstanceFromNode then
        a1[u35] or a1[u38]
    else
        u24[a1] or u23[a1]) then
        return nil
    end

    if v1.tag ~= u16
        and v1.tag ~= u17
        and v1.tag ~= u19
        and v1.tag ~= u18 then
        return nil
    end

    return v1
end

function v1.getNodeFromInstance(a1) -- Line: 237; upvalues: u16 (ref), u17 (ref), invariant (val)
    if a1.tag ~= u16 and a1.tag ~= u17 then
        invariant(false, "getNodeFromInstance: Invalid argument.")
        error("getNodeFromInstance: Invalid argument.")

        return
    end

    return a1.stateNode
end

function v1.getFiberCurrentPropsFromNode(a1) -- Line: 251; upvalues: u25 (val)
    return u25[a1]
end

function v1.updateFiberProps(a1, a2) -- Line: 257; upvalues: u25 (val)
    u25[a1] = a2
end

return v1