-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.GenericChallenges.GenericChallenges.Middleware.Challenges.Common.mountNativeChallenge
-- Decompile time: 2.40 ms

local Parent = script:FindFirstAncestor("GenericChallenges").Parent
local CoreGui = game:GetService("CoreGui")

require(Parent.React)

local ReactRoblox = require(Parent.ReactRoblox)

local function defaultShutdownGame() -- Line: 11
    game:Shutdown()
end

local function defaultMount(a1, a2) -- Line: 15; upvalues: ReactRoblox (val); types: a2: userdata
    local u7 = ReactRoblox.createRoot(Instance.new("Folder"))
    u7:render((ReactRoblox.createPortal(a1, a2)))

    return function() -- Line: 22; upvalues: u7 (val)
        u7:unmount()
    end
end

local u19 = {}

return function(a1)
    -- Line: 55
    -- upvalues: u19 (val), defaultShutdownGame (val), CoreGui (val), defaultMount (val)
    -- types: a1: table
    local challengeId = a1.challengeId

    if u19[challengeId] then
        return
    end

    u19[challengeId] = true
    local shutdownGame = a1.shutdownGame

    if not shutdownGame then
        shutdownGame = defaultShutdownGame
    end

    local container = a1.container

    if not container then
        container = CoreGui
    end

    local mount = a1.mount
        or function(a1) -- Line: 65; upvalues: defaultMount (upval), container (val)
            return (defaultMount(a1, container))
        end

    local function u15() -- Line: 71
    end

    local success, err = pcall(
        mount,
        (a1.render(function()
            -- Line: 72
            -- upvalues: u19 (upval), challengeId (val), u15 (ref), a1 (val), shutdownGame (val)
            u19[challengeId] = nil
            u15()

            if a1.shutdownOnTeardown then
                shutdownGame()
            end
        end))
    )

    if not success then
        u19[challengeId] = nil
        error(err)
    end

    u15 = err
end