-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.SduiSharedUtilities.SduiSharedUtilities.hooks.useInputData
-- Decompile time: 1.60 ms

local SduiSharedUtilities = script:FindFirstAncestor("SduiSharedUtilities")
local Parent = SduiSharedUtilities.Parent
local React = require(Parent.React)
local SignalsReact = require(Parent.SignalsReact)
local getSduiApiStore = require(SduiSharedUtilities.getSduiApiStore)

return function(a1, a2)
    -- Line: 9
    -- upvalues: React (val), getSduiApiStore (val), SignalsReact (val)
    -- types: a1: string, a2: string?
    return SignalsReact.useSignalState(
        (React.useCallback(
            function(a1_2) -- Line: 10; upvalues: getSduiApiStore (upval), a1 (val), a2 (val)
                local v1 = getSduiApiStore()
                v1.getData(a1).status(a1_2)

                local getInputData = v1.getInputData

                if not getInputData then
                    return nil
                end

                if a2 then
                    local v2 = getInputData(a1, a2, a1_2)

                    if v2 ~= nil then
                        return v2
                    end
                end

                return getInputData(a1, nil, a1_2)
            end,
            {a1, a2}
        ))
    )
end