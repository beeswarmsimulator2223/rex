-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.BuildExperience.BuildExperience.Components.Chat.useTurnWorkTelemetry
-- Decompile time: 1.90 ms

local BuildExperience = script:FindFirstAncestor("BuildExperience")
local Parent = BuildExperience.Parent
local React = require(Parent.React)
local chatOpenTelemetry = require(Parent.DataHydration.CreatorAgentChat).chatOpenTelemetry
local createTurnWorkTelemetry = require(BuildExperience.Telemetry.createTurnWorkTelemetry)

require(BuildExperience.Telemetry.sendBuildExperienceEvent)

return function(a1, a2, a3, a4)
    -- Line: 14
    -- upvalues: React (val), chatOpenTelemetry (val), createTurnWorkTelemetry (val)
    -- types: a1: boolean, a2: boolean
    local u7 = React.useRef(a3)
    u7.current = a3
    local u12 = React.useMemo(
        function() -- Line: 23; upvalues: chatOpenTelemetry (upval), u7 (val), createTurnWorkTelemetry (upval)
            local u5 = chatOpenTelemetry.getChatOpenIdForUniverse(u7.current.universeId)
            return createTurnWorkTelemetry(function() -- Line: 27; upvalues: u7 (upval), u5 (val)
                local current = u7.current

                if current.chatOpenId == nil and u5 ~= nil then
                    local v1 = table.clone(current)
                    v1.chatOpenId = u5

                    return v1
                end

                return current
            end)
        end,
        {}
    )
    local v1 = {u12, a2}

    React.useEffect(
        function() -- Line: 38; upvalues: a2 (val), u12 (val)
            if a2 then
                u12.start()
            end

            return nil
        end,
        v1
    )

    v1 = {u12, a1}
    React.useLayoutEffect(
        function() -- Line: 47; upvalues: a1 (val), u12 (val)
            if a1 then
                u12.markTurnDone()
            end

            return nil
        end,
        v1
    )

    v1 = {u12, a1, a4}
    React.useEffect(
        function() -- Line: 54; upvalues: a1 (val), u12 (val), a4 (val)
            if a1 then
                u12.finish(a4 or "completed")
            end

            return nil
        end,
        v1
    )

    v1 = {u12}
    React.useEffect(
        function() -- Line: 61; upvalues: u12 (val)
            return function() -- Line: 62; upvalues: u12 (upval)
                u12.finish("left")
            end
        end,
        v1
    )

    return u12
end