-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.EditProfileBackground.EditProfileBackground.Components.DisplayBackground.useAvatarCrossfade
-- Decompile time: 2.60 ms

local Parent = (script:FindFirstAncestor("EditProfileBackground")).Parent
local React = require(Parent.React)
local AvatarCrossfadeTimeline = require(script.Parent.AvatarCrossfadeTimeline)
local RunService = game:GetService("RunService")

return function(a1)
    -- Line: 20
    -- upvalues: RunService (val), React (val), AvatarCrossfadeTimeline (val)
    -- types: a1: table
    local runService = a1.runService

    if not runService then
        runService = RunService
    end

    local isRevealed = a1.isRevealed
    local isReducedMotion = a1.isReducedMotion
    local v1, u10 = React.useBinding(1)
    local v2, u15 = React.useBinding(1)
    local v3, u20 = React.useState(true)
    local u24 = React.useRef(0)
    local u28 = React.useRef(nil)
    local v4 = {isRevealed, isReducedMotion, runService}

    React.useEffect(
        function()
            -- Line: 31
            -- upvalues: isRevealed (val), u28 (val), u24 (val), u10 (val), u20 (val), runService (val)
            -- upvalues: AvatarCrossfadeTimeline (upval), isReducedMotion (val), u15 (val)
            if not isRevealed then
                u24.current = 0
                u28.current = nil

                u10(1)
                u20(true)
            elseif u28.current == nil then
                u28.current = u24.current
            end

            local u16 = nil
            u16 = runService.RenderStepped:Connect(function(a1)
                -- Line: 44
                -- upvalues: u24 (upval), AvatarCrossfadeTimeline (upval), u28 (upval), isReducedMotion (upval)
                -- upvalues: u10 (upval), u15 (upval), u16 (ref), u20 (upval)
                -- types: a1: number
                local v1 = u24
                v1.current = v1.current + a1
                v1 = AvatarCrossfadeTimeline.sample(u24.current, u28.current, isReducedMotion)

                u10(v1.avatarTransparency)
                u15(v1.standInTransparency)

                if v1.isSettled then
                    u16:Disconnect()
                    u20(false)
                end
            end)

            return function() -- Line: 54; upvalues: u16 (ref)
                u16:Disconnect()
            end
        end,
        v4
    )

    return {avatarTransparency = v1, standInTransparency = v2, isStandInShown = v3}
end