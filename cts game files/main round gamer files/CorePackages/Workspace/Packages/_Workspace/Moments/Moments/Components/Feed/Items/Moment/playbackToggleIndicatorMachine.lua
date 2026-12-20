-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.Moments.Moments.Components.Feed.Items.Moment.playbackToggleIndicatorMachine
-- Decompile time: 2.14 ms

return function(a1, a2) -- Line: 63; types: a1: table, a2: table
    local u2 = "hidden"
    local u3 = nil

    local function clearTimer() -- Line: 71; upvalues: u3 (ref)
        if u3 ~= nil then
            u3()

            u3 = nil
        end
    end

    local function onExitElapsed() -- Line: 78; upvalues: u3 (ref), u2 (ref), a2 (val)
        u3 = nil
        u2 = "hidden"

        a2.setMounted(false)
    end

    local function beginExit() -- Line: 85; upvalues: u3 (ref), u2 (ref), a2 (val), a1 (val), onExitElapsed (val)
        u3 = nil
        u2 = "exiting"

        a2.animate("exit")

        u3 = a2.schedule(a1.exitDurationMs, onExitElapsed)
    end

    local function armDwell() -- Line: 93; upvalues: u3 (ref), a2 (val), a1 (val), beginExit (val)
        if u3 ~= nil then
            u3()

            u3 = nil
        end

        u3 = a2.schedule(a1.dwellMs, beginExit)
    end

    return {
        notifyUserToggle = function() -- Line: 99; upvalues: u2 (ref), a2 (val), u3 (ref), a1 (val), beginExit (val)
            if u2 == "hidden" then
                u2 = "shown"
                a2.setMounted(true)
                a2.animate("enter")
            elseif u2 == "exiting" then
                u2 = "shown"
                a2.animate("enter")
            end

            if u3 ~= nil then
                u3()

                u3 = nil
            end

            u3 = a2.schedule(a1.dwellMs, beginExit)
        end,
        getPhase = function() -- Line: 121; upvalues: u2 (ref)
            return u2
        end,
        dispose = function() -- Line: 115; upvalues: u3 (ref)
            if u3 ~= nil then
                u3()

                u3 = nil
            end
        end,
    }
end