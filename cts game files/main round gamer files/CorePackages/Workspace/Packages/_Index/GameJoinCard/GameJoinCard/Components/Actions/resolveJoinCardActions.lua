-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.GameJoinCard.GameJoinCard.Components.Actions.resolveJoinCardActions
-- Decompile time: 2.56 ms

local Parent = script:FindFirstAncestor("GameJoinCard").Parent
local Foundation = require(Parent.Foundation)

require(Parent.DataHydration)

local ButtonVariant = Foundation.Enums.ButtonVariant
require(script.Parent.Types)

local actionFactories = require(script.Parent.actionFactories)

return function(a1, a2) -- Line: 13; upvalues: actionFactories (val), ButtonVariant (val)
    local v1 = {}

    if a1 ~= nil and a1.actions ~= nil then
        local v2, v3, variant
        local v4 = false
        local v5 = nil
        local v6 = nil

        for i, j in a1.actions, v5, v6 do
            v3 = actionFactories[j.type]

            if v3 ~= nil then
                v2 = v3(a2)

                if v2 ~= nil then
                    if v2.render == nil then
                        if not v4 then
                            variant = v2.variant or ButtonVariant.Emphasis
                            v2.variant = variant
                        elseif v2.variant ~= ButtonVariant.Utility then
                            v2.variant = ButtonVariant.Standard
                        end

                        v4 = true
                    end

                    table.insert(v1, v2)
                end
            end
        end

        return v1
    end

    return v1
end