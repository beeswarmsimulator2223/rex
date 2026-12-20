-- Script path: game:GetService("Workspace").Garage.Assets.Structures.changelogs.Board.attention.attentionclient
-- Decompile time: 1.67 ms

local ReplicatedStorage = game:GetService("ReplicatedStorage")
local changelogs = require(ReplicatedStorage:WaitForChild("changelogs"))
local Parent = script.Parent
local board = Parent:WaitForChild("board")
local txt = board:WaitForChild("txt")
local UIStroke = txt:WaitForChild("UIStroke")
local UIShadow = (board:WaitForChild("shadow")):WaitForChild("UIShadow")
local pl = (Parent:WaitForChild("light")):WaitForChild("pl")
board.Enabled = false
pl.Enabled = false

local function refresh()
    -- Line: 17
    -- upvalues: changelogs (val), txt (val), UIStroke (val), UIShadow (val), pl (val), board (val)
    local v1
    local v2 = changelogs.unread()

    if #v2 > 0 then
        local color = v2[1].log.color or txt.TextColor3
        txt.TextColor3 = color
        UIStroke.Color = color:Lerp(Color3.new(0, 0, 0), 0.6)
        UIShadow.Color = color
        pl.Color = color
    end

    board.Enabled = v1
    pl.Enabled = v1
end

changelogs.onchanged(refresh)
refresh()