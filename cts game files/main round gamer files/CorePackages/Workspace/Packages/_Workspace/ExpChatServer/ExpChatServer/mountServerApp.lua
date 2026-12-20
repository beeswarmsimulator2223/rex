-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.ExpChatServer.ExpChatServer.mountServerApp
-- Decompile time: 20.96 ms

local Players = game:GetService("Players")
local Teams = game:GetService("Teams")
local TextChatService = game:GetService("TextChatService")
local ExpChatServer = script:FindFirstAncestor("ExpChatServer")
local Parent = ExpChatServer.Parent
local List = require(Parent.llama).List
local ExpChatShared = require(Parent.ExpChatShared)
local SharedFlags = require(Parent.SharedFlags)
local createDispatchRemoteFunction = require(ExpChatServer.createDispatchRemoteFunction)
local createStore = require(script.createStore)
local watchForErrors = ExpChatShared.watchForErrors
local countParticipantsInTextChannel = ExpChatShared.countParticipantsInTextChannel
local Actions = ExpChatShared.Actions
local PlayerAdded = Actions.PlayerAdded
local PlayerRemoved = Actions.PlayerRemoved
local Commands = ExpChatShared.Commands
local Config = ExpChatShared.Config
local Analytics = ExpChatShared.Analytics
local u53 = ExpChatShared.Logger:new("ExpChat/" .. script.Name)
local getFFlagExpChatAlwaysRunTCS = SharedFlags.getFFlagExpChatAlwaysRunTCS
local FFlagExpChatAddUserAsyncNilCheck = ExpChatShared.Flags.FFlagExpChatAddUserAsyncNilCheck
local markTextChannelAsDefault = ExpChatShared.markTextChannelAsDefault
local u63 = game:DefineFastFlag("ExpChatBackfillTeamChannels", false)
local u69 = game:DefineFastFlag("ExpChatBackfillTeamChannelsParentCheck", false)

local function v1() -- Line: 39; upvalues: List (val), TextChatService (val)
    return #List.filter(
        TextChatService:GetDescendants(),
        function(a1) -- Line: 40; types: a1: userdata
            return a1:IsA("TextChannel")
        end
    )
end

local function v2() -- Line: 47; upvalues: List (val), TextChatService (val)
    return #List.filter(
        TextChatService:GetDescendants(),
        function(a1) -- Line: 48; types: a1: userdata
            return a1:IsA("TextChatCommand")
        end
    )
end

