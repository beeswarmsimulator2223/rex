-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.ServerDrivenUi.ServerDrivenUi.Migration.isSduiGameOmniFeedItem
-- Decompile time: 0.75 ms

local v1 = game:DefineFastString("SduiNonGameTopicIds", "300000000, 600000000, 100000010")
local u6 = {}

for i in v1:gmatch("(%w+)") do
    u6[i] = true
end

return function(a1, a2) -- Line: 11; upvalues: u6 (val)
    if a1 ~= "sdui" or a2 == nil then
        return false
    end

    return not u6[tostring(a2)]
end