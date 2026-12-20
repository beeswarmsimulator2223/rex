-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AppChat.AppChat.Hooks.useExternalChatUserEligibility
-- Decompile time: 2.99 ms

local AppChat = script:FindFirstAncestor("AppChat")
local Parent = AppChat.Parent
local React = require(Parent.React)
local Signals = require(Parent.Signals)
local SignalsReact = require(Parent.SignalsReact)
local createCurrentTimeSignal = require(Parent.SignalsUtils).createCurrentTimeSignal
local getUserSendEligibilityStatus = require(AppChat.Utils.getUserSendEligibilityStatus)

local function areResultsEqual(a1, a2) -- Line: 23; types: a1: table, a2: table
    local v1 = false

    if a1.isEligible == a2.isEligible then
        v1 = a1.isLoading == a2.isLoading
    end

    return v1
end

return function(a1)
    -- Line: 27
    -- upvalues: React (val), createCurrentTimeSignal (val), Signals (val), getUserSendEligibilityStatus (val)
    -- upvalues: areResultsEqual (val), SignalsReact (val)
    -- types: a1: table
    local u5 = React.useMemo(
        function() -- Line: 28; upvalues: createCurrentTimeSignal (upval)
            return createCurrentTimeSignal(1)
        end,
        {}
    )
    return SignalsReact.useSignalState(
        (React.useMemo(
            function()
                -- Line: 32
                -- upvalues: Signals (upval), a1 (val), getUserSendEligibilityStatus (upval), u5 (val)
                -- upvalues: areResultsEqual (upval)
                return Signals.createComputed(
                    function(a1_2) -- Line: 33; upvalues: a1 (upval), getUserSendEligibilityStatus (upval), u5 (upval)
                        if not a1.isActive then
                            return {isEligible = false, isLoading = true}
                        end

                        local v1 = getUserSendEligibilityStatus({isAvailable = true, currentTimestamp = u5(a1_2), scope = a1_2})

                        return {isEligible = v1 == "eligible", isLoading = v1 == "loading"}
                    end,
                    areResultsEqual
                )
            end,
            {u5, a1.isActive}
        ))
    )
end