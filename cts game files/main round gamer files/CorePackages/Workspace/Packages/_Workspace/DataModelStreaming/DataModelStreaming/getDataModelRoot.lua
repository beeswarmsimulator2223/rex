-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.DataModelStreaming.DataModelStreaming.getDataModelRoot
-- Decompile time: 3.98 ms

local getDataModelNode, hasGuiBase2dChildren
local CoreGui = game:GetService("CoreGui")
local GuiService = game:GetService("GuiService")
local getInstanceProperties = require(script.Parent.getInstanceProperties)

function hasGuiBase2dChildren(a1) -- Line: 10; upvalues: hasGuiBase2dChildren (val); types: a1: userdata
    if a1 == nil then
        return false
    end

    for i, j in a1:GetChildren() do
        if j:IsA("GuiBase2d") or hasGuiBase2dChildren(j) then
            return true
        end
    end

    return false
end

function getDataModelNode(a1, a2)
    -- Line: 28
    -- upvalues: hasGuiBase2dChildren (val), getDataModelNode (val), getInstanceProperties (val)
    -- types: a1: userdata, a2: table?
    local v1

    if a1 == nil then
        return nil
    end

    local v2 = a1:IsA("Folder")
    local v3 = a1:IsA("GuiBase2d")

    if not v2 and not v3 then
        return nil
    end

    if v2 and not hasGuiBase2dChildren(a1) then
        return nil
    end

    local v4 = {}

    for i, j in a1:GetChildren() do
        v1 = getDataModelNode(j, a2)

        if v1 ~= nil then
            table.insert(v4, v1)
        end
    end

    return {Children = v4, Properties = getInstanceProperties(a1, a2)}
end

return function(a1)
    -- Line: 58
    -- upvalues: CoreGui (val), getDataModelNode (val), GuiService (val)
    -- types: a1: table?
    local v1
    local v2 = {0, 0}
    local CurrentCamera = game.Workspace.CurrentCamera

    if CurrentCamera then
        v2 = {CurrentCamera.ViewportSize.X, CurrentCamera.ViewportSize.Y}
    end

    local v3 = {}

    for i, j in CoreGui:GetChildren() do
        v1 = getDataModelNode(j, a1)

        if v1 ~= nil then
            table.insert(v3, v1)
        end
    end

    local GuiInset, GuiInset_2 = GuiService:GetGuiInset()

    return {
        Children = v3,
        Properties = {
            Name = "CoreGui",
            Viewport = v2,
            GuiInset = {GuiInset.X, GuiInset.Y, GuiInset_2.X, GuiInset_2.Y},
        },
    }
end