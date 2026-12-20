-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.Moments.Moments.Hooks.useIsTopMomentsShell
-- Decompile time: 2.42 ms

local Moments = script:FindFirstAncestor("Moments")
local Parent = Moments.Parent
local React = require(Parent.React)
local SignalsReact = require(Parent.SignalsReact)
local GetMomentsShellStackStore = require(Moments.Stores.GetMomentsShellStackStore)

return function(a1)
    -- Line: 19
    -- upvalues: GetMomentsShellStackStore (val), React (val), SignalsReact (val)
    -- types: a1: function
    local u3 = GetMomentsShellStackStore(false)
    local v1, u8 = React.useState(nil)
    local v2 = {u3, a1}

    React.useLayoutEffect(
        function() -- Line: 22; upvalues: u3 (val), a1 (val), u8 (val)
            if u3.getTopShellId(false) ~= nil then
                a1("pushed")
            end

            local u9, u10 = u3.pushShell()
            u8(u9)

            return function() -- Line: 28; upvalues: u3 (upval), u9 (val), a1 (upval), u10 (val)
                if (u3.getTopShellId(false)) == u9 then
                    a1("popped")
                end

                u10()
            end
        end,
        v2
    )

    local v3 = SignalsReact.useSignalState(u3.getTopShellId)
    local v4 = false

    if v1 ~= nil then
        v4 = v1 == v3
    end

    return v4
end