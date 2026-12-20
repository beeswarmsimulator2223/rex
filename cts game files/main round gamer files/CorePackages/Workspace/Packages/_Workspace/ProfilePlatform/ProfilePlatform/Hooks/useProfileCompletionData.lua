-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.ProfilePlatform.ProfilePlatform.Hooks.useProfileCompletionData
-- Decompile time: 9.52 ms

local ProfilePlatform = script:FindFirstAncestor("ProfilePlatform")
local Parent = ProfilePlatform.Parent
local React = require(Parent.React)
local SignalsReact = require(Parent.SignalsReact)
local SduiSharedUtilities = require(Parent.SduiSharedUtilities)

require(Parent.SduiCoreSystem)

local Enums = require(ProfilePlatform.Common.Enums)
local createProfileCompletionPromptsConfig = require(Parent.ProfilePlatformCommon).Utils.createProfileCompletionPromptsConfig
local ServerTriggeredModals = require(Parent.ServerTriggeredModals)
local getSduiApiStore = SduiSharedUtilities.getSduiApiStore
local fetchPrompts = ServerTriggeredModals.fetchPrompts

return function()
    -- Line: 26
    -- upvalues: React (val), createProfileCompletionPromptsConfig (val), fetchPrompts (val), getSduiApiStore (val)
    -- upvalues: Enums (val), SignalsReact (val)
    local u4 = React.useMemo(
        function() -- Line: 27; upvalues: createProfileCompletionPromptsConfig (upval)
            return createProfileCompletionPromptsConfig()
        end,
        {}
    )
    local v1 = {u4}

    React.useEffect(
        function() -- Line: 31; upvalues: fetchPrompts (upval), u4 (val)
            fetchPrompts(u4, true)
        end,
        v1
    )

    local v2 = React.useCallback(
        function() -- Line: 35; upvalues: fetchPrompts (upval), createProfileCompletionPromptsConfig (upval)
            fetchPrompts(createProfileCompletionPromptsConfig(), true)
        end,
        {}
    )

    return SignalsReact.useSignalState(
        (React.useCallback(
            function(a1) -- Line: 39; upvalues: getSduiApiStore (upval), Enums (upval)
                local v1
                local v2 = getSduiApiStore().getData(Enums.Components.ProfileCompletion).data(a1)

                if not v2 then
                    return nil
                end

                local config = nil
                local v3 = 0
                local v4 = nil
                local v5 = nil

                for i, j in v2, v4, v5 do
                    if j and j.config then
                        v1 = j.dataUpdatedTimestamp or 0

                        if not config or v3 < v1 then
                            config = j.config
                            v3 = v1
                        end
                    end
                end

                return config
            end,
            {}
        ))
    ), v2
end