-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.ExpChat.ExpChat.PresetChat.PresetCooldownProvider
-- Decompile time: 3.42 ms

local ExpChat = script:FindFirstAncestor("ExpChat")
local Parent = ExpChat.Parent
local React = require(Parent.React)
local SignalsReact = require(Parent.SignalsReact)
local GetPresetChatStore = require(ExpChat.Stores.GetPresetChatStore)
local PresetCooldownContext = require(script.Parent.PresetCooldownContext)

return function(a1)
    -- Line: 13
    -- upvalues: GetPresetChatStore (val), SignalsReact (val), React (val), PresetCooldownContext (val)
    -- types: a1: table
    local u3 = GetPresetChatStore(false)
    local u7 = SignalsReact.useSignalState(u3.getPresetCooldownEndsAt)
    local u12 = false

    if u7 ~= nil then
        u12 = os.clock() < u7
    end

    local useEffect = React.useEffect
    local v1 = {u7, u3.setPresetCooldownEndsAt, u3.getPresetCooldownEndsAt}

    useEffect(
        function() -- Line: 18; upvalues: u7 (val), u3 (val)
            if u7 == nil then
                return
            end

            local v1 = u7 - os.clock()

            if v1 <= 0 then
                u3.setPresetCooldownEndsAt(nil)
                return
            end

            local u10 = false
            task.delay(
                v1,
                function() -- Line: 28; upvalues: u10 (ref), u3 (upval), u7 (upval)
                    if u10 then
                        return
                    end

                    if (u3.getPresetCooldownEndsAt(false)) == u7 then
                        u3.setPresetCooldownEndsAt(nil)
                    end
                end
            )

            return function() -- Line: 36; upvalues: u10 (ref)
                u10 = true
            end
        end,
        v1
    )

    return React.createElement(
        PresetCooldownContext.Provider,
        {
            value = React.useMemo(
                function() -- Line: 41; upvalues: u7 (val), u12 (val)
                    return {endsAt = u7, isCooldownActive = u12}
                end,
                {u7, u12}
            ),
        },
        a1.children
    )
end