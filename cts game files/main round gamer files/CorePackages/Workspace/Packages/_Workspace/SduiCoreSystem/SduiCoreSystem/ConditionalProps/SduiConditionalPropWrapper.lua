-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.SduiCoreSystem.SduiCoreSystem.ConditionalProps.SduiConditionalPropWrapper
-- Decompile time: 13.09 ms

local SduiCoreSystem = script:FindFirstAncestor("SduiCoreSystem")
local Parent = SduiCoreSystem.Parent
local Cryo = require(Parent.Cryo)
local React = require(Parent.React)
local GetInputModeStore = (require(Parent.Responsive)).GetInputModeStore
local compareSduiProps = require(SduiCoreSystem.compareSduiProps)

require(SduiCoreSystem.SduiBuilderTypes)
require(SduiCoreSystem.SduiConfigTypes)

local SduiResponsiveDetector = require(SduiCoreSystem.ConditionalProps.SduiResponsiveDetector)
local SduiPresenceDetector = require(SduiCoreSystem.ConditionalProps.SduiPresenceDetector)
local GetDisplayStore = (require(Parent.Display)).GetDisplayStore
local UniversalAppPolicy = require(Parent.UniversalAppPolicy)
local FFlagSduiConditionalPropsAppPolicyCondition = require(Parent.SharedFlags).FFlagSduiConditionalPropsAppPolicyCondition
local checkAppPolicyCondition = require(SduiCoreSystem.ConditionalProps.checkAppPolicyCondition)
local checkPresenceConditions = require(SduiCoreSystem.ConditionalProps.checkPresenceConditions)
local checkResponsiveConditions = require(SduiCoreSystem.SduiResponsiveHelpers).checkResponsiveConditions
local SduiConditionalPropTypes = require(SduiCoreSystem.ConditionalProps.SduiConditionalPropTypes)
local SduiConditionKey = SduiConditionalPropTypes.SduiConditionKey
local SduiResponsiveKey = SduiConditionalPropTypes.SduiResponsiveKey
local u62 = {}

