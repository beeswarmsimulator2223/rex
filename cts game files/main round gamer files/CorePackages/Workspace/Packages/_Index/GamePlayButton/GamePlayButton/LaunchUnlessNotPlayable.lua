-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.GamePlayButton.GamePlayButton.LaunchUnlessNotPlayable
-- Decompile time: 2.45 ms

local GamePlayButton = script:FindFirstAncestor("GamePlayButton")
local Parent = GamePlayButton.Parent
local FetchGamePlayabilityAndProductInfo = require(Parent.GameDetailRodux).FetchGamePlayabilityAndProductInfo
local GetFFlagLuaAppFetchPlayabilityKillSwitch = require(GamePlayButton.Flags.GetFFlagLuaAppFetchPlayabilityKillSwitch)
local u14 = {}

return function(a1, a2, a3, a4)
    -- Line: 16
    -- upvalues: u14 (val), GetFFlagLuaAppFetchPlayabilityKillSwitch (val), FetchGamePlayabilityAndProductInfo (val)
    -- types: a2: string, a3: function, a4: function
    return function(a1_2)
        -- Line: 22
        -- upvalues: a2 (val), a4 (val), a3 (val), u14 (upval), GetFFlagLuaAppFetchPlayabilityKillSwitch (upval)
        -- upvalues: FetchGamePlayabilityAndProductInfo (upval), a1 (val)
        local function routeByPlayability() -- Line: 23; upvalues: a1_2 (val), a2 (upval), a4 (upval), a3 (upval)
            local v1 = a1_2:getState().PlayabilityStatus[a2]

            if v1 and v1.isPlayable == false then
                a4()
                return
            end

            a3()
        end

        local function settle() -- Line: 32; upvalues: u14 (upval), a2 (upval), a1_2 (val), a4 (upval), a3 (upval)
            u14[a2] = nil
            local v1 = a1_2:getState().PlayabilityStatus[a2]

            if v1 and v1.isPlayable == false then
                a4()
                return
            end

            a3()
        end

        if u14[a2] then
            return
        end

        if a1_2:getState().PlayabilityStatus[a2] ~= nil then
            local v1 = a1_2:getState().PlayabilityStatus[a2]

            if v1 and v1.isPlayable == false then
                a4()
                return
            end

            a3()

            return
        end

        if GetFFlagLuaAppFetchPlayabilityKillSwitch() then
            a3()
            return
        end

        u14[a2] = true
        local v2 = a2

        ;(a1_2:dispatch((FetchGamePlayabilityAndProductInfo.Fetch(a1, v2)))):andThen(settle, settle)
    end
end