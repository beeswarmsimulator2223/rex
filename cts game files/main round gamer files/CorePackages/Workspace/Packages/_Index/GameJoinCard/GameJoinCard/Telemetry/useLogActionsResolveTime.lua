-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.GameJoinCard.GameJoinCard.Telemetry.useLogActionsResolveTime
-- Decompile time: 2.19 ms

local Parent = script:FindFirstAncestor("GameJoinCard").Parent
local React = require(Parent.React)
local DataHydration = require(Parent.DataHydration)
local FFlagJoinabilityCTARefactor = require(Parent.SharedFlags).FFlagJoinabilityCTARefactor
local DataStatus = DataHydration.DataStatus
local GameJoinCardTelemetry = require(script.Parent.GameJoinCardTelemetry)

return function(a1, a2, a3)
    -- Line: 20
    -- upvalues: React (val), FFlagJoinabilityCTARefactor (val), DataStatus (val), GameJoinCardTelemetry (val)
    -- types: a1: string?, a2: boolean, a3: string
    local u6 = React.useRef(nil)
    local u10 = React.useRef(false)
    local v1 = {a1, a2, a3}

    React.useEffect(
        function()
            -- Line: 24
            -- upvalues: FFlagJoinabilityCTARefactor (upval), a2 (val), u6 (val), u10 (val), a1 (val)
            -- upvalues: DataStatus (upval), GameJoinCardTelemetry (upval), a3 (val)
            if FFlagJoinabilityCTARefactor and a2 then
                if a1 == DataStatus.NotReady then
                    if u6.current == nil or u10.current then
                        u6.current = tick()
                        u10.current = false
                    end

                    return
                end

                if not u10.current and u6.current ~= nil then
                    if a1 ~= DataStatus.Ready and a1 ~= DataStatus.Failed then
                        return
                    end

                    u10.current = true
                    GameJoinCardTelemetry.logActionsResolved((tick() - u6.current) * 1000, a1, a3)

                    return
                end

                return
            end

            u6.current = nil
            u10.current = false
        end,
        v1
    )
end