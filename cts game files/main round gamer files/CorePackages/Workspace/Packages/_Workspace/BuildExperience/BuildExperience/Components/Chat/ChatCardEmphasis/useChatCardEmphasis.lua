-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.BuildExperience.BuildExperience.Components.Chat.ChatCardEmphasis.useChatCardEmphasis
-- Decompile time: 2.16 ms

local Parent = script:FindFirstAncestor("BuildExperience").Parent
local React = require(Parent.React)
local Signals = require(Parent.Signals)
local SignalsReact = require(Parent.SignalsReact)
local ChatCardEmphasisContext = require(script.Parent.ChatCardEmphasisContext)
local ChatCardEmphasisPositionContext = require(script.Parent.ChatCardEmphasisPositionContext)

return function(a1, a2)
    -- Line: 13
    -- upvalues: React (val), ChatCardEmphasisContext (val), ChatCardEmphasisPositionContext (val), Signals (val)
    -- upvalues: SignalsReact (val)
    -- types: a1: number?, a2: number?
    local u5 = React.useContext(ChatCardEmphasisContext)
    local u10 = React.useMemo(
        function() -- Line: 15
            return {}
        end,
        {}
    )
    local u14 = React.useContext(ChatCardEmphasisPositionContext)
    local v1 = {u5, u10, a1, a2, u14}

    React.useLayoutEffect(
        function() -- Line: 22; upvalues: u5 (val), a1 (val), u10 (val), a2 (val), u14 (val)
            if u5 ~= nil and a1 ~= nil then
                local v1 = a2 or 0
                u5.register(u10, a1, v1, u14)

                return function() -- Line: 27; upvalues: u5 (upval), u10 (upval)
                    u5.unregister(u10)
                end
            end

            return nil
        end,
        v1
    )

    v1 = {u5, u10}
    local v2 = SignalsReact.useSignalState(
        (React.useMemo(
            function() -- Line: 32; upvalues: Signals (upval), u5 (val), u10 (val)
                return Signals.createComputed(function(a1) -- Line: 33; upvalues: u5 (upval), u10 (upval)
                    local v1 = false

                    if u5 ~= nil then
                        v1 = (u5.getEmphasizedKey(a1)) == u10
                    end

                    return v1
                end)
            end,
            v1
        ))
    )

    if u5 == nil then
        return nil
    end

    return v2
end