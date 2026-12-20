-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.GameDetail.GameDetail.ExperienceDetailsPage.useEdpFunctionallyReadyLogger
-- Decompile time: 1.68 ms

local Parent = script:FindFirstAncestor("GameDetail").Parent
local React = require(Parent.React)
local useSelector = require(Parent.RoactUtils).Hooks.RoactRodux.useSelector
local FetchGamePlayButtonData = require(Parent.GamePlayButton).FetchGamePlayButtonData

require(Parent.SduiSharedUtilities)

local Milestone = (require(Parent.TimeToInteractiveTracker)).TimeToInteractiveTracker.Milestone
local PageGate = require(Parent.PageGate)
local FFlagEDPTTIParityDefinitions = (require(Parent.SharedFlags)).FFlagEDPTTIParityDefinitions

return function(a1, a2)
    -- Line: 20
    -- upvalues: useSelector (val), FetchGamePlayButtonData (val), PageGate (val), React (val), Milestone (val)
    -- upvalues: FFlagEDPTTIParityDefinitions (val)
    -- types: a2: string?
    local u4 = useSelector(function(a1) -- Line: 21; upvalues: a2 (val), FetchGamePlayButtonData (upval)
        if a2 then
            return FetchGamePlayButtonData.IsLoading(a1, a2)
        end

        return true
    end)
    local u12 = nil

    if PageGate.FFlagEnablePLTPrefetchCallbacks then
        u12 = React.useRef(false)
    end

    local v1 = {u4, a2, a1}
    React.useEffect(
        function()
            -- Line: 38
            -- upvalues: u4 (val), a2 (val), a1 (val), Milestone (upval), FFlagEDPTTIParityDefinitions (upval)
            -- upvalues: PageGate (upval), u12 (ref)
            if not u4 and a2 and a1.trackOnce then
                a1.trackOnce(Milestone.FunctionallyReady)

                if FFlagEDPTTIParityDefinitions then
                    local markPlayButtonReady = a1.markPlayButtonReady

                    if markPlayButtonReady then
                        markPlayButtonReady()
                    end
                end

                if PageGate.FFlagEnablePLTPrefetchCallbacks and u12 and not u12.current then
                    u12.current = true
                    PageGate.signal(PageGate.Page.ExperienceDetail, PageGate.Milestone.FunctionallyReady)
                end
            end
        end,
        v1
    )
end