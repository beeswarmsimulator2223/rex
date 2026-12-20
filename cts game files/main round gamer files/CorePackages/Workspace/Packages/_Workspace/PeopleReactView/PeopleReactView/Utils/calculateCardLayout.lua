-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.PeopleReactView.PeopleReactView.Utils.calculateCardLayout
-- Decompile time: 1.51 ms

local PeopleReactView = script:FindFirstAncestor("PeopleReactView")
local Constants = require(PeopleReactView.Constants)

return function(a1, a2, a3) -- Line: 5; upvalues: Constants (val); types: a1: number, a2: number, a3: number
    local v1 = math.clamp(math.floor(a2 / a1), Constants.PEOPLEPAGE.PEOPLE_CARDS.MIN_CARD_COLUMNS, Constants.PEOPLEPAGE.PEOPLE_CARDS.MAX_CARD_COLUMNS)
    local v2 = math.ceil(a3 * (v1 - 1) / v1)

    return math.floor(a2 / v1) - v2, v1
end