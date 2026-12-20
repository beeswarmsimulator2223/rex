-- Script path: game:GetService("CoreGui").RobloxGui.Modules.Settings.Pages.PlayerProfile
-- Decompile time: 0.77 ms

local RobloxGui = (game:GetService("CoreGui")).RobloxGui
local ReactPageFactory = require(RobloxGui.Modules.Settings.ReactPageFactory)
local PlayerProfileContainer = require(script.PlayerProfileContainer)

function createPlayerProfilePage() -- Line: 9; upvalues: ReactPageFactory (val), PlayerProfileContainer (val)
    local v1 = ReactPageFactory:createNewPage("PlayerProfile")
    v1:setPage(PlayerProfileContainer)

    return v1
end

return createPlayerProfilePage()