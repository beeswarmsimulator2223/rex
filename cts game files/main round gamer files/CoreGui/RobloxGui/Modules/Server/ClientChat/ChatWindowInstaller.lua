-- Script path: game:GetService("CoreGui").RobloxGui.Modules.Server.ClientChat.ChatWindowInstaller
-- Decompile time: 19.69 ms

local Chat = game:GetService("Chat")
local Players = game:GetService("Players")
local StarterPlayerScripts = (game:GetService("StarterPlayer")):WaitForChild("StarterPlayerScripts")
local RobloxGui = (game:GetService("CoreGui")):WaitForChild("RobloxGui")
local ServerUtil = require(RobloxGui.Modules.Server.ServerUtil)
local SendChatAnalytics = require(RobloxGui.Modules.Server.SendChatAnalytics)
local u43 = game:DefineFastFlag("ChatWindowInstallerCheckClassName", false)
local success, err = pcall(function() -- Line: 18
    return UserSettings():IsUserFeatureEnabled("UserIsChatTranslationEnabled2")
end)
local u49 = success and err

local function LoadLocalScript(a1, a2, a3) -- Line: 24; upvalues: u43 (val), ServerUtil (val)
    local v1 = a1:WaitForChild(a2)

    if u43 and v1.ClassName ~= "ModuleScript" then
        return v1:Clone()
    end

    local LocalScript = Instance.new("LocalScript")
    LocalScript.Name = a2
    LocalScript.Source = ServerUtil.getSourceForServerScript(v1)
    LocalScript.Parent = a3

    return LocalScript
end

local function LoadModule(a1, a2, a3) -- Line: 38; upvalues: u43 (val), ServerUtil (val)
    local v1 = a1:WaitForChild(a2)

    if u43 and v1.ClassName ~= "ModuleScript" then
        return v1:Clone()
    end

    local ModuleScript = Instance.new("ModuleScript")
    ModuleScript.Name = a2
    ModuleScript.Source = ServerUtil.getSourceForServerScript(v1)
    ModuleScript.Parent = a3

    return ModuleScript
end

local function GetBoolValue(a1, a2, a3) -- Line: 52
    local v1 = a1:FindFirstChild(a2)

    if v1 and v1:IsA("BoolValue") then
        return v1.Value
    end

    return a3
end

