-- Script path: game:GetService("Players").Gloofuzz0782.PlayerGui.GameGui.newsettings.settingshandler.WindShake.Settings
-- Decompile time: 2.10 ms

return {
    new = function(a1, a2) -- Line: 9
        local u4 = table.create(3)
        local Attribute = a1:GetAttribute("WindPower")
        local Attribute_2 = a1:GetAttribute("WindSpeed")
        local Attribute_3 = a1:GetAttribute("WindDirection")
        local v1 = Attribute
        local WindPower = not (typeof(v1) ~= "number") and Attribute or a2.WindPower
        u4.WindPower = WindPower
        v1 = Attribute_2
        local WindSpeed = not (typeof(v1) ~= "number") and Attribute_2 or a2.WindSpeed
        u4.WindSpeed = WindSpeed
        v1 = Attribute_3
        local WindDirection = not (typeof(v1) ~= "Vector3") and Attribute_3 or a2.WindDirection
        u4.WindDirection = WindDirection
        local u72 = (a1:GetAttributeChangedSignal("WindPower")):Connect(function()
            -- Line: 20
            -- upvalues: Attribute (ref), a1 (val), u4 (val), a2 (val)
            Attribute = a1:GetAttribute("WindPower")
            u4.WindPower = not (typeof(Attribute) ~= "number") and Attribute or a2.WindPower
        end)
        local u84 = (a1:GetAttributeChangedSignal("WindSpeed")):Connect(function()
            -- Line: 25
            -- upvalues: Attribute_2 (ref), a1 (val), u4 (val), a2 (val)
            Attribute_2 = a1:GetAttribute("WindSpeed")
            u4.WindSpeed = not (typeof(Attribute_2) ~= "number") and Attribute_2 or a2.WindSpeed
        end)
        local u94 = (a1:GetAttributeChangedSignal("WindDirection")):Connect(function()
            -- Line: 30
            -- upvalues: Attribute_3 (ref), a1 (val), u4 (val), a2 (val)
            Attribute_3 = a1:GetAttribute("WindDirection")
            u4.WindDirection = not (typeof(Attribute_3) ~= "Vector3") and Attribute_3
                or a2.WindDirection
        end)

        function u4.Destroy(a1) -- Line: 35; upvalues: u72 (val), u84 (val), u94 (val), u4 (val)
            u72:Disconnect()
            u84:Disconnect()
            u94:Disconnect()
            table.clear(u4)
        end

        return u4
    end,
}