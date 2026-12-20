-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.ChatUIPrimitives.ChatUIPrimitives.Translation.useTranslateToggle
-- Decompile time: 1.40 ms

local ChatUIPrimitives = script:FindFirstAncestor("ChatUIPrimitives")
local Parent = ChatUIPrimitives.Parent
local React = require(Parent.React)
local SignalsReact = require(Parent.SignalsReact)

require(ChatUIPrimitives.Types)

local useStableSignal = require(ChatUIPrimitives.Hooks.useStableSignal)
local shouldOfferTranslation = require(ChatUIPrimitives.Translation.shouldOfferTranslation)

return function(a1, a2, a3)
    -- Line: 34
    -- upvalues: useStableSignal (val), React (val), SignalsReact (val), shouldOfferTranslation (val)
    -- types: a2: string?, a3: boolean
    local u5, u6 = useStableSignal(true)
    local v1 = {a2, u6}

    React.useEffect(
        function() -- Line: 44; upvalues: u6 (val)
            u6(true)
        end,
        v1
    )

    local v2 = SignalsReact.useSignalState(u5)
    local v3 = {a1, a3}
    local v4 = {u5, u6}

    return {
        isOffered = React.useMemo(
            function() -- Line: 50; upvalues: a1 (val), shouldOfferTranslation (upval), a3 (val)
                local v1 = false

                if a1 ~= nil then
                    v1 = shouldOfferTranslation(a1, a3)
                end

                return v1
            end,
            v3
        ),
        shouldShowTranslation = v2,
        onToggle = React.useCallback(
            function() -- Line: 54; upvalues: u6 (val), u5 (val)
                u6(not u5())
            end,
            v4
        ),
    }
end