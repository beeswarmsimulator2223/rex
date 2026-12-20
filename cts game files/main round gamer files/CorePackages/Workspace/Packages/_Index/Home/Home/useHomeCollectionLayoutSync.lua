-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.Home.Home.useHomeCollectionLayoutSync
-- Decompile time: 0.65 ms

local Home = script:FindFirstAncestor("Home")
local Parent = Home.Parent
local React = require(Parent.React)
local startHomeCollectionLayoutSync = require(Home.startHomeCollectionLayoutSync)
local FFlagEnableHomePageSduiPrefetch = (require(Parent.SharedFlags)).FFlagEnableHomePageSduiPrefetch

return function()
    -- Line: 11
    -- upvalues: React (val), FFlagEnableHomePageSduiPrefetch (val), startHomeCollectionLayoutSync (val)
    React.useEffect(
        function()
            -- Line: 12
            -- upvalues: FFlagEnableHomePageSduiPrefetch (upval), startHomeCollectionLayoutSync (upval)
            if not FFlagEnableHomePageSduiPrefetch then
                return
            end

            return startHomeCollectionLayoutSync()
        end,
        {}
    )
end