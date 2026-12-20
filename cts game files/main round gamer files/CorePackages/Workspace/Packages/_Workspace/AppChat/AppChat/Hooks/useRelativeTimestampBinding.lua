-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AppChat.AppChat.Hooks.useRelativeTimestampBinding
-- Decompile time: 9.17 ms

local AppChat = script:FindFirstAncestor("AppChat")
local Parent = AppChat.Parent
local React = require(Parent.React)
local DateTime = require(Parent.Time).DateTime
local getConversationTimestamp = require(AppChat.Utils.getConversationTimestamp)

local function computeTimestamp(a1)
    -- Line: 10
    -- upvalues: getConversationTimestamp (val), DateTime (val)
    -- types: a1: number?
    if a1 == nil then
        return ""
    end

    return getConversationTimestamp(DateTime.fromUnixTimestamp(a1))
end

return function(a1) -- Line: 17; upvalues: React (val), computeTimestamp (val); types: a1: number?
    local v1, u7 = React.useBinding(computeTimestamp(a1))
    local v2 = {a1}

    React.useEffect(
        function() -- Line: 20; upvalues: u7 (val), computeTimestamp (upval), a1 (val)
            local scheduleUpdate
            u7(computeTimestamp(a1))

            if a1 == nil then
                return function() -- Line: 24
                end
            end

            local u7_2 = false

            function scheduleUpdate()
                -- Line: 29
                -- upvalues: u7_2 (ref), u7 (upval), computeTimestamp (upval), a1 (upval), scheduleUpdate (val)
                task.delay(
                    30,
                    function()
                        -- Line: 30
                        -- upvalues: u7_2 (upval), u7 (upval), computeTimestamp (upval), a1 (upval)
                        -- upvalues: scheduleUpdate (upval)
                        if u7_2 then
                            return
                        end

                        u7(computeTimestamp(a1))
                        scheduleUpdate()
                    end
                )
            end

            task.delay(
                30,
                function()
                    -- Line: 30
                    -- upvalues: u7_2 (ref), u7 (upval), computeTimestamp (upval), a1 (upval), scheduleUpdate (val)
                    if u7_2 then
                        return
                    end

                    u7(computeTimestamp(a1))
                    scheduleUpdate()
                end
            )

            return function() -- Line: 41; upvalues: u7_2 (ref)
                u7_2 = true
            end
        end,
        v2
    )

    return v1
end