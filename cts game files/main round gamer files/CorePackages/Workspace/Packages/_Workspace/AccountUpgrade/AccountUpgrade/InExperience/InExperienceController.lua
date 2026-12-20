-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AccountUpgrade.AccountUpgrade.InExperience.InExperienceController
-- Decompile time: 10.42 ms

local CoreGui = game:GetService("CoreGui")
local AccountUpgrade = script:FindFirstAncestor("AccountUpgrade")
local Parent = AccountUpgrade.Parent
local React = require(Parent.React)
local ReactRoblox = require(Parent.ReactRoblox)
local AccountUpgradeFlow = require(AccountUpgrade.AccountUpgradeFlow)
local u20 = {}
u20[AccountUpgradeFlow.Pioneer] = {
    canDismiss = true,
    getView = function() -- Line: 66
        return (require(script.Parent.AccountUpgradePromptApp))
    end,
}
local u24 = nil
local u25 = nil
local u26 = {}

local function isCurrentHost(a1, a2) -- Line: 77; upvalues: u25 (ref), u24 (ref); types: a1: table?, a2: userdata?
    local v1 = false

    if u25 == a1 then
        v1 = u24 == a2
    end

    return v1
end

local function cleanupHost(a1, a2) -- Line: 81; upvalues: u25 (ref), u24 (ref); types: a1: table?, a2: userdata?
    local v1 = false

    if u25 == a1 then
        v1 = u24 == a2
    end

    if not v1 then
        return
    end

    u25 = nil
    u24 = nil

    if a1 then
        pcall(function() -- Line: 90; upvalues: a1 (val)
            a1:unmount()
        end)
    end

    if a2 then
        a2:Destroy()
    end
end

function u26.unmount() -- Line: 99; upvalues: cleanupHost (val), u25 (ref), u24 (ref)
    cleanupHost(u25, u24)
end

local function completeAfterCurrentEvent(a1, a2, a3, a4)
    -- Line: 103
    -- upvalues: u25 (ref), u24 (ref), cleanupHost (val)
    -- types: a1: table, a2: userdata, a3: function?, a4: table
    task.defer(function()
        -- Line: 109
        -- upvalues: a1 (val), a2 (val), u25 (upval), u24 (upval), cleanupHost (upval), a3 (val), a4 (val)
        local v1 = false

        if u25 == a1 then
            v1 = u24 == a2
        end

        if not v1 then
            return
        end

        cleanupHost(a1, a2)

        if a3 then
            a3(a4)
        end
    end)
end

local function isMounted() -- Line: 122; upvalues: u25 (ref), u24 (ref), CoreGui (val)
    local v1 = false

    if u25 ~= nil then
        v1 = false

        if u24 ~= nil then
            v1 = u24.Parent == CoreGui
        end
    end

    return v1
end

local function unmountStaleHost() -- Line: 126; upvalues: u25 (ref), u24 (ref), CoreGui (val), u26 (val)
    if u25 ~= nil then
        local v1 = false

        if u25 ~= nil then
            v1 = false

            if u24 ~= nil then
                v1 = u24.Parent == CoreGui
            end
        end

        if not v1 then
            u26.unmount()
        end
    end
end

