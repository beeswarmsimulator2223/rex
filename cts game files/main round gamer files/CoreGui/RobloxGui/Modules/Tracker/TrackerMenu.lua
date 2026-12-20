-- Script path: game:GetService("CoreGui").RobloxGui.Modules.Tracker.TrackerMenu
-- Decompile time: 1.95 ms

local CorePackages = game:GetService("CorePackages")
local CoreGui = game:GetService("CoreGui")
local RobloxGui = CoreGui:WaitForChild("RobloxGui")
local Roact = require(CorePackages.Packages.Roact)
local TrackerPrompt = require(RobloxGui.Modules.Tracker.TrackerPrompt)
local u23 = {}
u23.__index = u23

function u23.showPrompt(a1, a2) -- Line: 20; upvalues: Roact (val), TrackerPrompt (val), CoreGui (val)
    if a1.trackerPrompt then
        Roact.update(
            a1.trackerPrompt,
            Roact.createElement(
                TrackerPrompt,
                {promptType = a2}
            )
        )
        return
    end

    a1.trackerPrompt = Roact.mount(
        Roact.createElement(
            TrackerPrompt,
            {promptType = a2}
        ),
        CoreGui,
        "RobloxTrackerPromptGui"
    )
end

function u23.new() -- Line: 39; upvalues: u23 (val)
    local v1 = {}
    setmetatable(v1, u23)

    return v1
end

return u23.new()