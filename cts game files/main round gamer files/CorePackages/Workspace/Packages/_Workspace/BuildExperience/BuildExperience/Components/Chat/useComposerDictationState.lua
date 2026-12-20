-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.BuildExperience.BuildExperience.Components.Chat.useComposerDictationState
-- Decompile time: 2.35 ms

local Parent = (script:FindFirstAncestor("BuildExperience")).Parent
local React = require(Parent.React)
local createComposerDictationTelemetry = require(script.Parent.createComposerDictationTelemetry)
local dictationDraftState = require(script.Parent.dictationDraftState)

return function(a1, a2, a3)
    -- Line: 20
    -- upvalues: React (val), createComposerDictationTelemetry (val), dictationDraftState (val)
    -- types: a2: function?
    local v1, u7 = React.useState(false)
    local v2, u12 = React.useState(nil)
    local v3 = React.useCallback(
        function(a1) -- Line: 28; upvalues: u7 (val); types: a1: boolean
            u7(a1)
        end,
        {}
    )
    local v4 = React.useCallback(
        function(a1) -- Line: 31; upvalues: u12 (val); types: a1: string?
            u12(a1)
        end,
        {}
    )
    local u26 = React.useRef(a2)
    u26.current = a2
    local v5 = {a1, a3}

    return {
        isBusy = v1,
        notice = v2,
        onBusyChanged = v3,
        onNoticeChanged = v4,
        telemetry = React.useMemo(
            function()
                -- Line: 39
                -- upvalues: createComposerDictationTelemetry (upval), a1 (val), a3 (val), dictationDraftState (upval)
                -- upvalues: u26 (val)
                return createComposerDictationTelemetry({
                    surface = a1,
                    draft = if a3 == nil then nil else dictationDraftState.get(a3),
                    getGranularity = function() -- Line: 43; upvalues: u26 (upval)
                        local current = u26.current

                        if current ~= nil then
                            return (current())
                        end

                        return {}
                    end,
                })
            end,
            v5
        ),
    }
end