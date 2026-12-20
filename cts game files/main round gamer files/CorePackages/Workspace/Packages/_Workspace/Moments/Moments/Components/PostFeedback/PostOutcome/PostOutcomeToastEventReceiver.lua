-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.Moments.Moments.Components.PostFeedback.PostOutcome.PostOutcomeToastEventReceiver
-- Decompile time: 2.31 ms

local Moments = script:FindFirstAncestor("Moments")
local Parent = Moments.Parent
local ExperienceService = require(Parent.ExperienceService).ExperienceService
local React = require(Parent.React)
local useMomentsTabIsVisible = require(Moments.Hooks.useMomentsTabIsVisible)
local sendrPostOutcomeToast = require(script.Parent.sendrPostOutcomeToast)

return function()
    -- Line: 11
    -- upvalues: React (val), useMomentsTabIsVisible (val), ExperienceService (val), sendrPostOutcomeToast (val)
    local u3 = React.useRef(false)
    u3.current = useMomentsTabIsVisible()

    React.useEffect(
        function() -- Line: 16; upvalues: ExperienceService (upval), sendrPostOutcomeToast (upval), u3 (val)
            local u0 = false
            local u5 = ExperienceService:RegisterForExperienceJoin(function() -- Line: 18; upvalues: u0 (ref)
                u0 = true
            end)
            local u10 = ExperienceService:RegisterForExperienceLeave(function() -- Line: 21; upvalues: u0 (ref)
                u0 = false
            end)
            local u14 = sendrPostOutcomeToast.listen(function(a1) -- Line: 25; upvalues: u0 (ref), u3 (upval)
                require(script.Parent.handlePostOutcomeToast)(
                    a1,
                    function() -- Line: 28; upvalues: u0 (upval), u3 (upval)
                        if u0 then
                            return "in_experience"
                        end

                        if not u3.current then
                            return "off_tab"
                        end

                        return nil
                    end
                )
            end)

            return function() -- Line: 38; upvalues: u14 (val), u5 (val), u10 (val)
                u14()

                if u5 then
                    u5:Disconnect()
                end

                if u10 then
                    u10:Disconnect()
                end
            end
        end,
        {}
    )

    return nil
end