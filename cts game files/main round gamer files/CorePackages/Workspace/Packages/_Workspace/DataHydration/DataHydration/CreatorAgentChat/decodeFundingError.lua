-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.DataHydration.DataHydration.CreatorAgentChat.decodeFundingError
-- Decompile time: 4.28 ms

require(script.Parent.Types.model)

local AcpProtocol = require(script.Parent.Acp.AcpProtocol)

local function isAmount(a1) -- Line: 6
    local v1 = false

    if typeof(a1) == "number" then
        v1 = false

        if a1 >= 0 then
            v1 = a1 <= 9007199254740991
        end
    end

    return v1
end

return function(a1) -- Line: 10; upvalues: AcpProtocol (val)
    if typeof(a1) == "table" and a1.code == AcpProtocol.ErrorCodes.OutOfCredits then
        local message = a1.message

        if message == "FreeTrialExhausted" then
            return message, nil
        end

        if message ~= "InsufficientRobuxBalance" and message ~= "DailyLimitReached" then
            return nil, nil
        end

        local data = a1.data

        if typeof(data) == "table" then
            if data.model ~= "default" and data.model ~= "advanced" then
                return message, nil
            end

            local requiredRobux = data.requiredRobux
            local v1 = false

            if typeof(requiredRobux) == "number" then
                v1 = false

                if requiredRobux >= 0 then
                    v1 = requiredRobux <= 9007199254740991
                end
            end

            if v1 then
                local availableRobux = data.availableRobux
                v1 = false

                if typeof(availableRobux) == "number" then
                    v1 = false

                    if availableRobux >= 0 then
                        v1 = availableRobux <= 9007199254740991
                    end
                end

                if v1 then
                    return message,
                        {
                            model = data.model,
                            requiredRobux = data.requiredRobux,
                            availableRobux = data.availableRobux,
                        }
                end
            end
        end

        return message, nil
    end

    return nil, nil
end