-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.CoreScriptsPlayerFeedback.CoreScriptsPlayerFeedback.Components.PlayerFeedbackPrompts
-- Decompile time: 25.97 ms

local CoreScriptsPlayerFeedback = script:FindFirstAncestor("CoreScriptsPlayerFeedback")
local Parent = CoreScriptsPlayerFeedback.Parent
local React = require(Parent.React)
local Cryo = require(Parent.Cryo)
local FocusNavigationUtils = require(Parent.FocusNavigationUtils)
local FocusRoot = FocusNavigationUtils.FocusRoot
local FocusNavigableSurfaceIdentifierEnum = FocusNavigationUtils.FocusNavigableSurfaceIdentifierEnum
local PromptConnections = require(script.Parent.PromptConnections)
local PlayerFeedbackPrompt = require(CoreScriptsPlayerFeedback.Components.PlayerFeedbackPrompt)
local PlayerSupportPrompt = require(CoreScriptsPlayerFeedback.Components.PlayerSupportPrompt)
local UnavailablePrompt = require(CoreScriptsPlayerFeedback.Components.UnavailablePrompt)
local PlayerSupportUnavailablePrompt = require(CoreScriptsPlayerFeedback.Components.PlayerSupportUnavailablePrompt)
local PlayerSupportToast = require(CoreScriptsPlayerFeedback.Components.PlayerSupportToast)
local GetFFlagEnablePlayerSupportPrompt = require(CoreScriptsPlayerFeedback.Flags.GetFFlagEnablePlayerSupportPrompt)
local FFlagPlayerSupportPromptEventIngest = require(CoreScriptsPlayerFeedback.Flags.FFlagPlayerSupportPromptEventIngest)
local FFlagPlayerSupportAlwaysShareUserId = require(CoreScriptsPlayerFeedback.Flags.FFlagPlayerSupportAlwaysShareUserId)
local FFlagPlayerSupportAllowCreatorReply = require(CoreScriptsPlayerFeedback.Flags.FFlagPlayerSupportAllowCreatorReply)
local PlayerSupportPromptTelemetry = require(CoreScriptsPlayerFeedback.Telemetry.PlayerSupportPromptTelemetry)
local constants = require(CoreScriptsPlayerFeedback.constants)
local useLocalization = require(Parent.Localization).Hooks.useLocalization
local u71 = GetFFlagEnablePlayerSupportPrompt()
local u72 = {TICKET_CREATION_SUBMITTED = "ToastSubmitted", TICKET_CREATION_FAILED = "ToastFailed"}
local u73 = {TICKET_CREATION_TEXT_FILTER_ERROR = true, TICKET_CREATION_GIBBERISH_ERROR = true}
local u75 = {UserIdAlwaysShared = false, RepliesTurnedOffBySystem = false}
local u76 = FFlagPlayerSupportAlwaysShareUserId or FFlagPlayerSupportAllowCreatorReply

local function toSupportPromptOptions(a1) -- Line: 77
    if type(a1) ~= "table" then
        return nil
    end

    return {
        UserIdAlwaysShared = a1.UserIdAlwaysShared == true,
        RepliesTurnedOffBySystem = a1.RepliesTurnedOffBySystem == true,
    }
end

