-- Script path: game:GetService("CoreGui").RobloxGui.Modules.Common.Flags.FStringRccInExperienceNameEnabledAllowList
-- Decompile time: 1.14 ms

local u5 = game:DefineFastString("RccInExperienceNameSettingsEnabledAllowList", "")
local u6 = nil

return {
    isAllowListedUserId = function(a1) -- Line: 7; upvalues: u6 (ref), u5 (val)
        local v1 = tostring(a1)

        if u6 == nil then
            u6 = {}

            for i in string.gmatch(u5, "[^,]+") do
                u6[i] = true
            end
        end

        return u6[v1] == true
    end,
}