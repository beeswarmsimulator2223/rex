-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.SquadsCore.SquadsCore.Thunks.fetchActiveSquad
-- Decompile time: 1.82 ms

local SquadsCore = script:FindFirstAncestor("SquadsCore")
local Parent = SquadsCore.Parent
local NetworkingSquads = require(SquadsCore.Http.NetworkingSquads)
local Logger = require(Parent.Loggers).Logger
local Promise = require(Parent.Promise)
local u20 = Logger.new(Logger, "SquadsCore")

return function() -- Line: 11; upvalues: NetworkingSquads (val), u20 (val), Promise (val)
    return function(a1) -- Line: 12; upvalues: NetworkingSquads (upval), u20 (upval), Promise (upval)
        return (a1:dispatch(
            (NetworkingSquads.GetSquadActive.API({}))
        )):catch(function(a1) -- Line: 13; upvalues: u20 (upval), Promise (upval)
            u20:warning("Error fetching active squad: {}", if not a1.StatusCode then -1 else a1.StatusCode)
            return Promise.reject(a1)
        end)
    end
end