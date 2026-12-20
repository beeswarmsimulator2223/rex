-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.BuildExperience.BuildExperience.Components.Chat.useTurnNamedStepViewModel
-- Decompile time: 2.09 ms

local BuildExperience = script:FindFirstAncestor("BuildExperience")
local Parent = BuildExperience.Parent
local React = require(Parent.React)

require(BuildExperience.Chat.chatTypes)

local useStepRows = require(script.Parent.useStepRows)
local useStepRows_2 = useStepRows.useStepRows

return function(a1) -- Line: 19; upvalues: useStepRows_2 (val), useStepRows (val), React (val); types: a1: table
    local key = a1.segment.key
    local onNamedStep = a1.onNamedStep
    local v1 = useStepRows.getNamedStep(key, (useStepRows_2(a1.segment)))
    local key_2 = if v1 == nil then nil else v1.key
    local title = if v1 == nil then nil else v1.title
    local isRunning = if v1 == nil then nil else v1.isRunning
    local isFailed = if v1 == nil then nil else v1.isFailed
    local v2 = {onNamedStep, key, key_2, title, isRunning, isFailed}

    React.useLayoutEffect(
        function()
            -- Line: 28
            -- upvalues: key_2 (val), title (val), isRunning (val), onNamedStep (val), key (val), isFailed (val)
            if key_2 ~= nil and title ~= nil and isRunning ~= nil then
                onNamedStep(
                    key,
                    {
                        segmentKey = key,
                        key = key_2,
                        title = title,
                        isRunning = isRunning,
                        isFailed = isFailed,
                    }
                )
            end

            return function() -- Line: 35; upvalues: onNamedStep (upval), key (upval)
                onNamedStep(key, nil)
            end
        end,
        v2
    )
end