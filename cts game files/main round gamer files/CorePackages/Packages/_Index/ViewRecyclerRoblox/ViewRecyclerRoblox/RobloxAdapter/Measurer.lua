-- Script path: game:GetService("CorePackages").Packages._Index.ViewRecyclerRoblox.ViewRecyclerRoblox.RobloxAdapter.Measurer
-- Decompile time: 4.13 ms

local RunService = game:GetService("RunService")
local ViewRecyclerRoblox = script:FindFirstAncestor("ViewRecyclerRoblox")
local axisMap = require(ViewRecyclerRoblox.RobloxAdapter.axisMap)

return {
    attach = function(a1) -- Line: 48; upvalues: axisMap (val), RunService (val); types: a1: table
        local u12
        local instance = a1.instance
        local axis = a1.axis
        local getState = a1.getState
        local onItemMeasured = a1.onItemMeasured
        local isRendered = a1.isRendered
        local u6 = {}
        local u7 = nil
        local u8 = nil
        local u9 = {}

        local function publish(a1)
            -- Line: 73
            -- upvalues: isRendered (val), instance (val), axisMap (upval), axis (val), u7 (ref), u8 (ref)
            -- upvalues: onItemMeasured (val)
            -- types: a1: userdata
            if isRendered ~= nil and not isRendered() then
                return false
            end

            local AbsoluteSize = instance.AbsoluteSize

            if (axisMap.crossOf(AbsoluteSize, axis)) <= 0 then
                return true
            end

            local v1 = axisMap.mainOf(instance.AbsoluteSize, axis)
            local v2 = false

            if u7 == a1 then
                v2 = u8 == v1
            end

            if not v2 then
                onItemMeasured(a1, v1)

                u7 = a1
                u8 = v1
            end

            return true
        end

        function u12()
            -- Line: 96
            -- upvalues: getState (val), u9 (val), RunService (upval), u6 (val), publish (val), u12 (ref)
            local u1 = getState()

            if u1 ~= nil and u9[u1] == nil then
                local u4 = nil
                u4 = RunService.Heartbeat:Once(function()
                    -- Line: 103
                    -- upvalues: u6 (upval), u4 (ref), u9 (upval), u1 (val), getState (upval), publish (upval)
                    -- upvalues: u12 (upval)
                    u6[u4] = nil

                    if u9[u1] == u4 then
                        u9[u1] = nil
                    end

                    local v1 = getState()

                    if v1 ~= u1 then
                        return
                    end

                    if not publish(v1) then
                        u12()
                    end
                end)
                u6[u4] = true
                u9[u1] = u4
            end
        end

        local v1 = u12
        local u20 = (instance:GetPropertyChangedSignal("AbsoluteSize")):Connect(v1)

        return {
            scheduleSettle = u12,
            measureNow = function() -- Line: 138; upvalues: getState (val), publish (val)
                local v1 = getState()

                if v1 ~= nil then
                    publish(v1)
                end
            end,
            getPendingCount = function() -- Line: 144; upvalues: u6 (val)
                local v1 = 0

                for i in u6 do
                    v1 = v1 + 1
                end

                return v1
            end,
            disconnect = function() -- Line: 127; upvalues: u20 (val), u6 (val), u9 (val)
                u20:Disconnect()

                for i in u6 do
                    i:Disconnect()
                end

                table.clear(u6)
                table.clear(u9)
            end,
        }
    end,
}