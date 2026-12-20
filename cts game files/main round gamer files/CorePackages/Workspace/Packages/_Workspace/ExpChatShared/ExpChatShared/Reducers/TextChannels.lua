-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.ExpChatShared.ExpChatShared.Reducers.TextChannels
-- Decompile time: 19.86 ms

local ExpChatShared = script:FindFirstAncestor("ExpChatShared")
local Parent = ExpChatShared.Parent
local Rodux = require(Parent.Rodux)
local Dictionary = require(Parent.llama).Dictionary
local None = require(Parent.llama).None
local u26 = (require(ExpChatShared.Logger)):new("ExpChat/Reducers/" .. script.Name)
local GetFFlagTextChatEnableUniverseChatTabs = require(ExpChatShared.Flags.GetFFlagTextChatEnableUniverseChatTabs)
local FFlagExpChatFixBackspaceNilTargetChannel = require(ExpChatShared.Flags.FFlagExpChatFixBackspaceNilTargetChannel)
local Actions = ExpChatShared.Actions
local ChatInputBarActivatedTeamMode = require(Actions.ChatInputBarActivatedTeamMode)
local ChatInputBarActivatedWhisperMode = require(Actions.ChatInputBarActivatedWhisperMode)
local ChatInputBarResetTargetChannel = require(Actions.ChatInputBarResetTargetChannel)
local ClientAppLoaded = require(Actions.ClientAppLoaded)
local LocalTeamChanged = require(Actions.LocalTeamChanged)
local LocalTextChannelParticipantRemoved = require(Actions.LocalTextChannelParticipantRemoved)
local TargetTextChannelPropertyChanged = require(Actions.TargetTextChannelPropertyChanged)
local TextChatChannelSelected = require(Actions.TextChatChannelSelected)
local TextChannelCreated = require(Actions.TextChannelCreated)
local TextChannelRemoved = require(Actions.TextChannelRemoved)
local PlayerRemoved = require(Actions.PlayerRemoved)
local UniverseChatChannelSelected = require(Actions.UniverseChatChannelSelected)

local function getTeamTextChannelFromTeam(a1, a2) -- Line: 39; types: a1: table, a2: userdata
    local v1 = "RBXTeam" .. a2.TeamColor.Name

    for k, v in pairs(a1) do
        if k == v1 then
            return v
        end
    end

    return nil
end

local createReducer = Rodux.createReducer
local v1 = {}

v1[ClientAppLoaded.name] = function(a1, a2) -- Line: 51; upvalues: Dictionary (val), None (val); types: a1: table
    return Dictionary.join(
        a1,
        {currentTeam = if a2.team ~= nil then a2.team else None}
    )
end

v1[TextChannelCreated.name] = function(a1, a2) -- Line: 57; upvalues: u26 (val), Dictionary (val); types: a1: table
    u26:trace("TextChannelCreated: {}", a2.textChannel.Name)

    local join = Dictionary.join
    local v1 = {}
    local join_2 = Dictionary.join
    local allTextChannels = a1.allTextChannels
    local v2 = {}
    v2[a2.textChannel.Name] = a2.textChannel
    v1.allTextChannels = join_2(allTextChannels, v2)

    return join(a1, v1)
end

v1[TextChannelRemoved.name] = function(a1, a2) -- Line: 66; upvalues: Dictionary (val), None (val); types: a1: table
    local v1 = Dictionary.removeKey(a1.allTextChannels, a2.textChannel.Name)
    return Dictionary.join(
        a1,
        {
            allTextChannels = v1,
            targetTextChannel = if a2.textChannel ~= a1.targetTextChannel then
                a1.targetTextChannel
            else
                v1.RBXGeneral or None,
        }
    )
end

v1[LocalTextChannelParticipantRemoved.name] = function(a1, a2)
    -- Line: 78
    -- upvalues: Dictionary (val), None (val)
    -- types: a1: table
    return Dictionary.join(
        a1,
        {
            targetTextChannel = if a2.textChannel ~= a1.targetTextChannel then
                a1.targetTextChannel
            else
                a2.textChannel ~= a1.allTextChannels.RBXGeneral
                    and a1.allTextChannels.RBXGeneral
                    or None,
        }
    )
end

v1[TargetTextChannelPropertyChanged.name] = function(a1, a2)
    -- Line: 91
    -- upvalues: u26 (val), GetFFlagTextChatEnableUniverseChatTabs (val), Dictionary (val), None (val)
    -- types: a1: table
    u26:trace("TargetTextChannelPropertyChanged dispatched")

    if a2.textChannel == nil then
        return a1
    end

    if GetFFlagTextChatEnableUniverseChatTabs() then
        return Dictionary.join(
            a1,
            {
                targetTextChannel = a2.textChannel,
                selectedChannelName = a2.textChannel.Name,
            }
        )
    end

    return Dictionary.join(
        a1,
        {targetTextChannel = if a2.textChannel ~= nil then a2.textChannel else None}
    )
end

v1[TextChatChannelSelected.name] = function(a1, a2)
    -- Line: 114
    -- upvalues: u26 (val), Dictionary (val)
    -- types: a1: table
    u26:trace("TextChatChannelSelected dispatched: {}", a2.channelName)

    local v1 = a1.allTextChannels[a2.channelName]

    if v1 == nil then
        return a1
    end

    return Dictionary.join(
        a1,
        {targetTextChannel = v1, selectedChannelName = a2.channelName}
    )
end

