-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.Home.Home.HomeSortDetailPage.isHomeSortDetailSortIncluded
-- Decompile time: 1.30 ms

local Parent = (script:FindFirstAncestor("Home")).Parent
local FFlagLuaAppSduiHomePageSupport = (require(Parent.SharedFlags)).FFlagLuaAppSduiHomePageSupport
local v1 = game:DefineFastString("SduiHomeSortDetailExcludedTopicIds", "100000000, 300000000, 600000000, 100000010")
local v2 = game:DefineFastString("SduiHomeSortDetailSupportedInputDataTypes", "experience_carousel")
local u22 = {}
local u23 = {}

if FFlagLuaAppSduiHomePageSupport then
    for i in v1:gmatch("([^,%s]+)") do
        u22[i] = true
    end

    for j in v2:gmatch("([^,%s]+)") do
        u23[j] = true
    end
end

return function(a1, a2) -- Line: 22; upvalues: u22 (val), u23 (val)
    local v1 = false

    if a1 ~= nil then
        v1 = false

        if a2 ~= nil then
            v1 = false

            if u22[tostring(a1)] ~= true then
                v1 = u23[tostring(a2)] == true
            end
        end
    end

    return v1
end