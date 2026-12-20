-- Script path: game:GetService("Players").Gloofuzz0782.PlayerGui.shop_new.frame.topbar.quid.upd_quid
-- Decompile time: 0.67 ms

local Parent

local function comma_value(a1) -- Line: 1
    local v1, v2
    local v3 = a1

    repeat
        v1, v2 = string.gsub(v3, "^(-?%d+)(%d%d%d)", "%1,%2")
        k = v2
        v3 = v1
    until k == 0

    return v3
end

while task.wait(0.5) do
    if shared.pds then
        Parent = script.Parent
        Parent.Text = ("💷 %*"):format((comma_value((math.floor(shared.pds)))))
    end
end