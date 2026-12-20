-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.SduiCoreSystem.SduiCoreSystem.ConditionalProps.SduiResponsiveDetector
-- Decompile time: 4.65 ms

local SduiCoreSystem = script:FindFirstAncestor("SduiCoreSystem")
local Parent = SduiCoreSystem.Parent
local React = require(Parent.React)
local Signals = require(Parent.Signals)
local GetDisplayStore = (require(Parent.Display)).GetDisplayStore
local GetInputModeStore = (require(Parent.Responsive)).GetInputModeStore

require(SduiCoreSystem.SduiBuilderTypes)
require(SduiCoreSystem.ConditionalProps.SduiConditionalPropTypes)

local checkResponsiveConditions = (require(SduiCoreSystem.SduiResponsiveHelpers)).checkResponsiveConditions

return React.memo(function(a1)
    -- Line: 21
    -- upvalues: GetDisplayStore (val), GetInputModeStore (val), React (val), checkResponsiveConditions (val)
    -- upvalues: Signals (val)
    -- types: a1: table
    local allConditionalProps = a1.allConditionalProps
    local setFailedResponsivePropIndexes = a1.setFailedResponsivePropIndexes
    local sduiContext = a1.sduiContext
    local getViewportSize = GetDisplayStore(false).getViewportSize
    local getLastInputType = GetInputModeStore(false).getLastInputType
    local getPreferredInputType = GetInputModeStore(false).getPreferredInputType
    local getIsSpatial = GetDisplayStore(false).getIsSpatial
    local v1 = {
        getViewportSize,
        getLastInputType,
        getPreferredInputType,
        getIsSpatial,
        allConditionalProps,
        setFailedResponsivePropIndexes,
        sduiContext,
    }

    React.useLayoutEffect(
        function()
            -- Line: 35
            -- upvalues: checkResponsiveConditions (upval), allConditionalProps (val), sduiContext (val)
            -- upvalues: setFailedResponsivePropIndexes (val), getViewportSize (val), getLastInputType (val)
            -- upvalues: getPreferredInputType (val), getIsSpatial (val), Signals (upval)
            local u0 = {}

            local function checkConditions(a1, a2, a3, a4)
                -- Line: 38
                -- upvalues: checkResponsiveConditions (upval), allConditionalProps (upval), sduiContext (upval)
                -- upvalues: u0 (ref), setFailedResponsivePropIndexes (upval)
                -- types: a1: userdata, a2: string, a3: string, a4: boolean
                local v1 = checkResponsiveConditions(allConditionalProps, a1, a2, a3, a4, sduiContext)
                local v2 = nil

                for i, j in v1 do
                    if not not u0[i] ~= not not j then
                        v2 = true
                        break
                    end
                end

                if not v2 then
                    for k, n in u0 do
                        if not not v1[k] ~= not not n then
                            v2 = true
                            break
                        end
                    end
                end

                if v2 then
                    u0 = v1
                    setFailedResponsivePropIndexes(v1)
                end
            end

            checkConditions(getViewportSize(false), getLastInputType(false), getPreferredInputType(false), getIsSpatial(false))

            return (Signals.createEffect(function(a1)
                -- Line: 77
                -- upvalues: checkConditions (val), getViewportSize (upval), getLastInputType (upval)
                -- upvalues: getPreferredInputType (upval), getIsSpatial (upval)
                checkConditions(getViewportSize(a1), getLastInputType(a1), getPreferredInputType(a1), getIsSpatial(a1))
            end))
        end,
        v1
    )

    return nil
end)