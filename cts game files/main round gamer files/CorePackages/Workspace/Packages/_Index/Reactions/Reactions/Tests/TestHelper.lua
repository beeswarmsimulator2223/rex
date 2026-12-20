-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.Reactions.Reactions.Tests.TestHelper
-- Decompile time: 7.12 ms

local Reactions = script:FindFirstAncestor("Reactions")
local Parent = Reactions.Parent
local Foundation = require(Parent.Foundation)
local FoundationImages = require(Parent.FoundationImages)
local React = require(Parent.React)
local Constants = require(Reactions.Constants)
local ReactRoblox = require(Parent.Dev.ReactRoblox)
local ReactTestingLibrary = require(Parent.Dev.ReactTestingLibrary)
local Rhodium = require(Parent.Dev.Rhodium)
local FoundationProvider = Foundation.FoundationProvider
local u31 = {}

function u31.withFoundation(a1, a2, a3)
    -- Line: 19
    -- upvalues: React (val), FoundationProvider (val), Foundation (val)
    -- types: a1: table, a2: userdata?
    return React.createElement(
        FoundationProvider,
        {theme = Foundation.Enums.Theme.Dark, overlayGui = a2, preferences = a3},
        a1
    )
end

function u31.render(a1, a2, a3)
    -- Line: 34
    -- upvalues: ReactRoblox (val), ReactTestingLibrary (val), u31 (val)
    -- types: a2: userdata?
    local u3 = nil
    ReactRoblox.act(function()
        -- Line: 36
        -- upvalues: u3 (ref), ReactTestingLibrary (upval), u31 (upval), a1 (val), a2 (val), a3 (val)
        local render = ReactTestingLibrary.render
        local v1 = {Subject = a1}
        u3 = render(
            u31.withFoundation(v1, a2, a3),
            if not a2 then nil else {container = a2}
        )
    end)

    return u3
end

local function TokenProbe(a1) -- Line: 47; upvalues: Foundation (val); types: a1: table
    a1.onTokens((Foundation.Hooks.useTokens()))
    return nil
end

function u31.getTokens() -- Line: 53; upvalues: u31 (val), React (val), TokenProbe (val)
    local u0 = nil
    u31.runWhileMounted(
        u31.withFoundation({
            Probe = React.createElement(
                TokenProbe,
                {
                    onTokens = function(a1) -- Line: 58; upvalues: u0 (ref)
                        u0 = a1
                    end,
                }
            ),
        }),
        function() -- Line: 63
        end
    )

    assert(u0 ~= nil, "expected FoundationProvider to provide tokens")

    return u0
end

function u31.createOverlayGui() -- Line: 69
    local ScreenGui = Instance.new("ScreenGui")
    ScreenGui.Name = "TestOverlay"
    ScreenGui.Parent = game:GetService("CoreGui")

    return ScreenGui
end

function u31.getExpectedReactionSprite(a1)
    -- Line: 77
    -- upvalues: Constants (val), FoundationImages (val)
    -- types: a1: string
    local v1 = FoundationImages.Images[Constants.ReactionIconMappings[a1]]
    return {Image = v1.Image, ImageRectOffset = v1.ImageRectOffset}
end

function u31.getReactionSprite(a1) -- Line: 86; types: a1: userdata
    return {Image = a1.Image, ImageRectOffset = a1.ImageRectOffset}
end

function u31.runWhileMounted(a1, a2) -- Line: 93; upvalues: ReactRoblox (val); types: a2: function
    local ScreenGui = Instance.new("ScreenGui")
    ScreenGui.Parent = game:GetService("CoreGui")
    local u13 = ReactRoblox.createRoot(ScreenGui)

    ReactRoblox.act(function() -- Line: 99; upvalues: u13 (val), a1 (val)
        u13:render(a1)
    end)

    local success, err = pcall(a2, ScreenGui)
    u13:unmount()
    ScreenGui:Destroy()

    if not success then
        error(err)
    end
end

function u31.findFirstInstance(a1, a2) -- Line: 113; types: a1: userdata, a2: table
    local err, success, v1

    for i, j in a1:GetDescendants() do
        v1 = true

        for k, n in a2 do
            success, err = pcall(function() -- Line: 117; upvalues: j (val), k (val)
                return j[k]
            end)

            if success and err == n then
                continue
            end

            v1 = false
            break
        end

        if v1 then
            return j
        end
    end

    return nil
end

function u31.countChildren(a1, a2, a3)
    -- Line: 132
    -- upvalues: u31 (val)
    -- types: a1: userdata, a2: string, a3: function?
    local v1 = u31.findFirstInstance(
        a1,
        {Name = a2}
    )

    if not v1 then
        return 0
    end

    local v2 = 0
    local v3 = a3

    for i, j in v1:GetChildren() do
        if v3 == nil or v3(j) then
            v2 = v2 + 1
        end
    end

    return v2
end

function u31.clickInstance(a1) -- Line: 146; upvalues: Rhodium (val); types: a1: userdata
    Rhodium.Element.new(a1):click()
    task.wait()
end

return u31