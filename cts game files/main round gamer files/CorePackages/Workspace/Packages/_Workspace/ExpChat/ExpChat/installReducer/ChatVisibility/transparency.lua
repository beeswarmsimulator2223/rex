-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.ExpChat.ExpChat.installReducer.ChatVisibility.transparency
-- Decompile time: 4.22 ms

local ExpChat = script:FindFirstAncestor("ExpChat")
local Parent = ExpChat.Parent
local ExpChatShared = require(Parent.ExpChatShared)
local Rodux = require(Parent.Rodux)
local Dictionary = require(Parent.llama).Dictionary
local Actions = ExpChat.Actions
local ChatInputBarConfigurationEnabled = require(Actions.ChatInputBarConfigurationEnabled)
local ChatTopBarButtonActivated = require(Actions.ChatTopBarButtonActivated)
local SetCoreGuiEnabledChanged = require(Actions.SetCoreGuiEnabledChanged)
local ClientAppLoaded = ExpChatShared.Actions.ClientAppLoaded
local UserInteraction = require(ExpChat.Actions.UserInteraction)
local IncomingMessageReceived = require(Actions.IncomingMessageReceived)
local u35 = {
    textDurationUntilFadeout = 30,
    backgroundDurationUntilFadeout = 3.5,
    lastGeneralActivityTimestamp = 0,
    lastMessageActivityTimestamp = 0,
    isTextBoxFocused = false,
}

local function reset(a1) -- Line: 31; upvalues: Dictionary (val), u35 (val)
    local v1 = os.clock()
    return Dictionary.join(
        u35,
        {
            isTextBoxFocused = a1.isTextBoxFocused,
            lastGeneralActivityTimestamp = v1,
            lastMessageActivityTimestamp = v1,
        }
    )
end

local function resetTextOnly(a1) -- Line: 41; upvalues: Dictionary (val)
    return Dictionary.join(
        a1,
        {
            isTextBoxFocused = a1.isTextBoxFocused,
            lastMessageActivityTimestamp = os.clock(),
        }
    )
end

local createReducer = Rodux.createReducer
local v1 = {}

v1[ChatInputBarConfigurationEnabled.name] = function(a1, a2) -- Line: 51; upvalues: reset (val); types: a1: table
    if a2.enabled then
        return reset(a1)
    end

    return a1
end

v1[ChatTopBarButtonActivated.name] = function(a1, a2) -- Line: 59; upvalues: reset (val); types: a1: table
    if a2.isVisible then
        return reset(a1)
    end

    return a1
end

v1[SetCoreGuiEnabledChanged.name] = function(a1, a2) -- Line: 67; upvalues: reset (val); types: a1: table
    if a2.enabled then
        return reset(a1)
    end

    return a1
end

v1[ClientAppLoaded.name] = function(a1, a2) -- Line: 75; upvalues: reset (val); types: a1: table
    return reset(a1)
end

v1[UserInteraction.name] = function(a1, a2)
    -- Line: 79
    -- upvalues: Dictionary (val), u35 (val), reset (val)
    -- types: a1: table
    local v1

    if a2.interaction == "focus" then
        local join = Dictionary.join
        v1 = os.clock()

        return join(
            Dictionary.join(
                u35,
                {
                    isTextBoxFocused = a1.isTextBoxFocused,
                    lastGeneralActivityTimestamp = v1,
                    lastMessageActivityTimestamp = v1,
                }
            ),
            {isTextBoxFocused = true}
        )
    end

    if a2.interaction ~= "unfocus" then
        return reset(a1)
    end

    local join_3 = Dictionary.join
    v1 = os.clock()

    return join_3(
        Dictionary.join(
            u35,
            {
                isTextBoxFocused = a1.isTextBoxFocused,
                lastGeneralActivityTimestamp = v1,
                lastMessageActivityTimestamp = v1,
            }
        ),
        {isTextBoxFocused = false}
    )
end

v1[IncomingMessageReceived.name] = function(a1, a2) -- Line: 93; upvalues: resetTextOnly (val); types: a1: table
    return resetTextOnly(a1)
end

return createReducer(u35, v1)