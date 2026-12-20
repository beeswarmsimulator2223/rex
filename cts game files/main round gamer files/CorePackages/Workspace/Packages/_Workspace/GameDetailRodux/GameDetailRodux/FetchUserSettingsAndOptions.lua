-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.GameDetailRodux.GameDetailRodux.FetchUserSettingsAndOptions
-- Decompile time: 1.52 ms

local GameDetailRodux = script:FindFirstAncestor("GameDetailRodux")
local GetUserSettingsAndOptions = require(GameDetailRodux.GameDetails.GetUserSettingsAndOptions)
local Parent = GameDetailRodux.Parent
local Promise = require(Parent.Promise)

return function(a1) -- Line: 7; upvalues: GetUserSettingsAndOptions (val), Promise (val)
    return (GetUserSettingsAndOptions(a1)):andThen(
        function(a1) -- Line: 8; upvalues: Promise (upval)
            local responseBody = a1.responseBody

            if not responseBody then
                Promise.reject("Unexpected response when fetching user settings and options")
            end

            return Promise.resolve(responseBody)
        end,
        function(a1) -- Line: 16; upvalues: Promise (upval)
            return Promise.reject(a1)
        end
    )
end