local u80 = React.memo(function(a1)
    -- Line: 94
    -- upvalues: React (val), Cryo (val), UnavailablePrompt (val), PlayerFeedbackPrompt (val), PromptConnections (val)
    -- upvalues: FocusRoot (val), FocusNavigableSurfaceIdentifierEnum (val)
    -- types: a1: table
    local v1, u6 = React.useState({promptQueue = {}})
    local promptData = v1.promptData
    local promptType = v1.promptType
    local v2 = React.useCallback(
        function() -- Line: 104; upvalues: u6 (val), Cryo (upval)
            u6(function(a1) -- Line: 105; upvalues: Cryo (upval)
                local promptQueue = a1.promptQueue or {}

                if Cryo.isEmpty(promptQueue) then
                    return {promptData = {}, promptQueue = {}}
                end

                local v1 = promptQueue[1]

                return {
                    promptType = v1.promptType,
                    promptData = v1.promptData,
                    promptQueue = Cryo.List.removeIndex(promptQueue, 1),
                }
            end)
        end,
        {}
    )
    local v3 = React.useCallback(
        function() -- Line: 123; upvalues: u6 (val), Cryo (upval)
            u6(function(a1) -- Line: 124; upvalues: Cryo (upval)
                if a1.promptType == nil then
                    return {promptType = "PromptFeedback", promptData = {}, promptQueue = {}}
                end

                local promptQueue = a1.promptQueue or {}

                return {
                    promptType = a1.promptType,
                    promptData = a1.promptData,
                    promptQueue = Cryo.List.join(
                        promptQueue,
                        {{promptType = "PromptFeedback", promptData = {}}}
                    ),
                }
            end)
        end,
        {}
    )
    local v4 = React.useCallback(
        function(a1) -- Line: 146; upvalues: u6 (val), Cryo (upval); types: a1: string
            u6(function(a1_2) -- Line: 147; upvalues: Cryo (upval), a1 (val)
                if a1_2.promptType == nil then
                    return {promptType = "PromptUnavailable", promptData = {reason = a1}, promptQueue = {}}
                end

                local promptQueue = a1_2.promptQueue or {}

                return {
                    promptType = a1_2.promptType,
                    promptData = a1_2.promptData,
                    promptQueue = Cryo.List.join(
                        promptQueue,
                        {{promptType = "PromptUnavailable", promptData = {reason = a1}}}
                    ),
                }
            end)
        end,
        {}
    )
    local v5 = nil

    if promptType then
        if promptType == "PromptUnavailable" then
            v5 = React.createElement(
                UnavailablePrompt,
                {
                    enableInputDelayed = a1.enableInputDelayed,
                    reason = if not promptData then nil else promptData.reason,
                    closePrompt = v2,
                }
            )
        elseif promptType ~= "PromptFeedback" then
            error(string.format("Unexpected prompt type: %s!", (tostring(promptType))))
        else
            v5 = React.createElement(
                PlayerFeedbackPrompt,
                {
                    enableInputDelayed = a1.enableInputDelayed,
                    promptData = promptData,
                    closePrompt = v2,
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
                {openFeedbackPrompt = v3, openUnavailablePrompt = v4, closePrompt = v2}
            ),
            FocusNavigationCoreScriptsWrapper = if not v5 then
                v5
            else
                React.createElement(
                    FocusRoot,
                    {
                        isIsolated = true,
                        isAutoFocusRoot = true,
                        surfaceIdentifier = FocusNavigableSurfaceIdentifierEnum.CentralOverlay,
                    },
                    {Prompt = v5}
                ),
        }
    )
