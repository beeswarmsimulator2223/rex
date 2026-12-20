-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.CoreScriptsCommon.CoreScriptsCommon.MouseIconOverrideService
-- Decompile time: 3.88 ms

local UserInputService = game:GetService("UserInputService")
local u5 = {}

local function update() -- Line: 18; upvalues: u5 (val), UserInputService (val)
    local v1 = u5[#u5]

    if v1 then
        UserInputService.OverrideMouseIconBehavior = v1[2]
        return
    end

    UserInputService.OverrideMouseIconBehavior = Enum.OverrideMouseIconBehavior.None
end

return {
    push = function(a1, a2) -- Line: 28; upvalues: u5 (val), UserInputService (val); types: a1: string
        local v1 = true

        if type(a1) ~= "userdata" then
            v1 = type(a1) == "string"
        end

        assert(v1, "key")
        assert(typeof(a2) == "EnumItem", "behavior")
        assert(a2.EnumType == Enum.OverrideMouseIconBehavior, "behavior.EnumType")

        for i, v in ipairs(u5) do
            if v[1] == a1 then
                table.remove(u5, i)
                break
            end
        end

        table.insert(
            u5,
            {a1, a2}
        )

        local v2 = u5[#u5]

        if v2 then
            UserInputService.OverrideMouseIconBehavior = v2[2]
            return
        end

        UserInputService.OverrideMouseIconBehavior = Enum.OverrideMouseIconBehavior.None
    end,
    pop = function(a1) -- Line: 43; upvalues: u5 (val), UserInputService (val)
        local v1 = true

        if type(a1) ~= "userdata" then
            v1 = type(a1) == "string"
        end

        assert(v1, "key")

        local v2 = nil

        for i, v in ipairs(u5) do
            if v[1] == a1 then
                v2 = i
                break
            end
        end

        if v2 then
            table.remove(u5, v2)
        end

        v1 = u5[#u5]

        if v1 then
            UserInputService.OverrideMouseIconBehavior = v1[2]
            return
        end

        UserInputService.OverrideMouseIconBehavior = Enum.OverrideMouseIconBehavior.None
    end,
}