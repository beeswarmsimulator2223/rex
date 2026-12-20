-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.InterventionShared.InterventionShared.Hooks.useTimeoutInfoBinding
-- Decompile time: 3.18 ms

local InterventionShared = script:FindFirstAncestor("InterventionShared")
local Parent = InterventionShared.Parent
local RunService = game:GetService("RunService")
local React = require(Parent.React)
local useBinding = React.useBinding
local useEffect = React.useEffect
local determineChatTimeoutInfo = require(InterventionShared.Utils.determineChatTimeoutInfo)

return function(a1, a2)
    -- Line: 24
    -- upvalues: useBinding (val), useEffect (val), determineChatTimeoutInfo (val), RunService (val)
    -- types: a1: string?, a2: number?
    local v1, u5 = useBinding("")
    local v2, u9 = useBinding("")
    local u13 = if not a1 then nil else if a1 == "" then nil else DateTime.fromIsoDate(a1)
    local v3 = {u13, a2}

    useEffect(
        function() -- Line: 30; upvalues: determineChatTimeoutInfo (upval), u13 (val), a2 (val), u5 (val), u9 (val)
            local v1, v2
            _, v1, v2 = determineChatTimeoutInfo(u13, a2)

            u5(v1)
            u9(v2)
        end,
        v3
    )

    v3 = {u13}
    useEffect(
        function()
            -- Line: 36
            -- upvalues: u13 (val), RunService (upval), determineChatTimeoutInfo (upval), a2 (val), u5 (val), u9 (val)
            local u0 = nil

            if u13 == nil then
                return
            end

            local v1 = DateTime.now()

            if u13.UnixTimestamp - v1.UnixTimestamp <= 0 then
                return
            end

            local u9_2 = 0
            u0 = RunService.Heartbeat:Connect(function()
                -- Line: 52
                -- upvalues: u9_2 (ref), determineChatTimeoutInfo (upval), u13 (upval), a2 (upval), u5 (upval)
                -- upvalues: u9 (upval), u0 (ref)
                local v1 = os.clock()

                if v1 - u9_2 < 1 then
                    return
                end

                u9_2 = v1
                local v2, v3, v4 = determineChatTimeoutInfo(u13, a2)

                u5(v3)
                u9(v4)

                if v2 <= 0 and u0 then
                    u0:Disconnect()
                end
            end)

            return function() -- Line: 72; upvalues: u0 (ref)
                if u0 then
                    u0:Disconnect()
                end
            end
        end,
        v3
    )

    return {heading = v1, description = v2}
end