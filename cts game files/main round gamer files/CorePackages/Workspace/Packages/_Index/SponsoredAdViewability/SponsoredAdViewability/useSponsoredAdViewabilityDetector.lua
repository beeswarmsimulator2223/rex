-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.SponsoredAdViewability.SponsoredAdViewability.useSponsoredAdViewabilityDetector
-- Decompile time: 6.32 ms

local Parent = script:FindFirstAncestor("SponsoredAdViewability").Parent
local React = require(Parent.React)
local useViewportBounds = require(Parent.ViewportUtils).useViewportBounds
local SponsoredAdViewabilityDetector = require(script.Parent.SponsoredAdViewabilityDetector)
local sponsoredAdViewabilityTelemetry = require(script.Parent.sponsoredAdViewabilityTelemetry)

return function(a1, a2, a3)
    -- Line: 16
    -- upvalues: useViewportBounds (val), React (val), SponsoredAdViewabilityDetector (val)
    -- upvalues: sponsoredAdViewabilityTelemetry (val)
    -- types: a1: userdata?, a2: string?, a3: table?
    local u4 = useViewportBounds()
    local u8 = React.useRef(nil)

    if u8.current == nil then
        u8.current = SponsoredAdViewabilityDetector.new({
            onSessionStart = sponsoredAdViewabilityTelemetry.logSponsoredAdLoad,
            onMilestone = sponsoredAdViewabilityTelemetry.logSponsoredAdViewableImpression,
            onVideoProgress = sponsoredAdViewabilityTelemetry.logSponsoredAdVideoProgress,
            onUnload = sponsoredAdViewabilityTelemetry.logSponsoredAdUnload,
        })
    end

    local v1 = {u4}
    React.useEffect(
        function() -- Line: 34; upvalues: u8 (val), u4 (val)
            local current = u8.current

            if current ~= nil then
                current:setViewportBounds(u4)
            end
        end,
        v1
    )

    v1 = {a1}
    React.useEffect(
        function() -- Line: 44; upvalues: u8 (val), a1 (val)
            local current = u8.current

            if current == nil then
                return
            end

            current:setSurfaceScope(a1)

            if a1 == nil then
                return
            end

            current:start()

            return function() -- Line: 57; upvalues: current (val)
                current:reset()
            end
        end,
        v1
    )

    v1 = {a3}
    React.useEffect(
        function() -- Line: 62; upvalues: a3 (val), u8 (val)
            if a3 == nil then
                return
            end

            local current = u8.current

            if current == nil then
                return
            end

            local u3 = {}
            local v1 = a3.OnHide:Connect(function() -- Line: 72; upvalues: current (val)
                current:pause()
            end)
            local OnUnhide = a3.OnUnhide
            u3[1] = v1
            u3[2] = OnUnhide:Connect(function() -- Line: 75; upvalues: current (val)
                current:resume()
            end)

            return function() -- Line: 79; upvalues: u3 (val)
                for i, j in u3 do
                    j:Disconnect()
                end
            end
        end,
        v1
    )

    local u48 = React.useRef(a2)
    local v2 = {a2}

    React.useEffect(
        function() -- Line: 90; upvalues: u8 (val), u48 (val), a2 (val)
            local current = u8.current
            local current_2 = u48.current
            u48.current = a2

            if current ~= nil and current_2 ~= nil and current_2 ~= a2 then
                current:onFeedRefresh()
            end
        end,
        v2
    )
end