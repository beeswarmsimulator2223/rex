-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.CurrencyTransfers.CurrencyTransfers.Hooks.useUpdatedRobuxBalance
-- Decompile time: 2.78 ms

local CurrencyTransfers = script:FindFirstAncestor("CurrencyTransfers")
local Parent = CurrencyTransfers.Parent
local React = require(Parent.React)
local SignalsReact = require(Parent.SignalsReact)
local Promise = require(Parent.Promise)
local getBalanceRequest = require(CurrencyTransfers.NetworkRequests.getBalanceRequest)

require(CurrencyTransfers.Hooks.useTransferStore)

return function(a1) -- Line: 19; upvalues: React (val), getBalanceRequest (val), Promise (val), SignalsReact (val)
    local setRobuxBalanceAmount = a1.setRobuxBalanceAmount
    local setBalanceReceivedFromApi = a1.setBalanceReceivedFromApi
    local v1 = {setRobuxBalanceAmount, setBalanceReceivedFromApi}

    React.useEffect(
        function()
            -- Line: 27
            -- upvalues: getBalanceRequest (upval), a1 (val), setRobuxBalanceAmount (val)
            -- upvalues: setBalanceReceivedFromApi (val), Promise (upval)
            local u0 = false
            ;((getBalanceRequest(nil, a1.getNetworkImpl())):andThen(function(a1_2)
                -- Line: 31
                -- upvalues: u0 (ref), setRobuxBalanceAmount (upval), setBalanceReceivedFromApi (upval), Promise (upval)
                -- upvalues: getBalanceRequest (upval), a1 (upval)
                if u0 then
                    return
                end

                setRobuxBalanceAmount(a1_2)
                setBalanceReceivedFromApi(true)

                ;((Promise.delay(0.5)):andThen(function()
                    -- Line: 39
                    -- upvalues: u0 (upval), getBalanceRequest (upval), a1 (upval), setRobuxBalanceAmount (upval)
                    if u0 then
                        return
                    end

                    return ((getBalanceRequest(nil, a1.getNetworkImpl())):andThen(function(a1)
                        -- Line: 44
                        -- upvalues: u0 (upval), setRobuxBalanceAmount (upval)
                        if u0 then
                            return
                        end

                        setRobuxBalanceAmount(a1)
                    end)):catch(function() -- Line: 50
                    end)
                end)):catch(function() -- Line: 52
                end)
            end)):catch(function() -- Line: 54
            end)

            return function() -- Line: 56; upvalues: u0 (ref)
                u0 = true
            end
        end,
        v1
    )

    return SignalsReact.useSignalState(a1.getRobuxBalanceAmount) or 0
end