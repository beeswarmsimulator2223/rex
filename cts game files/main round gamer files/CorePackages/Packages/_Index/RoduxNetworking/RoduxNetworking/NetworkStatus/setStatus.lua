-- Script path: game:GetService("CorePackages").Packages._Index.RoduxNetworking.RoduxNetworking.NetworkStatus.setStatus
-- Decompile time: 3.74 ms

local EnumNetworkStatus = require(script.Parent.EnumNetworkStatus)
local buildActionName = require(script.Parent.buildActionName)
local Promise = require(script.Parent.Promise)

return function(a1) -- Line: 5; upvalues: buildActionName (val), EnumNetworkStatus (val), Promise (val)
    local u7 = require(script.Parent.getStatus)(a1)

    local function actionCreator(a1_2, a2, a3) -- Line: 8; upvalues: buildActionName (upval), a1 (val)
        return {ids = a1_2, keymapper = a2, status = a3, type = buildActionName(a1)}
    end

    local function filter(a1, a2, a3) -- Line: 17; upvalues: u7 (val), EnumNetworkStatus (upval)
        local v1 = {}

        for i, v in ipairs(a2) do
            if (u7(a1, a3(v))) ~= EnumNetworkStatus.Fetching then
                table.insert(v1, v)
            end
        end

        return v1
    end

    return function(a1_2, a2, a3, a4)
        -- Line: 28
        -- upvalues: filter (val), a1 (val), Promise (upval), EnumNetworkStatus (upval), buildActionName (upval)
        local u10 = filter(a1_2:getState(), a2, a3)

        if a1.killRequestWithFilteredIds and #a2 > 0 and #u10 == 0 then
            return Promise.reject("Request with provided IDs already fetching.")
        end

        a1_2:dispatch({
            ids = u10,
            keymapper = a3,
            status = EnumNetworkStatus.Fetching,
            type = buildActionName(a1),
        })

        return (a4(a1_2, u10)):andThen(
            function(a1_3)
                -- Line: 38
                -- upvalues: a1_2 (val), u10 (val), a3 (val), EnumNetworkStatus (upval), buildActionName (upval)
                -- upvalues: a1 (upval)
                a1_2:dispatch({
                    ids = u10,
                    keymapper = a3,
                    status = EnumNetworkStatus.Done,
                    type = buildActionName(a1),
                })
                return a1_3
            end,
            function(a1_3)
                -- Line: 41
                -- upvalues: a1_2 (val), u10 (val), a3 (val), EnumNetworkStatus (upval), buildActionName (upval)
                -- upvalues: a1 (upval), Promise (upval)
                a1_2:dispatch({
                    ids = u10,
                    keymapper = a3,
                    status = EnumNetworkStatus.Failed,
                    type = buildActionName(a1),
                })
                return Promise.reject(a1_3)
            end
        )
    end
end