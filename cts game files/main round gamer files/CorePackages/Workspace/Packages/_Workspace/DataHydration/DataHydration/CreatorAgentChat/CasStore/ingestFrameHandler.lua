-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.DataHydration.DataHydration.CreatorAgentChat.CasStore.ingestFrameHandler
-- Decompile time: 3.14 ms

local AcpProtocol = require(script.Parent.Parent.Acp.AcpProtocol)
require(script.Parent.Parent.createTurnHandle)
require(script.Parent.Parent.types)

return {
    ingestFrame = function(a1, a2, a3) -- Line: 22; upvalues: AcpProtocol (val); types: a1: table
        local v1, v2, v3, v4
        local v5 = a2

        if v5 then
            v5 = true

            if a2.kind ~= "notification" then
                v5 = a2.kind == "response"
            end
        end

        assert(v5, "ingestFrame requires an IncomingFrame")

        if a2.kind ~= "notification" then
            local id = a2.response.id

            if id == nil then
                warn("[CAS] dropped response frame with no id")
                return
            end

            local v6 = tostring(id)
            v4 = a1.getActiveTurnByRequestId(v6)

            if v4 == nil then
                a1.logger:debug((("[CAS] no active handle for response id=%*"):format(v6)))
                return
            end

            v2, v3, v1 = a2, a3, a1
            v5 = v4

            if v5 == nil then
                return
            end

            v5.dispatchFrame(v2, v3)

            if v5.isDone() then
                v1.onTurnDone(v5)
            end

            return
        end

        local params = a2.notification.params and a2.notification.params.sessionId

        if typeof(params) == "string" and params ~= "" then
            if a2.notification.method == AcpProtocol.Notifications.SessionUpdate then
                local params_2 = a2.notification.params and a2.notification.params.update
                local sequenceNumber = if a3 == nil then nil else a3.sequenceNumber

                if params_2 ~= nil and typeof(sequenceNumber) == "number" then
                    local v7 = a1.getSessionByCasSessionId(params)

                    if v7 == nil then
                        local params_3 = a2.notification.params
                            and a2.notification.params.universeId

                        if typeof(params_3) == "number" then
                            v7 = a1.getSessionForProject(params_3, nil, params)
                        end
                    end

                    if v7 ~= nil then
                        v7.ingestRealtimeUpdate(params_2, sequenceNumber)
                    end
                end
            end

            v4 = a1.getActiveTurnBySession(params)

            if v4 == nil then
                return
            end

            v2, v3, v1 = a2, a3, a1
            v5 = v4

            if v5 == nil then
                return
            end

            v5.dispatchFrame(v2, v3)

            if v5.isDone() then
                v1.onTurnDone(v5)
            end

            return
        end

        warn(("[CAS] dropped notification without sessionId: %s"):format(a2.notification.method))
    end,
}