-- Script path: game:GetService("Players").Gloofuzz0782.PlayerGui.shop_new.shopclient
-- Decompile time: 3.33 ms

local CollectionService = game:GetService("CollectionService")
local sale_signal = game:GetService("ReplicatedStorage"):WaitForChild("sale_signal")
local u14 = "bus_sale"
local u15 = "bus_timer"
local u77 = false
local u79 = 0

local function bus_showing() -- Line: 12; upvalues: u77 (ref), u79 (ref)
    return u77 and os.time() < u79
end

local function timer_text() -- Line: 16; upvalues: u79 (ref)
    local v1 = u79 - os.time()

    if v1 <= 0 then
        return ""
    end

    if v1 <= 172800 then
        return string.format("%02d:%02d:%02d", math.floor(v1 / 3600), math.floor(v1 / 60) % 60, v1 % 60)
    end

    return "EXPIRES IN " .. (math.ceil(v1 / 86400)) .. " DAYS"
end

local function refresh()
    -- Line: 29
    -- upvalues: u77 (ref), u79 (ref), CollectionService (val), u14 (ref), u15 (ref), timer_text (val)
    local v1 = u77 and os.time() < u79

    for k, v in pairs(CollectionService:GetTagged(u14)) do
        if v:IsA("GuiObject") then
            v.Visible = v1
        end
    end

    for k2, i in pairs(CollectionService:GetTagged(u15)) do
        if i:IsA("GuiObject") then
            i.Visible = v1
        end

        if v1 and i:IsA("TextLabel") then
            i.Text = timer_text()
        end
    end
end

;(CollectionService:GetInstanceAddedSignal(u14)):Connect(refresh)
;(CollectionService:GetInstanceAddedSignal(u15)):Connect(refresh)

sale_signal.OnClientEvent:Connect(function(a1, a2, a3, a4)
    -- Line: 52
    -- upvalues: u77 (ref), u79 (ref), u14 (ref), u15 (ref), refresh (val)
    u77 = a1 == true
    u79 = tonumber(a2) or 0
    u14 = a3 or u14
    u15 = a4 or u15

    refresh()
end)

refresh()
sale_signal:FireServer()

while true do
    task.wait(if not u77 or not (os.time() < u79) or not (u79 - os.time() <= 172800) then 30 else 1)
    refresh()
end