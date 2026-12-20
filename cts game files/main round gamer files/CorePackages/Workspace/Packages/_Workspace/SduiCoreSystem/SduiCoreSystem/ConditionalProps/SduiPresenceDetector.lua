-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.SduiCoreSystem.SduiCoreSystem.ConditionalProps.SduiPresenceDetector
-- Decompile time: 4.77 ms

local SduiCoreSystem = script:FindFirstAncestor("SduiCoreSystem")
local Parent = SduiCoreSystem.Parent
local React = require(Parent.React)
local Signals = require(Parent.Signals)

require(SduiCoreSystem.SduiBuilderTypes)
require(SduiCoreSystem.ConditionalProps.SduiConditionalPropTypes)

local checkPresenceConditions = require(SduiCoreSystem.ConditionalProps.checkPresenceConditions)

return React.memo(function(a1)
    -- Line: 17
    -- upvalues: React (val), checkPresenceConditions (val), Signals (val)
    -- types: a1: table
    local allConditionalProps = a1.allConditionalProps
    local setFailedPresencePropIndexes = a1.setFailedPresencePropIndexes
    local getInGameFriendsByGame = a1.sduiContext.dataStore.social.getInGameFriendsByGame
    local v1 = {getInGameFriendsByGame, allConditionalProps, setFailedPresencePropIndexes}

    React.useLayoutEffect(
        function()
            -- Line: 28
            -- upvalues: checkPresenceConditions (upval), allConditionalProps (val), setFailedPresencePropIndexes (val)
            -- upvalues: getInGameFriendsByGame (val), Signals (upval)
            local u0 = {}

            local function checkConditions(a1)
                -- Line: 31
                -- upvalues: checkPresenceConditions (upval), allConditionalProps (upval), u0 (ref)
                -- upvalues: setFailedPresencePropIndexes (upval)
                -- types: a1: table
                local v1 = checkPresenceConditions(allConditionalProps, a1)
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
                    setFailedPresencePropIndexes(v1)
                end
            end

            checkConditions(getInGameFriendsByGame(false))

            return (Signals.createEffect(function(a1)
                -- Line: 58
                -- upvalues: checkConditions (val), getInGameFriendsByGame (upval)
                checkConditions(getInGameFriendsByGame(a1))
            end))
        end,
        v1
    )

    return nil
end)