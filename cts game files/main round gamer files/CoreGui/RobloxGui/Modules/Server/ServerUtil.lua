-- Script path: game:GetService("CoreGui").RobloxGui.Modules.Server.ServerUtil
-- Decompile time: 2.26 ms

local v1 = {}
local InsertService = game:GetService("InsertService")
local Modules = game:GetService("CoreGui"):WaitForChild("RobloxGui", (1 / 0)).Modules

local function getRelativePathArray(a1, a2) -- Line: 8
    local v1 = {}
    local Parent = a2

    while Parent ~= a1 do
        if Parent == nil then
            return nil
        end

        table.insert(v1, 1, Parent.Name)

        Parent = Parent.Parent
    end

    return v1
end

function v1.getSourceForServerScript(a1) -- Line: 20; upvalues: Modules (val), getRelativePathArray (val)
    if a1.Source ~= "" then
        return a1.Source
    end

    local SourceCode = Modules.SourceCode
    local v1 = getRelativePathArray(Modules, a1)

    if v1 == nil then
        error("Instance is not a descendant of the byte code root")
    end

    local v2 = SourceCode
    local v3 = #v1

    for i = 1, v3 do
        v2 = v2:FindFirstChild(v1[i])
    end

    if v2 == nil then
        error("No source found for instance")
    end

    return v2.Source
end

local function isByteCodeMode() -- Line: 45
    return script.Source == ""
end

function v1.initSourceCodeFolder() -- Line: 49; upvalues: InsertService (val), Modules (val)
    if not (script.Source == "") then
        return
    end

    local v1 = InsertService:LoadLocalAsset("rbxasset://models/ServerCoreScripts.rbxm")
    local Folder = Instance.new("Folder")
    Folder.Name = "SourceCode"
    Folder.Parent = Modules
    local Server = v1.Server
    local Common = v1.Common
    Server.Parent = Folder
    Common.Parent = Folder
end

return v1