return function()
    -- Line: 62
    -- upvalues: Chat (val), u43 (val), ServerUtil (val), u49 (ref), StarterPlayerScripts (val), Players (val)
    -- upvalues: SendChatAnalytics (val)
    local v1, v2, v3
    local v4 = {}
    local v5 = true
    local ChatScript = Chat:FindFirstChild("ChatScript")

    if ChatScript then
        v4.ChatScript = "True"
    else
        v5 = false
        local ChatScript_2 = script.Parent:WaitForChild("ChatScript")

        if not u43 or ChatScript_2.ClassName == "ModuleScript" then
            local LocalScript = Instance.new("LocalScript")
            LocalScript.Name = "ChatScript"
            LocalScript.Source = ServerUtil.getSourceForServerScript(ChatScript_2)
            LocalScript.Parent = Chat
            ChatScript = LocalScript
        else
            ChatScript = ChatScript_2:Clone()
        end

        local ChatMain = script.Parent:WaitForChild("ChatMain")

        if not u43 or ChatMain.ClassName == "ModuleScript" then
            local ModuleScript = Instance.new("ModuleScript")
            ModuleScript.Name = "ChatMain"
            ModuleScript.Source = ServerUtil.getSourceForServerScript(ChatMain)
            ModuleScript.Parent = ChatScript
            v3 = ModuleScript
        else
            v3 = ChatMain:Clone()
        end

        local ChannelsBar = script.Parent:WaitForChild("ChannelsBar")

        if not u43 or ChannelsBar.ClassName == "ModuleScript" then
            local ModuleScript_2 = Instance.new("ModuleScript")
            ModuleScript_2.Name = "ChannelsBar"
            ModuleScript_2.Source = ServerUtil.getSourceForServerScript(ChannelsBar)
            ModuleScript_2.Parent = v3
        else
            ChannelsBar:Clone()
        end

        local ChatBar = script.Parent:WaitForChild("ChatBar")

        if not u43 or ChatBar.ClassName == "ModuleScript" then
            local ModuleScript_3 = Instance.new("ModuleScript")
            ModuleScript_3.Name = "ChatBar"
            ModuleScript_3.Source = ServerUtil.getSourceForServerScript(ChatBar)
            ModuleScript_3.Parent = v3
        else
            ChatBar:Clone()
        end

        local ChatChannel = script.Parent:WaitForChild("ChatChannel")

        if not u43 or ChatChannel.ClassName == "ModuleScript" then
            local ModuleScript_4 = Instance.new("ModuleScript")
            ModuleScript_4.Name = "ChatChannel"
            ModuleScript_4.Source = ServerUtil.getSourceForServerScript(ChatChannel)
            ModuleScript_4.Parent = v3
        else
            ChatChannel:Clone()
        end

        local MessageLogDisplay = script.Parent:WaitForChild("MessageLogDisplay")

        if not u43 or MessageLogDisplay.ClassName == "ModuleScript" then
            local ModuleScript_5 = Instance.new("ModuleScript")
            ModuleScript_5.Name = "MessageLogDisplay"
            ModuleScript_5.Source = ServerUtil.getSourceForServerScript(MessageLogDisplay)
            ModuleScript_5.Parent = v3
        else
            MessageLogDisplay:Clone()
        end

        local ChatWindow = script.Parent:WaitForChild("ChatWindow")

        if not u43 or ChatWindow.ClassName == "ModuleScript" then
            local ModuleScript_6 = Instance.new("ModuleScript")
            ModuleScript_6.Name = "ChatWindow"
            ModuleScript_6.Source = ServerUtil.getSourceForServerScript(ChatWindow)
            ModuleScript_6.Parent = v3
        else
            ChatWindow:Clone()
        end

        local MessageLabelCreator = script.Parent:WaitForChild("MessageLabelCreator")

        if not u43 or MessageLabelCreator.ClassName == "ModuleScript" then
            local ModuleScript_7 = Instance.new("ModuleScript")
            ModuleScript_7.Name = "MessageLabelCreator"
            ModuleScript_7.Source = ServerUtil.getSourceForServerScript(MessageLabelCreator)
            ModuleScript_7.Parent = v3
        else
            MessageLabelCreator:Clone()
        end

        local CommandProcessor = script.Parent:WaitForChild("CommandProcessor")

        if not u43 or CommandProcessor.ClassName == "ModuleScript" then
            local ModuleScript_8 = Instance.new("ModuleScript")
            ModuleScript_8.Name = "CommandProcessor"
            ModuleScript_8.Source = ServerUtil.getSourceForServerScript(CommandProcessor)
            ModuleScript_8.Parent = v3
        else
            CommandProcessor:Clone()
        end

        local ChannelsTab = script.Parent:WaitForChild("ChannelsTab")

        if not u43 or ChannelsTab.ClassName == "ModuleScript" then
            local ModuleScript_9 = Instance.new("ModuleScript")
            ModuleScript_9.Name = "ChannelsTab"
            ModuleScript_9.Source = ServerUtil.getSourceForServerScript(ChannelsTab)
            ModuleScript_9.Parent = v3
        else
            ChannelsTab:Clone()
        end

        local ObjectPool = script.Parent.Parent.Parent.Common:WaitForChild("ObjectPool")

        if not u43 or ObjectPool.ClassName == "ModuleScript" then
            local ModuleScript_10 = Instance.new("ModuleScript")
            ModuleScript_10.Name = "ObjectPool"
            ModuleScript_10.Source = ServerUtil.getSourceForServerScript(ObjectPool)
            ModuleScript_10.Parent = v3
        else
            ObjectPool:Clone()
        end

        local MessageSender = script.Parent:WaitForChild("MessageSender")

        if not u43 or MessageSender.ClassName == "ModuleScript" then
            local ModuleScript_11 = Instance.new("ModuleScript")
            ModuleScript_11.Name = "MessageSender"
            ModuleScript_11.Source = ServerUtil.getSourceForServerScript(MessageSender)
            ModuleScript_11.Parent = v3
        else
            MessageSender:Clone()
        end

        local CurveUtil = script.Parent:WaitForChild("CurveUtil")

        if not u43 or CurveUtil.ClassName == "ModuleScript" then
            local ModuleScript_12 = Instance.new("ModuleScript")
            ModuleScript_12.Name = "CurveUtil"
            ModuleScript_12.Source = ServerUtil.getSourceForServerScript(CurveUtil)
            ModuleScript_12.Parent = v3
        else
            CurveUtil:Clone()
        end

        if u49 then
            local BoolValue = Instance.new("BoolValue")
            BoolValue.Name = "ChatTranslationEnabled"
            BoolValue.Value = false
            BoolValue.Parent = v3
        end
    end

    v3 = true
    local BubbleChat = Chat:FindFirstChild("BubbleChat")

    if BubbleChat then
        v4.BubbleChat = "True"
    else
        v3 = false
        local BubbleChat_2 = script.Parent.BubbleChat:WaitForChild("BubbleChat")

        if not u43 or BubbleChat_2.ClassName == "ModuleScript" then
            local LocalScript_2 = Instance.new("LocalScript")
            LocalScript_2.Name = "BubbleChat"
            LocalScript_2.Source = ServerUtil.getSourceForServerScript(BubbleChat_2)
            LocalScript_2.Parent = Chat
            BubbleChat = LocalScript_2
        else
            BubbleChat = BubbleChat_2:Clone()
        end
    end

    local ClientChatModules = Chat:FindFirstChild("ClientChatModules")

    if ClientChatModules then
        v4.ClientChatModules = "True"
    else
        ClientChatModules = Instance.new("Folder")
        ClientChatModules.Name = "ClientChatModules"
        ClientChatModules.Archivable = false
        ClientChatModules.Parent = Chat
    end

    if ClientChatModules:FindFirstChild("ChatSettings") then
        v4.ChatSettings = "True"
    else
        local ChatSettings = script.Parent.DefaultClientChatModules:WaitForChild("ChatSettings")

        if not u43 or ChatSettings.ClassName == "ModuleScript" then
            local ModuleScript_13 = Instance.new("ModuleScript")
            ModuleScript_13.Name = "ChatSettings"
            ModuleScript_13.Source = ServerUtil.getSourceForServerScript(ChatSettings)
            ModuleScript_13.Parent = ClientChatModules
        else
            ChatSettings:Clone()
        end
    end

    if ClientChatModules:FindFirstChild("ChatConstants") then
        v4.ChatConstants = "True"
    else
        local ChatConstants = script.Parent.DefaultClientChatModules:WaitForChild("ChatConstants")

        if not u43 or ChatConstants.ClassName == "ModuleScript" then
            local ModuleScript_14 = Instance.new("ModuleScript")
            ModuleScript_14.Name = "ChatConstants"
            ModuleScript_14.Source = ServerUtil.getSourceForServerScript(ChatConstants)
            ModuleScript_14.Parent = ClientChatModules
        else
            ChatConstants:Clone()
        end
    end

    if ClientChatModules:FindFirstChild("ChatLocalization") then
        v4.ChatLocalization = "True"
    else
        local ChatLocalization = script.Parent.DefaultClientChatModules:WaitForChild("ChatLocalization")

        if not u43 or ChatLocalization.ClassName == "ModuleScript" then
            local ModuleScript_15 = Instance.new("ModuleScript")
            ModuleScript_15.Name = "ChatLocalization"
            ModuleScript_15.Source = ServerUtil.getSourceForServerScript(ChatLocalization)
            ModuleScript_15.Parent = ClientChatModules
        else
            ChatLocalization:Clone()
        end
    end

    local MessageCreatorModules = ClientChatModules:FindFirstChild("MessageCreatorModules")

    if not MessageCreatorModules then
        MessageCreatorModules = Instance.new("Folder")
        MessageCreatorModules.Name = "MessageCreatorModules"
        MessageCreatorModules.Archivable = false
        local BoolValue_2 = Instance.new("BoolValue")
        BoolValue_2.Name = "InsertDefaultModules"
        BoolValue_2.Value = true
        BoolValue_2.Parent = MessageCreatorModules
        MessageCreatorModules.Parent = ClientChatModules
    end

    local InsertDefaultModules = MessageCreatorModules:FindFirstChild("InsertDefaultModules")

    if if not InsertDefaultModules then
        false
    else
        if not InsertDefaultModules:IsA("BoolValue") then false else InsertDefaultModules.Value then
        local MessageCreatorModules_2, ModuleScript_16, Name_2, v6
        local Children = script.Parent.DefaultClientChatModules.MessageCreatorModules:GetChildren()
        local v7 = #Children

        for i = 1, v7 do
            if MessageCreatorModules:FindFirstChild(Children[i].Name) then
                v4[Children[i].Name] = "True"
            else
                MessageCreatorModules_2 = script.Parent.DefaultClientChatModules.MessageCreatorModules
                Name_2 = Children[i].Name
                v6 = MessageCreatorModules_2:WaitForChild(Name_2)

                if not u43 or v6.ClassName == "ModuleScript" then
                    ModuleScript_16 = Instance.new("ModuleScript")
                    ModuleScript_16.Name = Name_2
                    ModuleScript_16.Source = ServerUtil.getSourceForServerScript(v6)
                    ModuleScript_16.Parent = MessageCreatorModules
                else
                    v6:Clone()
                end
            end
        end
    end

    local CommandModules = ClientChatModules:FindFirstChild("CommandModules")

    if not CommandModules then
        CommandModules = Instance.new("Folder")
        CommandModules.Name = "CommandModules"
        CommandModules.Archivable = false
        local BoolValue_3 = Instance.new("BoolValue")
        BoolValue_3.Name = "InsertDefaultModules"
        BoolValue_3.Value = true
        BoolValue_3.Parent = CommandModules
        CommandModules.Parent = ClientChatModules
    end

    local InsertDefaultModules_2 = CommandModules:FindFirstChild("InsertDefaultModules")

    if if not InsertDefaultModules_2 then
        false
    else
        if not InsertDefaultModules_2:IsA("BoolValue") then false else InsertDefaultModules_2.Value then
        local CommandModules_2, ModuleScript_17, Name_4
        local Children_2 = script.Parent.DefaultClientChatModules.CommandModules:GetChildren()
        local v8 = #Children_2

        for j = 1, v8 do
            if CommandModules:FindFirstChild(Children_2[j].Name) then
                v4[Children_2[j].Name] = "True"
            else
                CommandModules_2 = script.Parent.DefaultClientChatModules.CommandModules
                Name_4 = Children_2[j].Name
                v2 = CommandModules_2:WaitForChild(Name_4)

                if not u43 or v2.ClassName == "ModuleScript" then
                    ModuleScript_17 = Instance.new("ModuleScript")
                    ModuleScript_17.Name = Name_4
                    ModuleScript_17.Source = ServerUtil.getSourceForServerScript(v2)
                    ModuleScript_17.Parent = CommandModules
                else
                    v2:Clone()
                end
            end
        end
    end

    if not StarterPlayerScripts:FindFirstChild("ChatScript") then
        local ChatInstallVerifier, LocalScript_3, Parent_3, PlayerGui, StringValue
        v1 = ChatScript:Clone()
        v1.Parent = StarterPlayerScripts
        v1.Archivable = false

        for k, v in pairs((Players:GetPlayers())) do
            if v:FindFirstChildOfClass("PlayerGui") then
                Parent_3 = script.Parent
                PlayerGui = v.PlayerGui
                ChatInstallVerifier = Parent_3:WaitForChild("ChatInstallVerifier")

                if not u43 or ChatInstallVerifier.ClassName == "ModuleScript" then
                    LocalScript_3 = Instance.new("LocalScript")
                    LocalScript_3.Name = "ChatInstallVerifier"
                    LocalScript_3.Source = ServerUtil.getSourceForServerScript(ChatInstallVerifier)
                    LocalScript_3.Parent = PlayerGui
                    v2 = LocalScript_3
                else
                    v2 = ChatInstallVerifier:Clone()
                end

                StringValue = Instance.new("StringValue")
                StringValue.Name = "ScriptToVerify"
                StringValue.Value = "ChatScript"
                StringValue.Parent = v2
            end
        end
    end

    ChatScript.Archivable = v5

    if not StarterPlayerScripts:FindFirstChild("BubbleChat") then
        local ChatInstallVerifier_2, LocalScript_4, Parent_4, PlayerGui_2, StringValue_2
        v1 = BubbleChat:Clone()
        v1.Parent = StarterPlayerScripts
        v1.Archivable = false

        for k2, k3 in pairs((Players:GetPlayers())) do
            if k3:FindFirstChildOfClass("PlayerGui") then
                Parent_4 = script.Parent
                PlayerGui_2 = k3.PlayerGui
                ChatInstallVerifier_2 = Parent_4:WaitForChild("ChatInstallVerifier")

                if not u43 or ChatInstallVerifier_2.ClassName == "ModuleScript" then
                    LocalScript_4 = Instance.new("LocalScript")
                    LocalScript_4.Name = "ChatInstallVerifier"
                    LocalScript_4.Source = ServerUtil.getSourceForServerScript(ChatInstallVerifier_2)
                    LocalScript_4.Parent = PlayerGui_2
                    v2 = LocalScript_4
                else
                    v2 = ChatInstallVerifier_2:Clone()
                end

                StringValue_2 = Instance.new("StringValue")
                StringValue_2.Name = "ScriptToVerify"
                StringValue_2.Value = "BubbleChat"
                StringValue_2.Parent = v2
            end
        end
    end

    BubbleChat.Archivable = v3
    SendChatAnalytics("LoadClientDefaultChatForkedModules", v4)
end