-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.GameDetailRodux.GameDetailRodux.GetGameNameAndDescription
-- Decompile time: 1.81 ms

local Parent = script:FindFirstAncestor("GameDetailRodux").Parent
local Promise = require(Parent.Promise)
local Url = (require(Parent.Http)).Url
local u13 = {}

return function(a1, a2) -- Line: 10; upvalues: u13 (val), Url (val), Promise (val)
    if u13[a2] then
        return u13[a2]
    end

    u13[a2] = ((a1(string.format("%sv1/games?universeIds=%s", Url.GAME_URL, (tostring(a2))), "GET")):andThen(
        function(a1) -- Line: 16; upvalues: Promise (upval)
            if not a1.responseBody or not a1.responseBody.data then
                Promise.reject("Unexpected response when fetching game name")
            end

            local v1 = a1.responseBody.data[1]

            if not v1 or not v1.name then
                Promise.reject("Unexpected response when fetching game name, no game info")
            end

            return Promise.resolve({
                Name = v1.name,
                Description = v1.description or "",
                Created = v1.created,
            })
        end,
        function(a1) -- Line: 32; upvalues: Promise (upval)
            return Promise.reject(a1)
        end
    ))

    return u13[a2]
end