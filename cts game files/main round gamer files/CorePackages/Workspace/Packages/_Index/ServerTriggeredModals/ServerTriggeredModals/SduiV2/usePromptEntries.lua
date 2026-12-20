-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.ServerTriggeredModals.ServerTriggeredModals.SduiV2.usePromptEntries
-- Decompile time: 1.78 ms

local Parent = script:FindFirstAncestor("ServerTriggeredModals").Parent
local React = require(Parent.React)
local SignalsReact = require(Parent.SignalsReact)
local SduiSharedUtilities = require(Parent.SduiSharedUtilities)

require(script.Parent.PromptStyle)
require(script.Parent.Types.PromptEntry)

local getSduiApiStore = SduiSharedUtilities.getSduiApiStore

return function(a1, a2)
    -- Line: 20
    -- upvalues: SignalsReact (val), getSduiApiStore (val), React (val)
    -- types: a1: string
    local u10 = SignalsReact.useSignalState(getSduiApiStore().getData(a1).data)
    return React.useMemo(
        function() -- Line: 23; upvalues: u10 (val), a2 (val)
            local category
            local v1 = {}

            if not u10 then
                return v1
            end

            local v2 = nil
            local v3 = nil

            for i, j in u10, v2, v3 do
                category = j.category

                if a2 == nil or category == a2 then
                    table.insert(
                        v1,
                        {
                            identifier = j.identifier,
                            robloxComponentType = j.robloxComponentType,
                            title = j.title,
                            promptStyle = category,
                            config = j.config,
                        }
                    )
                end
            end

            return v1
        end,
        {u10, a2}
    )
end