end)
local u83 = React.memo(function(a1)
    -- Line: 209
    -- upvalues: useLocalization (val), React (val), FFlagPlayerSupportAllowCreatorReply (val), u76 (val), u75 (val)
    -- upvalues: FFlagPlayerSupportAlwaysShareUserId (val), Cryo (val), FFlagPlayerSupportPromptEventIngest (val)
    -- upvalues: PlayerSupportPromptTelemetry (val), constants (val), u72 (val), UnavailablePrompt (val)
    -- upvalues: PlayerSupportUnavailablePrompt (val), u73 (val), PlayerSupportPrompt (val), PlayerFeedbackPrompt (val)
    -- upvalues: PromptConnections (val), FocusRoot (val), FocusNavigableSurfaceIdentifierEnum (val)
    -- upvalues: PlayerSupportToast (val)
    -- types: a1: table
    local v1, v2
    local u3 = useLocalization({
        ToastSubmitted = "CoreScripts.FeedbackPrompt.PlayerSupportPrompt.Toast.Submitted",
        ToastFailed = "CoreScripts.FeedbackPrompt.PlayerSupportPrompt.Toast.Failed",
    })
    local v3, u9 = React.useState({promptQueue = {}})
    local v4, u14 = React.useState(nil)
    local u18, u19 = React.useState("")
    local u23, u24 = React.useState("")
    local u28, u29 = React.useState(false)
    local v5 = nil
    local u39 = nil

    if FFlagPlayerSupportAllowCreatorReply then
        local v6
        v1, v6 = React.useState(true)
        v5 = v1
        u39 = v6
    end

    v1 = nil
    local u49 = nil

    if u76 then
        local v7
        v7, v2 = React.useState(u75)
        v1 = v7
        u49 = v2
    end

    local UserIdAlwaysShared = FFlagPlayerSupportAlwaysShareUserId

    if UserIdAlwaysShared then
        UserIdAlwaysShared = v1.UserIdAlwaysShared
    end

    v2 = FFlagPlayerSupportAllowCreatorReply and not v1.RepliesTurnedOffBySystem
    local promptData = v3.promptData
    local promptType = v3.promptType
    local u83 = React.useCallback(
        function()
            -- Line: 242
            -- upvalues: u19 (val), u24 (val), u29 (val), FFlagPlayerSupportAllowCreatorReply (upval), u39 (ref)
            u19("")
            u24("")
            u29(false)

            if FFlagPlayerSupportAllowCreatorReply then
                u39(true)
            end
        end,
        {}
    )
    local v8 = React.useCallback(
        function() -- Line: 251; upvalues: u14 (val)
            u14(nil)
        end,
        {}
    )
    local v9 = React.useCallback(
        function() -- Line: 255; upvalues: u9 (val), Cryo (upval)
            u9(function(a1) -- Line: 256; upvalues: Cryo (upval)
                local promptQueue = a1.promptQueue or {}

                if Cryo.isEmpty(promptQueue) then
                    return {promptData = {}, promptQueue = {}}
                end

                local v1 = promptQueue[1]

                return {
                    promptType = v1.promptType,
                    promptData = v1.promptData,
                    promptQueue = Cryo.List.removeIndex(promptQueue, 1),
                }
            end)
        end,
        {}
    )
    local v10 = React.useCallback(
        function() -- Line: 274; upvalues: u9 (val), Cryo (upval)
            u9(function(a1) -- Line: 275; upvalues: Cryo (upval)
                if a1.promptType == nil then
                    return {promptType = "PromptFeedback", promptData = {}, promptQueue = {}}
                end

                local promptQueue = a1.promptQueue or {}

                return {
                    promptType = a1.promptType,
                    promptData = a1.promptData,
                    promptQueue = Cryo.List.join(
                        promptQueue,
                        {{promptType = "PromptFeedback", promptData = {}}}
                    ),
                }
            end)
        end,
        {}
    )
    local v11 = React.useCallback(
        function(a1) -- Line: 297; upvalues: u76 (upval), u49 (ref), u9 (val), Cryo (upval)
            local v1

            if not u76 then
                v1 = nil
            elseif type(a1) == "table" then
                v1 = {UserIdAlwaysShared = a1.UserIdAlwaysShared == true}
                v1.RepliesTurnedOffBySystem = a1.RepliesTurnedOffBySystem == true
            else
                v1 = nil
            end

            if v1 then
                u49(v1)
            end

            u9(function(a1) -- Line: 303; upvalues: Cryo (upval)
                if a1.promptType == nil then
                    return {promptType = "PromptPlayerSupport", promptData = {}, promptQueue = {}}
                end

                local promptQueue = a1.promptQueue or {}

                return {
                    promptType = a1.promptType,
                    promptData = a1.promptData,
                    promptQueue = Cryo.List.join(
                        promptQueue,
                        {{promptType = "PromptPlayerSupport", promptData = {}}}
                    ),
                }
            end)
        end,
        {}
    )
    local v12 = React.useCallback(
        function(a1) -- Line: 325; upvalues: u9 (val), Cryo (upval); types: a1: string
            u9(function(a1_2) -- Line: 326; upvalues: Cryo (upval), a1 (val)
                if a1_2.promptType == nil then
                    return {promptType = "PromptUnavailable", promptData = {reason = a1}, promptQueue = {}}
                end

                local promptQueue = a1_2.promptQueue or {}

                return {
                    promptType = a1_2.promptType,
                    promptData = a1_2.promptData,
                    promptQueue = Cryo.List.join(
                        promptQueue,
                        {{promptType = "PromptUnavailable", promptData = {reason = a1}}}
                    ),
                }
            end)
        end,
        {}
    )
    local v13 = if not FFlagPlayerSupportPromptEventIngest then
        {u3, u83}
    else
        {u3, u83, u23, u28, u18, UserIdAlwaysShared}
    local v14 = React.useCallback(
        function(a1)
            -- Line: 351
            -- upvalues: FFlagPlayerSupportPromptEventIngest (upval), PlayerSupportPromptTelemetry (upval), u23 (val)
            -- upvalues: UserIdAlwaysShared (val), constants (upval), u28 (val), u18 (val), u72 (upval), u83 (val)
            -- upvalues: u14 (val), u3 (val), u9 (val), Cryo (upval)
            -- types: a1: string
            if FFlagPlayerSupportPromptEventIngest then
                local v1
                local logTicketResult = PlayerSupportPromptTelemetry.logTicketResult
                local v2 = {category = u23}

                if not UserIdAlwaysShared then
                    v1 = true

                    if constants.PLAYER_SUPPORT_CATEGORIES_REQUIRING_USER_ID[u23] ~= true then
                        v1 = u28
                    end
                else
                    v1 = true
                end

                v2.shareUserId = v1
                v2.descriptionLength = #u18

                logTicketResult(a1, v2)
            end

            local v3 = u72[a1]

            if not v3 then
                u9(function(a1_2) -- Line: 368; upvalues: Cryo (upval), a1 (val)
                    if a1_2.promptType == nil then
                        return {
                            promptType = "PromptPlayerSupportUnavailable",
                            promptData = {reason = a1},
                            promptQueue = {},
                        }
                    end

                    local promptQueue = a1_2.promptQueue or {}

                    return {
                        promptType = a1_2.promptType,
                        promptData = a1_2.promptData,
                        promptQueue = Cryo.List.join(
                            promptQueue,
                            {
                                {
                                    promptType = "PromptPlayerSupportUnavailable",
                                    promptData = {reason = a1},
                                },
                            }
                        ),
                    }
                end)
                return
            end

            u83()
            u14(u3[v3])
        end,
        v13
    )
    local v15 = nil

    if promptType then
        if promptType == "PromptUnavailable" then
            v15 = React.createElement(
                UnavailablePrompt,
                {
                    enableInputDelayed = a1.enableInputDelayed,
                    reason = if not promptData then nil else promptData.reason,
                    closePrompt = v9,
                }
            )
        elseif promptType == "PromptPlayerSupportUnavailable" then
            local reason_2 = if not promptData then nil else promptData.reason
            v15 = React.createElement(
                PlayerSupportUnavailablePrompt,
                {
                    enableInputDelayed = a1.enableInputDelayed,
                    reason = reason_2,
                    closePrompt = v9,
                    openPlayerSupportPrompt = if not u73[reason_2] then nil else v11,
                }
            )
        elseif promptType == "PromptPlayerSupport" then
            v15 = React.createElement(
                PlayerSupportPrompt,
                {
                    enableInputDelayed = a1.enableInputDelayed,
                    promptData = promptData,
                    closePrompt = v9,
                    description = u18,
                    setDescription = u19,
                    category = u23,
                    setCategory = u24,
                    shareUserId = u28,
                    setShareUserId = u29,
                    userIdAlwaysShared = UserIdAlwaysShared,
                    allowCreatorReply = if not v2 then nil else v5,
                    setAllowCreatorReply = if not v2 then nil else u39,
                    onFormAbandoned = u83,
                }
            )
        elseif promptType ~= "PromptFeedback" then
            error(string.format("Unexpected prompt type: %s!", (tostring(promptType))))
        else
            v15 = React.createElement(
                PlayerFeedbackPrompt,
                {
                    enableInputDelayed = a1.enableInputDelayed,
                    promptData = promptData,
                    closePrompt = v9,
                }
            )
        end
    end

    return (React.createElement(
        React.Fragment,
        {},
        {
            PromptConnections = React.createElement(
                PromptConnections,
                {
                    openFeedbackPrompt = v10,
                    openPlayerSupportPrompt = v11,
                    openUnavailablePrompt = v12,
                    openPlayerSupportUnavailablePrompt = v14,
                    closePrompt = v9,
                }
            ),
            FocusNavigationCoreScriptsWrapper = if not v15 then
                v15
            else
                React.createElement(
                    FocusRoot,
                    {
                        isIsolated = true,
                        isAutoFocusRoot = true,
                        surfaceIdentifier = FocusNavigableSurfaceIdentifierEnum.CentralOverlay,
                    },
                    {Prompt = v15}
                ),
            Toast = if not v4 then
                nil
            else
                React.createElement(
                    PlayerSupportToast,
                    {text = v4, onDismiss = v8}
                ),
        }
    ))
end)

return (React.memo(function(a1)
    -- Line: 474
    -- upvalues: u71 (val), React (val), u83 (val), u80 (val)
    -- types: a1: table
    if u71 then
        return React.createElement(u83, a1)
    end

    return React.createElement(u80, a1)
end))