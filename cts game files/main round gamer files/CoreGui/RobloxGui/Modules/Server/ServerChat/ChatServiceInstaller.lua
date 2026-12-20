-- Script path: game:GetService("CoreGui").RobloxGui.Modules.Server.ServerChat.ChatServiceInstaller
-- Decompile time: 7.19 ms

local Chat = game:GetService("Chat")
local ServerScriptService = game:GetService("ServerScriptService")
local RobloxGui = (game:GetService("CoreGui")):WaitForChild("RobloxGui")
local ServerUtil = require(RobloxGui.Modules.Server.ServerUtil)
local SendChatAnalytics = require(RobloxGui.Modules.Server.SendChatAnalytics)

local function LoadScript(a1, a2) -- Line: 11; upvalues: ServerUtil (val)
    local v1 = script.Parent:WaitForChild(a1)
    local Script = Instance.new("Script")
    Script.Name = a1
    Script.Source = ServerUtil.getSourceForServerScript(v1)
    Script.Parent = a2

    return Script
end

local function LoadModule(a1, a2, a3) -- Line: 20; upvalues: ServerUtil (val)
    local v1 = a1:WaitForChild(a2)
    local ModuleScript = Instance.new("ModuleScript")
    ModuleScript.Name = a2
    ModuleScript.Source = ServerUtil.getSourceForServerScript(v1)
    ModuleScript.Parent = a3

    return ModuleScript
end

local function GetBoolValue(a1, a2, a3) -- Line: 29
    local v1 = a1:FindFirstChild(a2)

    if v1 and v1:IsA("BoolValue") then
        return v1.Value
    end

    return a3
end

local function makeDefaultLocalizationTable(a1) -- Line: 39
    local LocalizationTable = Instance.new("LocalizationTable")
    LocalizationTable.Name = "ChatLocalization"
    LocalizationTable.Archivable = false
    LocalizationTable.SourceLocaleId = "en-us"

    LocalizationTable:SetEntries((require((script.Parent:WaitForChild("DefaultChatLocalization")))))
    LocalizationTable:SetIsExemptFromUGCAnalytics(true)

    LocalizationTable.Parent = a1
end

return function()
    -- Line: 49
    -- upvalues: Chat (val), makeDefaultLocalizationTable (val), ServerUtil (val), ServerScriptService (val)
    -- upvalues: SendChatAnalytics (val)
    local v1 = {}
    local ChatLocalization = Chat:FindFirstChild("ChatLocalization")

    if not ChatLocalization then
        makeDefaultLocalizationTable(Chat)
    elseif ChatLocalization:IsA("LocalizationTable") then
        ChatLocalization:SetIsExemptFromUGCAnalytics(true)
    end

    local v2 = true
    local ChatServiceRunner = Chat:FindFirstChild("ChatServiceRunner")

    if ChatServiceRunner then
        v1.ChatServiceRunner = "True"
    else
        v2 = false
        local ChatServiceRunner_2 = script.Parent:WaitForChild("ChatServiceRunner")
        ChatServiceRunner = Instance.new("Script")
        ChatServiceRunner.Name = "ChatServiceRunner"
        ChatServiceRunner.Source = ServerUtil.getSourceForServerScript(ChatServiceRunner_2)
        ChatServiceRunner.Parent = Chat
        local ChatService = script.Parent:WaitForChild("ChatService")
        local ModuleScript = Instance.new("ModuleScript")
        ModuleScript.Name = "ChatService"
        ModuleScript.Source = ServerUtil.getSourceForServerScript(ChatService)
        ModuleScript.Parent = ChatServiceRunner
        local ChatChannel = script.Parent:WaitForChild("ChatChannel")
        local ModuleScript_2 = Instance.new("ModuleScript")
        ModuleScript_2.Name = "ChatChannel"
        ModuleScript_2.Source = ServerUtil.getSourceForServerScript(ChatChannel)
        ModuleScript_2.Parent = ChatServiceRunner
        local Speaker = script.Parent:WaitForChild("Speaker")
        local ModuleScript_3 = Instance.new("ModuleScript")
        ModuleScript_3.Name = "Speaker"
        ModuleScript_3.Source = ServerUtil.getSourceForServerScript(Speaker)
        ModuleScript_3.Parent = ChatServiceRunner
        local Util = script.Parent:WaitForChild("Util")
        local ModuleScript_4 = Instance.new("ModuleScript")
        ModuleScript_4.Name = "Util"
        ModuleScript_4.Source = ServerUtil.getSourceForServerScript(Util)
        ModuleScript_4.Parent = ChatServiceRunner
    end

    local ChatModules = Chat:FindFirstChild("ChatModules")

    if not ChatModules then
        ChatModules = Instance.new("Folder")
        ChatModules.Name = "ChatModules"
        ChatModules.Archivable = false
        local BoolValue = Instance.new("BoolValue")
        BoolValue.Name = "InsertDefaultModules"
        BoolValue.Value = true
        BoolValue.Parent = ChatModules
        ChatModules.Parent = Chat
    end

    assert(ChatModules, "")

    local InsertDefaultModules = ChatModules:FindFirstChild("InsertDefaultModules")

    if if not InsertDefaultModules then
        false
    else
        if not InsertDefaultModules:IsA("BoolValue") then false else InsertDefaultModules.Value then
        local DefaultChatModules, ModuleScript_5, ModuleScript_6, Name_2, Name_4, Utility_2, Utility_3, v3, v4

        if not ChatModules:FindFirstChild("Utility") then
            local Folder = Instance.new("Folder")
            Folder.Name = "Utility"
            Folder.Parent = ChatModules
        end

        local Children = script.Parent.DefaultChatModules:GetChildren()
        local v5 = #Children

        for i = 1, v5 do
            if Children.className == "Folder" then
                if Children.className ~= "Folder" then
                    v1[Children[i].Name] = "True"
                end
            elseif not ChatModules:FindFirstChild(Children[i].Name) then
                DefaultChatModules = script.Parent.DefaultChatModules
                Name_2 = Children[i].Name
                v3 = DefaultChatModules:WaitForChild(Name_2)
                ModuleScript_5 = Instance.new("ModuleScript")
                ModuleScript_5.Name = Name_2
                ModuleScript_5.Source = ServerUtil.getSourceForServerScript(v3)
                ModuleScript_5.Parent = ChatModules
            elseif Children.className ~= "Folder" then
                v1[Children[i].Name] = "True"
            end
        end

        for k, v in pairs(script.Parent.DefaultChatModules.Utility:GetChildren()) do
            if ChatModules.Utility:FindFirstChild(v.Name) then
                v1[v.Name] = "True"
            else
                Utility_2 = script.Parent.DefaultChatModules.Utility
                Name_4 = v.Name
                Utility_3 = ChatModules.Utility
                v4 = Utility_2:WaitForChild(Name_4)
                ModuleScript_6 = Instance.new("ModuleScript")
                ModuleScript_6.Name = Name_4
                ModuleScript_6.Source = ServerUtil.getSourceForServerScript(v4)
                ModuleScript_6.Parent = Utility_3
            end
        end
    end

    if not ServerScriptService:FindFirstChild("ChatServiceRunner") then
        local v6 = ChatServiceRunner:Clone()
        v6.Archivable = false
        v6.Parent = ServerScriptService
    end

    ChatServiceRunner.Archivable = v2
    SendChatAnalytics("LoadServerDefaultChatForkedModules", v1)
end