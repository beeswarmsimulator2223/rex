-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.UserList.UserList.Cta.mapClientActionsToRowCta
-- Decompile time: 3.45 ms

local UserList = script:FindFirstAncestor("UserList")
require(UserList.Common.Types)

local ClientCtaRegistry = require(script.Parent.ClientCtaRegistry)

return function(a1, a2, a3, a4, a5)
    -- Line: 9
    -- upvalues: ClientCtaRegistry (val)
    -- types: a2: string, a3: boolean, a5: number?
    local clientActions = if not a4 then nil else a4.clientActions

    if clientActions and not a3 then
        local v1
        local v2 = nil
        local v3 = nil
        local v4, v5 = a1, a4

        for i, j in clientActions, v2, v3 do
            v1 = ClientCtaRegistry[j]

            if not v1 or not v1.handlerKey then
                u26 = nil
            else
                local u26 = v4[v1.handlerKey]
            end

            if v1 and u26 then
                return {
                    primaryCta = {
                        type = v1.buttonType,
                        onActivated = function() -- Line: 28; upvalues: u26 (val), a2 (val), a5 (val)
                            u26(a2, a5)
                        end,
                        variant = v1.variant,
                        minWidth = if not v5 then nil else v5.primaryCtaMinWidth,
                        maxWidth = if not v5 then nil else v5.primaryCtaMaxWidth,
                    },
                }
            end
        end

        return nil
    end

    return nil
end