return React.memo(
    function(a1)
        -- Line: 51
        -- upvalues: React (val), SduiConditionKey (val), SduiResponsiveKey (val), GetDisplayStore (val)
        -- upvalues: GetInputModeStore (val), checkResponsiveConditions (val), u62 (val), checkPresenceConditions (val)
        -- upvalues: FFlagSduiConditionalPropsAppPolicyCondition (val), checkAppPolicyCondition (val)
        -- upvalues: UniversalAppPolicy (val), Cryo (val), SduiPresenceDetector (val), SduiResponsiveDetector (val)
        -- types: a1: table
        local sduiContext = a1.sduiContext
        sduiContext.dependencies.instrumentation:startTimerFlow("SduiConditionalPropWrapper")

        local conditionalProps = a1.componentConfig.conditionalProps
        local dataStore = sduiContext.dataStore
        local v1 = {conditionalProps}
        local u16 = React.useMemo(
            function()
                -- Line: 60
                -- upvalues: conditionalProps (val), SduiConditionKey (upval), SduiResponsiveKey (upval)
                local v1 = {}

                if not conditionalProps then
                    return v1
                end

                assert(conditionalProps, "conditionalProps must exist")

                local v2 = nil
                local v3 = nil

                for i, j in conditionalProps, v2, v3 do
                    if j.conditions then
                        for k, n in j.conditions do
                            if k == SduiConditionKey.friendInGame then
                                v1.hasPresenceProp = true
                            elseif SduiResponsiveKey[k] == nil then
                                v1.hasCustomProp = true
                            else
                                v1.hasResponsiveProp = true
                            end
                        end
                    end
                end

                return v1
            end,
            v1
        )
        local u20, u21 = React.useState(nil)
        local u26 = React.useCallback(
            function(a1, a2) -- Line: 86; upvalues: u21 (val); types: a1: string
                u21(function(a1_2) -- Line: 87; upvalues: a2 (val), a1 (val)
                    if a1_2 == nil and a2 == nil then
                        return a1_2
                    end

                    if a1_2 == nil then
                        return {[a1] = a2}
                    end

                    if a1_2[a1] == a2 then
                        return a1_2
                    end

                    local v1 = table.clone(a1_2)
                    v1[a1] = a2

                    return v1
                end)
            end,
            {}
        )
        local u30, u31 = React.useState(function()
            -- Line: 104
            -- upvalues: u16 (val), GetDisplayStore (upval), GetInputModeStore (upval)
            -- upvalues: checkResponsiveConditions (upval), conditionalProps (val), sduiContext (val), u62 (upval)
            if u16.hasResponsiveProp then
                return checkResponsiveConditions(conditionalProps, (GetDisplayStore(false)).getViewportSize(false), (GetInputModeStore(false)).getLastInputType(false), (GetInputModeStore(false)).getPreferredInputType(false), (GetDisplayStore(false)).getIsSpatial(false), sduiContext)
            end

            return u62
        end)
        local u35, u36 = React.useState(function()
            -- Line: 124
            -- upvalues: u16 (val), checkPresenceConditions (upval), conditionalProps (val), dataStore (val)
            -- upvalues: u62 (upval)
            if u16.hasPresenceProp then
                return checkPresenceConditions(conditionalProps, dataStore.social.getInGameFriendsByGame(false))
            end

            return u62
        end)
        local v2 = {u30, u35, u20}
        local u44 = React.useCallback(
            function(a1, a2)
                -- Line: 133
                -- upvalues: u30 (val), u35 (val), FFlagSduiConditionalPropsAppPolicyCondition (upval)
                -- upvalues: SduiConditionKey (upval), checkAppPolicyCondition (upval), UniversalAppPolicy (upval)
                -- upvalues: SduiResponsiveKey (upval), u20 (val)
                -- types: a1: number
                if not u30[a1] and not u35[a1] then
                    if a2.conditions then
                        local v1
                        local v2 = if not FFlagSduiConditionalPropsAppPolicyCondition then
                            nil
                        else
                            a2.conditions[SduiConditionKey.appPolicy]

                        if v2 ~= nil
                            and not checkAppPolicyCondition(UniversalAppPolicy.getAppFeaturePolicies(), v2) then
                            return false
                        end

                        local v3 = nil
                        local v4 = nil

                        for i, j in a2.conditions, v3, v4 do
                            if SduiResponsiveKey[i] == nil and i ~= SduiConditionKey.friendInGame then
                                if FFlagSduiConditionalPropsAppPolicyCondition and v2 ~= nil then
                                    if i == SduiConditionKey.appPolicy then
                                        continue
                                    end

                                    if u20 and u20[i] == j then
                                        continue
                                    end

                                    return false
                                end

                                if not u20 then
                                    v1 = false
                                else
                                    v1 = true

                                    if u20[i] ~= j then
                                        v1 = false
                                    end
                                end

                                return v1
                            end
                        end
                    end

                    return true
                end

                return false
            end,
            v2
        )
        local v3 = {u44, conditionalProps, u26}
        local u52 = React.useMemo(
            function() -- Line: 166; upvalues: u26 (val), conditionalProps (val), u44 (val), Cryo (upval)
                local v1 = {setCustomConditionState = u26}

                if conditionalProps then
                    for i, j in conditionalProps do
                        if j.propOverrides and u44(i, j) then
                            v1 = Cryo.Dictionary.join(v1, j.propOverrides)
                        end
                    end
                end

                return v1
            end,
            v3
        )
        local v4 = {conditionalProps, sduiContext, u16}
        v2 = React.useMemo(
            function()
                -- Line: 186
                -- upvalues: conditionalProps (val), u16 (val), React (upval), SduiPresenceDetector (upval), u36 (val)
                -- upvalues: sduiContext (val), SduiResponsiveDetector (upval), u31 (val)
                if not conditionalProps then
                    return {}
                end

                assert(conditionalProps, "conditionalProps must exist")

                local v1 = {}

                if u16.hasPresenceProp then
                    v1.PresenceDetector = React.createElement(
                        SduiPresenceDetector,
                        {
                            setFailedPresencePropIndexes = u36,
                            sduiContext = sduiContext,
                            allConditionalProps = conditionalProps,
                        }
                    )
                end

                if u16.hasResponsiveProp then
                    v1.ResponsiveDetector = React.createElement(
                        SduiResponsiveDetector,
                        {
                            setFailedResponsivePropIndexes = u31,
                            sduiContext = sduiContext,
                            allConditionalProps = conditionalProps,
                        }
                    )
                end

                return v1
            end,
            v4
        )
        local useMemo_4 = React.useMemo
        local v5 = {a1.wrappedComponent, u52, a1}
        v2.WrappedComponent = useMemo_4(
            function() -- Line: 220; upvalues: React (upval), a1 (val), Cryo (upval), u52 (val)
                return React.createElement(
                    a1.wrappedComponent,
                    Cryo.Dictionary.join(
                        a1,
                        {conditionalProps = u52}
                    )
                )
            end,
            v5
        )

        sduiContext.dependencies.instrumentation:stopTimerFlow("SduiConditionalPropWrapper", sduiContext)

        return React.createElement(React.Fragment, nil, v2)
    end,
    compareSduiProps
)