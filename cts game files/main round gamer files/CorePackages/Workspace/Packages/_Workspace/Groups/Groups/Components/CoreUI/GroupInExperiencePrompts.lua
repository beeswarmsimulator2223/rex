-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.Groups.Groups.Components.CoreUI.GroupInExperiencePrompts
-- Decompile time: 5.47 ms

local Parent_2 = script.Parent.Parent.Parent
local Parent = Parent_2.Parent
local React = require(Parent.React)
local Cryo = require(Parent.Cryo)
local useState = React.useState
local PromptConnections = require(Parent_2.Components.CoreUI.PromptConnections)
local GroupJoinPrompt = require(Parent_2.Components.CoreUI.GroupJoinPrompt)
local FocusNavigationUtils = require(Parent.FocusNavigationUtils)
local FocusRoot = FocusNavigationUtils.FocusRoot
local FocusNavigableSurfaceIdentifierEnum = FocusNavigationUtils.FocusNavigableSurfaceIdentifierEnum

require(Parent_2.Common.Types)

local u32 = {PromptJoinGroup = GroupJoinPrompt}

return function(a1)
    -- Line: 54
    -- upvalues: useState (val), React (val), Cryo (val), u32 (val), PromptConnections (val), FocusRoot (val)
    -- upvalues: FocusNavigableSurfaceIdentifierEnum (val)
    -- types: a1: table
    local u4, u5 = useState({promptQueue = {}})
    local promptData = u4.promptData
    local promptType = u4.promptType
    local data = u4.data
    local callbacks = u4.callbacks
    local v1 = {u4, u5}
    local v2 = React.useCallback(
        function() -- Line: 68; upvalues: Cryo (upval), u4 (val), u5 (val)
            if not Cryo.isEmpty(u4.promptQueue) then
                u5(
                    Cryo.Dictionary.join(
                        u4,
                        {
                            promptType = u4.promptQueue[1].promptType,
                            promptData = u4.promptQueue[1].promptData,
                            data = u4.promptQueue[1].data,
                            callbacks = u4.promptQueue[1].callbacks,
                            promptQueue = Cryo.List.removeIndex(u4.promptQueue, 1),
                        }
                    )
                )
                return
            end

            u5({promptQueue = {}})
        end,
        v1
    )
    local v3 = nil

    if promptType then
        v1 = u32[promptType]

        if not v1 then
            error((("Unexpected prompt type: %*!"):format(promptType)))
        else
            v3 = React.createElement(
                v1,
                {
                    enableInputDelayed = a1.enableInputDelayed,
                    groupId = if not promptData then nil else promptData.groupId,
                    data = data,
                    onJoin = if not callbacks then nil else callbacks.onJoin,
                    onClose = if not callbacks then nil else callbacks.onClose,
                }
            )
        end
    end

    return React.createElement(
        React.Fragment,
        {},
        {
            PromptConnections = React.createElement(
                PromptConnections,
                {
                    openGroupJoinPrompt = React.useCallback(
                        function(a1, a2, a3)
                            -- Line: 105
                            -- upvalues: u4 (val), u5 (val), Cryo (upval)
                            -- types: a1: number
                            if u4.promptType ~= nil then
                                u5(
                                    Cryo.Dictionary.join(
                                        u4,
                                        {
                                            promptQueue = Cryo.List.join(
                                                u4.promptQueue,
                                                {{promptType = "PromptJoinGroup", promptData = {groupId = a1}, data = a2, callbacks = a3}}
                                            ),
                                        }
                                    )
                                )
                                return
                            end

                            u5({
                                promptType = "PromptJoinGroup",
                                promptData = {groupId = a1},
                                data = a2,
                                callbacks = a3,
                                promptQueue = {},
                            })
                        end,
                        {u4, u5}
                    ),
                    closePrompt = v2,
                }
            ),
            FocusNavigationCoreScriptsWrapper = if not v3 then
                nil
            else
                React.createElement(
                    FocusRoot,
                    {
                        isIsolated = true,
                        isAutoFocusRoot = true,
                        surfaceIdentifier = FocusNavigableSurfaceIdentifierEnum.CentralOverlay,
                    },
                    {Prompt = v3}
                ),
        }
    )
end