v1[LocalTeamChanged.name] = function(a1, a2)
    -- Line: 128
    -- upvalues: u26 (val), Dictionary (val), None (val)
    -- types: a1: table
    local v1

    if not a2.team then
        u26:trace("LocalTeamChanged dispatched with no team")

        local targetTextChannel = a1.targetTextChannel
            and string.find(a1.targetTextChannel.Name, "^RBXTeam")

        if targetTextChannel then
            local join_3 = Dictionary.join
            v1 = {currentTeam = None}
            local RBXGeneral_2 = a1.allTextChannels.RBXGeneral or a1.targetTextChannel
            v1.targetTextChannel = RBXGeneral_2

            return join_3(a1, v1)
        end

        return Dictionary.join(
            a1,
            {currentTeam = None}
        )
    end

    u26:trace("LocalTeamChanged dispatched with team: {}", a2.team.Name)

    if a1.targetTextChannel and string.find(a1.targetTextChannel.Name, "^RBXTeam") then
        local v2
        local allTextChannels = a1.allTextChannels
        v1 = "RBXTeam" .. a2.team.TeamColor.Name

        for k, v in pairs(allTextChannels) do
            if k == v1 then
                v2 = v
                return Dictionary.join(
                    a1,
                    {
                        currentTeam = a2.team,
                        targetTextChannel = if v2 ~= nil then v2 else a1.allTextChannels.RBXGeneral,
                    }
                )
            end
        end

        v2 = nil

        return Dictionary.join(
            a1,
            {
                currentTeam = a2.team,
                targetTextChannel = if v2 ~= nil then v2 else a1.allTextChannels.RBXGeneral,
            }
        )
    end

    return Dictionary.join(
        a1,
        {currentTeam = a2.team}
    )
end

v1[ChatInputBarActivatedTeamMode.name] = function(a1, a2)
    -- Line: 158
    -- upvalues: u26 (val), Dictionary (val), None (val)
    -- types: a1: table
    local v1

    if a1.currentTeam == nil then
        u26:trace("ChatInputBarActivatedTeamMode but not on a team")
        return a1
    end

    assert(a1.currentTeam, "This should be unreachable")

    local allTextChannels = a1.allTextChannels
    local v2 = "RBXTeam" .. a1.currentTeam.TeamColor.Name

    for k, v in pairs(allTextChannels) do
        if k == v2 then
            v1 = v
            u26:trace("ChatInputBarActivatedTeamMode - set targetTextChannel to {}", v1 and v1.Name or "nil")

            if v1 == nil then
                return a1
            end

            return Dictionary.join(
                a1,
                {targetTextChannel = if v1 ~= nil then v1 else None}
            )
        end
    end

    v1 = nil
    u26:trace("ChatInputBarActivatedTeamMode - set targetTextChannel to {}", v1 and v1.Name or "nil")

    if v1 == nil then
        return a1
    end

    return Dictionary.join(
        a1,
        {targetTextChannel = if v1 ~= nil then v1 else None}
    )
end

v1[ChatInputBarResetTargetChannel.name] = function(a1, a2)
    -- Line: 181
    -- upvalues: FFlagExpChatFixBackspaceNilTargetChannel (val), Dictionary (val), None (val)
    -- types: a1: table
    if FFlagExpChatFixBackspaceNilTargetChannel and a2.isGlobalTabActive then
        return Dictionary.join(
            a1,
            {targetTextChannel = None}
        )
    end

    local join_2 = Dictionary.join
    local v1 = {}
    local RBXGeneral = a1.allTextChannels.RBXGeneral or a1.targetTextChannel
    v1.targetTextChannel = RBXGeneral

    return join_2(a1, v1)
end

v1[ChatInputBarActivatedWhisperMode.name] = function(a1, a2)
    -- Line: 192
    -- upvalues: u26 (val), Dictionary (val)
    -- types: a1: table
    u26:trace("ChatInputBarActivatedTeamMode - set targetTextChannel to {}", a2.textChannel and a2.textChannel.Name or "nil")

    if a2.textChannel == nil then
        return a1
    end

    local join = Dictionary.join
    local v1 = {}
    local join_2 = Dictionary.join
    local allTextChannels = a1.allTextChannels
    local v2 = {}
    v2[a2.textChannel.Name] = a2.textChannel
    v1.allTextChannels = join_2(allTextChannels, v2)
    v1.targetTextChannel = a2.textChannel

    return join(a1, v1)
end

v1[PlayerRemoved.name] = function(a1, a2) -- Line: 210; upvalues: Dictionary (val); types: a1: table
    local function isRemovedPlayerInWhisperChannel(a1) -- Line: 211; upvalues: a2 (val)
        return string.find(a1, "RBXWhisper:") and string.find(a1, a2.userId)
    end

    local targetTextChannel = a1.targetTextChannel

    if targetTextChannel then
        local Name = targetTextChannel.Name

        if string.find(Name, "RBXWhisper:") and string.find(Name, a2.userId) then
            targetTextChannel = a1.allTextChannels.RBXGeneral
        end
    end

    return Dictionary.join(
        a1,
        {
            targetTextChannel = targetTextChannel,
            allTextChannels = Dictionary.filter(
                a1.allTextChannels,
                function(a1, a2_2) -- Line: 220; upvalues: a2 (val)
                    local v1 = string.find(a2_2, "RBXWhisper:")
                        and string.find(a2_2, a2.userId)
                    return not v1
                end
            ),
        }
    )
end

v1[UniverseChatChannelSelected.name] = function(a1, a2)
    -- Line: 233
    -- upvalues: u26 (val), Dictionary (val), None (val)
    -- types: a1: table
    u26:trace("UniverseChatChannelSelected dispatched: {}", a2.channelName)
    return Dictionary.join(
        a1,
        {targetTextChannel = None, selectedChannelName = a2.channelName}
    )
end

return createReducer(
    {allTextChannels = {}},
    v1
)