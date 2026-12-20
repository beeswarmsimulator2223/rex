-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.PeopleReactView.PeopleReactView.Utils.isPeoplePageCompact
-- Decompile time: 0.74 ms

local PeopleReactView = script:FindFirstAncestor("PeopleReactView")
local Constants = require(PeopleReactView.Constants)

return function(a1) -- Line: 7; upvalues: Constants (val); types: a1: number
    local v1 = false

    if a1 > 0 then
        v1 = (math.round(a1)) < Constants.PEOPLEPAGE.STACKED_ROW_MAX_WINDOW_WIDTH
    end

    return v1
end