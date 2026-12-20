-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.HelpPage.HelpPage.Components.HelpPageInteractionLogger
-- Decompile time: 1.79 ms

local Parent_2 = script.Parent.Parent
local Parent = Parent_2.Parent
local React = require(Parent.React)
local RobloxAppHooks = require(Parent.RobloxAppHooks)

require(Parent_2.Enums.InputTypesEnum)

local HelpPageTelemetry = require(Parent_2.Telemetry.HelpPageTelemetry)
local useAbilities = require(Parent_2.Hooks.useAbilities)

return function(a1)
    -- Line: 13
    -- upvalues: RobloxAppHooks (val), useAbilities (val), React (val), HelpPageTelemetry (val)
    -- types: a1: table
    local u3 = RobloxAppHooks.useDeviceOrientation()
    local v1 = useAbilities()
    local u19 = 0
    local u22 = 0

    if v1 ~= nil then
        for i, j in v1 do
            u19 = u19 + 1

            if j.disabled == true then
                u22 = u22 + 1
            end
        end
    end

    local useEffect = React.useEffect
    local v2 = {u3, a1.lastInputType, u19, u22}

    useEffect(
        function() -- Line: 26; upvalues: u3 (val), a1 (val), u19 (ref), u22 (ref), HelpPageTelemetry (upval)
            local v1 = {
                orientation = u3,
                last_input_type = a1.lastInputType,
                abilities_shown = u19,
                abilities_unavailable_count = u22,
            }
            HelpPageTelemetry.default:logHelpPageInteraction("Help_Interaction", v1)
        end,
        v2
    )

    return nil
end