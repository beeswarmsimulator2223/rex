-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.ExpChat.ExpChat.Timer
-- Decompile time: 1.11 ms

local Parent = (script:FindFirstAncestor("ExpChat")).Parent
local Promise = require(Parent.Promise)
local u9 = {}
u9.__index = u9

function u9.new(a1) -- Line: 7; upvalues: u9 (val)
    return (setmetatable(
        {goalTime = a1},
        u9
    ))
end

function u9.start(a1) -- Line: 15; upvalues: Promise (val)
    a1:stop()

    a1.promise = Promise.delay(a1.goalTime)

    return a1.promise
end

function u9:stop() -- Line: 24
    if self.promise then
        self.promise:cancel()
    end
end

return u9