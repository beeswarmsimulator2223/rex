-- Script path: game:GetService("Workspace").Garage.Assets.Structures.changelogs.Board.SurfaceGui.previewclient
-- Decompile time: 2.14 ms

local ReplicatedStorage = game:GetService("ReplicatedStorage")
local changelogs = require(ReplicatedStorage:WaitForChild("changelogs"))
local changelogpages = require(ReplicatedStorage:WaitForChild("changelogpages"))
local u102 = (script.Parent:WaitForChild("newest")):WaitForChild("Contents")

for i, v in ipairs(u102:GetChildren()) do
    if v:IsA("GuiObject") or v:IsA("UIListLayout") then
        v:Destroy()
    end
end

local UIListLayout = Instance.new("UIListLayout")
UIListLayout.FillDirection = Enum.FillDirection.Vertical
UIListLayout.SortOrder = Enum.SortOrder.LayoutOrder
UIListLayout.HorizontalAlignment = Enum.HorizontalAlignment.Center
UIListLayout.Parent = u102
local v1 = changelogs.list()[1]
local contents = v1 and v1.log.contents and v1.log.contents[1]
local u70 = contents

if u70 then
    u70 = changelogpages.build(u102, contents, v1.log, 1)
end

if not u70 then
    return
end

;(u102:GetPropertyChangedSignal("AbsoluteSize")):Connect(function()
    -- Line: 28
    -- upvalues: u102 (val), changelogpages (val), u70 (val)
    local X = u102.AbsoluteSize.X

    if X > 0 then
        changelogpages.layout(u70, X)
    end
end)

local X = u102.AbsoluteSize.X

if X > 0 then
    changelogpages.layout(u70, X)
end