function u26.mount(a1)
    -- Line: 132
    -- upvalues: u25 (ref), u24 (ref), CoreGui (val), u26 (val), u20 (val), ReactRoblox (val), cleanupHost (val)
    -- upvalues: React (val)
    -- types: a1: table
    local v1

    if u25 ~= nil then
        v1 = false

        if u25 ~= nil then
            v1 = false

            if u24 ~= nil then
                v1 = u24.Parent == CoreGui
            end
        end

        if not v1 then
            u26.unmount()
        end
    end

    v1 = false

    if u25 ~= nil then
        v1 = false

        if u24 ~= nil then
            v1 = u24.Parent == CoreGui
        end
    end

    if v1 then
        return "already_mounted"
    end

    local u31 = u20[a1.flow]

    if u31 == nil then
        return "unsupported_flow"
    end

    local ScreenGui = Instance.new("ScreenGui")
    u24 = ScreenGui
    local u36 = nil
    local success, err = pcall(function()
        -- Line: 149
        -- upvalues: ScreenGui (val), CoreGui (upval), ReactRoblox (upval), u36 (ref), u25 (upval), a1 (val)
        -- upvalues: u24 (upval), cleanupHost (upval), u31 (val), React (upval)
        local v1, v2
        ScreenGui.Name = "InExperienceAccountUpgradePrompt"
        ScreenGui.AutoLocalize = false
        ScreenGui.DisplayOrder = 6
        ScreenGui.IgnoreGuiInset = true
        ScreenGui.ResetOnSpawn = false
        ScreenGui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
        ScreenGui.Parent = CoreGui
        local u17 = ReactRoblox.createRoot(ScreenGui)
        u36 = u17
        u25 = u17
        local u18 = false

        local function v3(a1_2)
            -- Line: 162
            -- upvalues: u18 (ref), u17 (val), ScreenGui (upval), a1 (upval), u25 (upval), u24 (upval)
            -- upvalues: cleanupHost (upval)
            -- types: a1_2: table
            if u18 then
                return
            end

            u18 = true
            local u3 = u17
            local u4 = ScreenGui
            local onComplete = a1.onComplete

            task.defer(function()
                -- Line: 109
                -- upvalues: u3 (val), u4 (val), u25 (upval), u24 (upval), cleanupHost (upval), onComplete (val)
                -- upvalues: a1_2 (val)
                local v1 = false

                if u25 == u3 then
                    v1 = u24 == u4
                end

                if not v1 then
                    return
                end

                cleanupHost(u3, u4)

                if onComplete then
                    onComplete(a1_2)
                end
            end)
        end

        local function v4(a1_2)
            -- Line: 169
            -- upvalues: u18 (ref), u17 (val), ScreenGui (upval), a1 (upval), u25 (upval), u24 (upval)
            -- upvalues: cleanupHost (upval)
            local u1 = {reason = "success", result = a1_2}

            if u18 then
                return
            end

            u18 = true
            local u4 = u17
            local u5 = ScreenGui
            local onComplete = a1.onComplete

            task.defer(function()
                -- Line: 109
                -- upvalues: u4 (val), u5 (val), u25 (upval), u24 (upval), cleanupHost (upval), onComplete (val)
                -- upvalues: u1 (val)
                local v1 = false

                if u25 == u4 then
                    v1 = u24 == u5
                end

                if not v1 then
                    return
                end

                cleanupHost(u4, u5)

                if onComplete then
                    onComplete(u1)
                end
            end)
        end

        if not u31.canDismiss then
            v2 = u31.getView()
            v1 = React.createElement(
                v2,
                {flow = a1.flow, onComplete = v4}
            )
        else
            v2 = u31.getView()
            v1 = React.createElement(
                v2,
                {
                    flow = a1.flow,
                    onDismiss = function()
                        -- Line: 181
                        -- upvalues: u18 (ref), u17 (val), ScreenGui (upval), a1 (upval), u25 (upval), u24 (upval)
                        -- upvalues: cleanupHost (upval)
                        local u0 = {reason = "user_closed"}

                        if u18 then
                            return
                        end

                        u18 = true
                        local u3 = u17
                        local u4 = ScreenGui
                        local onComplete = a1.onComplete

                        task.defer(function()
                            -- Line: 109
                            -- upvalues: u3 (val), u4 (val), u25 (upval), u24 (upval), cleanupHost (upval)
                            -- upvalues: onComplete (val), u0 (val)
                            local v1 = false

                            if u25 == u3 then
                                v1 = u24 == u4
                            end

                            if not v1 then
                                return
                            end

                            cleanupHost(u3, u4)

                            if onComplete then
                                onComplete(u0)
                            end
                        end)
                    end,
                    onComplete = v4,
                }
            )
        end

        u17:render(v1)
    end)

    if not success then
        cleanupHost(u36, ScreenGui)
        error(err, 0)
    end

    return "mounted"
end

return u26