return function(a1)
    -- Line: 55
    -- upvalues: u53 (val), createStore (val), createDispatchRemoteFunction (val), Analytics (val), watchForErrors (val)
    -- upvalues: TextChatService (val), markTextChannelAsDefault (val), FFlagExpChatAddUserAsyncNilCheck (val)
    -- upvalues: u63 (val), u69 (val), Teams (val), Config (val), Players (val), Commands (val), List (val)
    -- upvalues: getFFlagExpChatAlwaysRunTCS (val), countParticipantsInTextChannel (val), PlayerAdded (val)
    -- upvalues: PlayerRemoved (val)
    -- types: a1: table
    u53:trace("mountServerApp started")

    local u287 = createStore()
    createDispatchRemoteFunction()

    if a1 and a1.analytics then
        Analytics.with(a1.analytics)
    end

    watchForErrors(game:GetService("ScriptContext"), a1.script, true)

    local u137 = {}

    if TextChatService.CreateDefaultTextChannels then
        local v1
        u53:trace("Creating default TextChannels")

        local Folder = Instance.new("Folder")
        Folder.Name = "TextChannels"
        Folder.Parent = TextChatService

        local function findChannel(a1) -- Line: 76; upvalues: TextChatService (upval)
            for k, v in pairs(TextChatService:GetDescendants()) do
                if v:IsA("TextChannel") and v.Name == a1 then
                    return v
                end
            end

            return nil
        end

        local function addChannel(a1)
            -- Line: 86
            -- upvalues: findChannel (val), markTextChannelAsDefault (upval), Folder (val)
            local v1 = findChannel(a1)

            if not v1 then
                v1 = Instance.new("TextChannel")
                v1.Name = a1

                markTextChannelAsDefault(v1)

                v1.Parent = Folder
            end

            return v1
        end

        local function findTextSourceFromChannelWithUserId(a1, a2) -- Line: 99
            for k, v in pairs(a1:GetChildren()) do
                if v:IsA("TextSource") and v.UserId == a2 then
                    return v
                end
            end

            return nil
        end

        local function createTeamChannel(a1)
            -- Line: 109
            -- upvalues: findChannel (val), markTextChannelAsDefault (upval), Folder (val), u53 (upval)
            -- upvalues: FFlagExpChatAddUserAsyncNilCheck (upval), findTextSourceFromChannelWithUserId (val)
            -- upvalues: u63 (upval), u69 (upval), Teams (upval)
            -- types: a1: userdata
            local v1 = "RBXTeam" .. tostring(a1.TeamColor.Name)
            local v2 = findChannel(v1)

            if not v2 then
                v2 = Instance.new("TextChannel")
                v2.Name = v1

                markTextChannelAsDefault(v2)

                v2.Parent = Folder
            end

            u53:debug("Creating team TextChannel: {}", v2.Name)

            a1.PlayerAdded:Connect(function(a1_2)
                -- Line: 113
                -- upvalues: a1 (val), findChannel (upval), markTextChannelAsDefault (upval), Folder (upval)
                -- upvalues: FFlagExpChatAddUserAsyncNilCheck (upval)
                local v1 = "RBXTeam" .. tostring(a1.TeamColor.Name)
                local v2 = findChannel(v1)

                if not v2 then
                    v2 = Instance.new("TextChannel")
                    v2.Name = v1

                    markTextChannelAsDefault(v2)

                    v2.Parent = Folder
                end

                v1 = v2:AddUserAsync(a1_2.UserId)

                if not FFlagExpChatAddUserAsyncNilCheck then
                    v1.CanSend = true
                    return
                end

                if v1 == nil then
                    return
                end

                v1.CanSend = true
            end)

            a1.PlayerRemoved:Connect(function(a1_2)
                -- Line: 126
                -- upvalues: a1 (val), findChannel (upval), markTextChannelAsDefault (upval), Folder (upval)
                -- upvalues: findTextSourceFromChannelWithUserId (upval)
                local v1 = "RBXTeam" .. tostring(a1.TeamColor.Name)
                local v2 = findChannel(v1)

                if not v2 then
                    v2 = Instance.new("TextChannel")
                    v2.Name = v1

                    markTextChannelAsDefault(v2)

                    v2.Parent = Folder
                end

                v1 = findTextSourceFromChannelWithUserId(v2, a1_2.UserId)

                if v1 then
                    v1:Destroy()
                end
            end)

            v1 = u63

            if v1 and u69 then
                v1 = a1.Parent == Teams
            end

            if v1 then
                local v3, v4

                for k, v in pairs(a1:GetPlayers()) do
                    v4 = "RBXTeam" .. tostring(a1.TeamColor.Name)
                    v3 = findChannel(v4)

                    if not v3 then
                        v3 = Instance.new("TextChannel")
                        v3.Name = v4

                        markTextChannelAsDefault(v3)

                        v3.Parent = Folder
                    end

                    v4 = v3:AddUserAsync(v.UserId)

                    if not FFlagExpChatAddUserAsyncNilCheck or v4 ~= nil then
                        v4.CanSend = true
                    end
                end
            end

            ;(a1:GetPropertyChangedSignal("TeamColor")):Connect(function()
                -- Line: 156
                -- upvalues: a1 (val), findChannel (upval), markTextChannelAsDefault (upval), Folder (upval)
                local v1 = "RBXTeam" .. tostring(a1.TeamColor.Name)
                local v2 = findChannel(v1)

                if not v2 then
                    v2 = Instance.new("TextChannel")
                    v2.Name = v1

                    markTextChannelAsDefault(v2)

                    v2.Parent = Folder
                end

                v2.Name = "RBXTeam" .. tostring(a1.TeamColor.Name)
            end)
        end

        for k, v in pairs(Teams:GetTeams()) do
            if v:IsA("Team") then
                createTeamChannel(v)
            end
        end

        Teams.ChildAdded:Connect(function(a1) -- Line: 168; upvalues: createTeamChannel (val)
            if a1:IsA("Team") then
                createTeamChannel(a1)
            end
        end)

        Teams.ChildRemoved:Connect(function(a1) -- Line: 174; upvalues: findChannel (val), u53 (upval)
            if a1:IsA("Team") then
                local v1 = findChannel("RBXTeam" .. tostring(a1.TeamColor.Name))

                if v1 then
                    u53:debug("Destroying team TextChannel: {}", v1.Name)
                    v1:Destroy()
                end
            end
        end)

        for k2, i in pairs(Config.DefaultChannelNames) do
            u53:trace("Creating default channel: {}", k2)

            v1 = findChannel(k2)

            if not v1 then
                v1 = Instance.new("TextChannel")
                v1.Name = k2

                markTextChannelAsDefault(v1)

                v1.Parent = Folder
            end

            table.insert(u137, v1)
        end

        local function addPlayerTextSourceToDefaultChannels(a1)
            -- Line: 189
            -- upvalues: u137 (val), u53 (upval), FFlagExpChatAddUserAsyncNilCheck (upval)
            -- types: a1: userdata
            local UserId_2, v1
            local v2 = a1

            for i, v in ipairs(u137) do
                u53:trace("Adding user {} to TextChannel: {}", tostring(v2.UserId), v.Name)

                UserId_2 = v2.UserId
                v1 = v:AddUserAsync(UserId_2)

                if not FFlagExpChatAddUserAsyncNilCheck then
                    if v.Name == "RBXGeneral" then
                        v1.CanSend = true
                    elseif v.Name == "RBXSystem" then
                        v1.CanSend = false
                    end
                elseif v1 == nil then
                    if v1 ~= nil and v.Name == "RBXSystem" then
                        v1.CanSend = false
                    end
                elseif v.Name == "RBXGeneral" then
                    v1.CanSend = true
                elseif v1 ~= nil and v.Name == "RBXSystem" then
                    v1.CanSend = false
                end
            end
        end

        for k3, j in pairs(Players:GetPlayers()) do
            if j:IsA("Player") then
                addPlayerTextSourceToDefaultChannels(j)
            end
        end

        Players.PlayerAdded:Connect(addPlayerTextSourceToDefaultChannels)
        Analytics.FireRccAnalyticsWithEventName("DefaultChannelsCreated")
    end

    if TextChatService.CreateDefaultCommands then
        local TextChatCommand
        u53:trace("Creating default TextChatCommands")

        local Folder_2 = Instance.new("Folder")
        Folder_2.Name = "TextChatCommands"
        Folder_2.Parent = TextChatService

        for i2, k4 in ipairs(Commands.enabledCommands) do
            TextChatCommand = Instance.new("TextChatCommand")
            TextChatCommand.Name = k4.name
            TextChatCommand.PrimaryAlias = k4.alias[1]
            TextChatCommand.SecondaryAlias = k4.alias[2] or ""
            TextChatCommand.Parent = Folder_2
        end

        Analytics.FireRccAnalyticsWithEventName("DefaultCommandsCreated")
    end

    local v2 = #List.filter(
        TextChatService:GetDescendants(),
        function(a1) -- Line: 40; types: a1: userdata
            return a1:IsA("TextChannel")
        end
    )
    local v3 = #List.filter(
        TextChatService:GetDescendants(),
        function(a1) -- Line: 48; types: a1: userdata
            return a1:IsA("TextChatCommand")
        end
    )

    Analytics.FireRccAnalyticsWithEventName(
        "ExperienceChatLoaded",
        {loadedChannels = v2, loadedCommands = v3}
    )

    if getFFlagExpChatAlwaysRunTCS() then
        Analytics.FireRccAnalyticsDeferred(
            "AutomigratedToTCS",
            {universeId = game.GameId}
        )
    end

    u53:debug("Start watching for new channels and commands")

    TextChatService.DescendantAdded:Connect(function(a1)
        -- Line: 254
        -- upvalues: Analytics (upval), List (upval), TextChatService (upval), countParticipantsInTextChannel (upval)
        if a1:IsA("TextChannel") then
            Analytics.FireRccAnalyticsWithEventName(
                "ChannelCreated",
                {
                    channelName = a1.Name,
                    totalChannels = #List.filter(
                        TextChatService:GetDescendants(),
                        function(a1) -- Line: 40; types: a1: userdata
                            return a1:IsA("TextChannel")
                        end
                    ),
                }
            )
            return
        end

        if a1:IsA("TextChatCommand") then
            Analytics.FireRccAnalyticsWithEventName(
                "CommandCreated",
                {commandName = a1.Name}
            )
            return
        end

        if a1:IsA("TextSource") then
            local Parent = a1.Parent

            if Parent and Parent:IsA("TextChannel") then
                Analytics.FireRccAnalyticsWithEventName(
                    "ChannelJoined",
                    {
                        channelName = Parent.Name,
                        totalParticipants = countParticipantsInTextChannel(Parent),
                    }
                )
            end
        end
    end)

    TextChatService.DescendantRemoving:Connect(function(a1)
        -- Line: 275
        -- upvalues: Analytics (upval), List (upval), TextChatService (upval), countParticipantsInTextChannel (upval)
        if a1:IsA("TextChannel") then
            Analytics.FireRccAnalyticsWithEventName(
                "ChannelRemoved",
                {
                    channelName = a1.Name,
                    totalChannels = #List.filter(
                        TextChatService:GetDescendants(),
                        function(a1) -- Line: 40; types: a1: userdata
                            return a1:IsA("TextChannel")
                        end
                    )
                        - 1,
                }
            )
            return
        end

        if a1:IsA("TextChatCommand") then
            Analytics.FireRccAnalyticsWithEventName(
                "CommandRemoved",
                {commandName = a1.Name}
            )
            return
        end

        if a1:IsA("TextSource") then
            local Parent = a1.Parent

            if Parent and Parent:IsA("TextChannel") then
                Analytics.FireRccAnalyticsWithEventName(
                    "ChannelLeft",
                    {
                        channelName = Parent.Name,
                        totalParticipants = countParticipantsInTextChannel(Parent),
                    }
                )
            end
        end
    end)

    for k5, n in pairs(Players:GetPlayers()) do
        u287:dispatch((PlayerAdded(n.UserId, n.Name, n.DisplayName)))
    end

    Players.PlayerAdded:Connect(function(a1) -- Line: 299; upvalues: u287 (val), PlayerAdded (upval)
        u287:dispatch((PlayerAdded(a1.UserId, a1.Name, a1.DisplayName)))
    end)

    Players.PlayerRemoving:Connect(function(a1) -- Line: 303; upvalues: u287 (val), PlayerRemoved (upval)
        u287:dispatch((PlayerRemoved(a1.UserId)))
    end)
end