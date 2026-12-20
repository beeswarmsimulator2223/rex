-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.Songbird.Songbird.Components.ProgressCountdown
-- Decompile time: 2.19 ms

local Songbird = script:FindFirstAncestor("Songbird")
local Cryo = require(Songbird.Parent.Cryo)
local React = require(Songbird.Parent.React)
local Foundation = require(Songbird.Parent.Foundation)
local useCallback = React.useCallback
local u18 = {counterType = "Remaining"}

local function secondsToHHM(a1) -- Line: 24; types: a1: number
    local v1 = math.floor(a1 / 3600)
    local v2 = math.floor(a1 % 3600 / 60)
    local v3 = a1 % 60

    if v1 > 0 then
        return string.format("%i:%02i:%02i", v1, v2, v3)
    end

    return string.format("%i:%02i", v2, v3)
end

return function(a1)
    -- Line: 36
    -- upvalues: Cryo (val), u18 (val), useCallback (val), secondsToHHM (val), React (val), Foundation (val)
    -- types: a1: table
    local u6 = Cryo.Dictionary.join(u18, a1)
    return React.createElement(
        Foundation.Text,
        {
            tag = {
                ["auto-xy text-label-medium content-muted"] = true,
                ["align-x-right"] = u6.counterType == "Remaining",
            },
            Text = u6.timePosition:map(
                (useCallback(
                    function(a1) -- Line: 39; upvalues: u6 (val), secondsToHHM (upval); types: a1: number
                        if u6.counterType ~= "Remaining" then
                            return secondsToHHM((math.ceil(a1)))
                        end

                        local v1 = math.floor(u6.timeLength - a1)

                        return "-" .. secondsToHHM(v1)
                    end,
                    {u6.timeLength}
                ))
            ),
            LayoutOrder = u6.LayoutOrder,
        }
    )
end