-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.Moments.Moments.Components.Feed.immersiveChromeMachine
-- Decompile time: 6.49 ms

return function(a1, a2) -- Line: 74; types: a1: table, a2: table
    local now = a2.now
    local u3 = true
    local u4 = 0
    local u5 = nil
    local u6 = 0
    local u7 = true
    local u8 = false
    local u9 = false
    local u10 = false
    local u12 = now()
    local u13 = (-1 / 0)

    local function applyShow(a1)
        -- Line: 95
        -- upvalues: u10 (ref), u4 (ref), u12 (ref), now (val), u3 (ref), a2 (val)
        -- types: a1: string
        if u10 then
            return
        end

        u4 = 0
        u12 = now()

        if u3 then
            return
        end

        u3 = true
        a2.setChromeVisible(true, a1)
    end

    local function applyHide(a1)
        -- Line: 111
        -- upvalues: u3 (ref), u13 (ref), now (val), a2 (val)
        -- types: a1: string?
        if not u3 then
            return
        end

        u3 = false
        u13 = now()

        a2.setChromeVisible(false, a1 or "advance")
    end

    local function canHideAfter(a1_2)
        -- Line: 121
        -- upvalues: u9 (ref), u3 (ref), a1 (val), u8 (ref), u7 (ref), now (val), u12 (ref)
        -- types: a1_2: number
        if not u9 and u3 then
            if a1_2 < a1.hideAfterAdvances then
                return false
            end

            if u8 and not u7 and not a1.hideAwayFromPausedItem then
                return false
            end

            return a1.shownDwellMs <= now() - u12
        end

        return false
    end

    local function tryHide()
        -- Line: 138
        -- upvalues: u4 (ref), u9 (ref), u3 (ref), a1 (val), u8 (ref), u7 (ref), now (val), u12 (ref), u13 (ref)
        -- upvalues: a2 (val)
        if if u9 or not u3 or u4 < a1.hideAfterAdvances then
            false
        else
            if not u8 or u7 or a1.hideAwayFromPausedItem then
                a1.shownDwellMs <= now() - u12
            else
                false then
            if not u3 then
                return
            end

            u3 = false
            u13 = now()

            a2.setChromeVisible(false, "advance")
        end
    end

    return {
        onActiveUpdate = function(a1_2, a2_2, a3)
            -- Line: 177
            -- upvalues: u5 (ref), u7 (ref), u8 (ref), u6 (ref), u10 (ref), u4 (ref), u12 (ref), now (val), u3 (ref)
            -- upvalues: a2 (val), u9 (ref), a1 (val), u13 (ref)
            -- types: a1_2: number, a2_2: boolean, a3: boolean
            local v1 = u5

            if v1 == nil then
                u5 = a1_2
                u7 = a2_2
                u8 = a2_2

                return
            end

            local v2 = a1_2 - v1
            u5 = a1_2

            if v2 == 0 then
                if a3 then
                    return
                end

                if a2_2 then
                    local v3 = not u7 and u8
                    u7 = true
                    u8 = true

                    if v3 then
                        u12 = now()
                    end

                    return
                end

                if not u7 then
                    return
                end

                u7 = false

                if not u8 or u9 or now() - u13 < a1.hiddenCooldownMs or u10 then
                    return
                end

                u4 = 0
                u12 = now()

                if u3 then
                    return
                end

                u3 = true
                a2.setChromeVisible(true, "pause")

                return
            end

            if not (u6 > 0) or not (u6 <= a1_2) then
                if v2 == 1 then
                    u4 = u4 + 1

                    if (if u9 or not u3 or u4 < a1.hideAfterAdvances then
                            false
                        else
                            if not u8 or u7 or a1.hideAwayFromPausedItem then
                                a1.shownDwellMs <= now() - u12
                            else
                                false)
                        and u3 then
                        u3 = false
                        u13 = now()

                        a2.setChromeVisible(false, "advance")
                    end
                elseif not (v2 < 0) then
                    u4 = 0
                elseif not u10 then
                    u4 = 0
                    u12 = now()

                    if not u3 then
                        u3 = true
                        a2.setChromeVisible(true, "reverse")
                    end
                end
            elseif not u10 then
                u4 = 0
                u12 = now()

                if not u3 then
                    u3 = true
                    a2.setChromeVisible(true, "endOfFeed")
                end
            end

            u8 = false
        end,
        setForceShow = function(a1)
            -- Line: 144
            -- upvalues: u9 (ref), u10 (ref), u4 (ref), u12 (ref), now (val), u3 (ref), a2 (val)
            -- types: a1: boolean
            if a1 == u9 then
                return
            end

            if a1 then
                if u10 then
                    return
                end

                u4 = 0
                u12 = now()

                if u3 then
                    return
                end

                u3 = true
                a2.setChromeVisible(true, "force")
            end
        end,
        setForceHide = function(a1)
            -- Line: 155
            -- upvalues: u10 (ref), u3 (ref), u13 (ref), now (val), a2 (val), u4 (ref), u12 (ref)
            -- types: a1: boolean
            if a1 == u10 then
                return
            end

            u10 = a1

            if u10 then
                if not u3 then
                    return
                end

                u3 = false
                u13 = now()

                a2.setChromeVisible(false, "force")

                return
            end

            if u10 then
                return
            end

            u4 = 0
            u12 = now()

            if u3 then
                return
            end

            u3 = true
            a2.setChromeVisible(true, "reveal")
        end,
        setCount = function(a1) -- Line: 168; upvalues: u6 (ref); types: a1: number
            u6 = a1
        end,
        reveal = function() -- Line: 255; upvalues: u10 (ref), u4 (ref), u12 (ref), now (val), u3 (ref), a2 (val)
            if u10 then
                return
            end

            u4 = 0
            u12 = now()

            if u3 then
                return
            end

            u3 = true
            a2.setChromeVisible(true, "reveal")
        end,
        willHideOnNextAdvance = function()
            -- Line: 265
            -- upvalues: u5 (ref), u6 (ref), u4 (ref), u9 (ref), u3 (ref), a1 (val), u8 (ref), u7 (ref), now (val)
            -- upvalues: u12 (ref)
            local v1 = (u5 or 1) + 1

            if u6 > 0 and u6 <= v1 then
                return false
            end

            local v2 = u4 + 1

            if not u9 and u3 then
                if v2 < a1.hideAfterAdvances then
                    return false
                end

                if u8 and not u7 and not a1.hideAwayFromPausedItem then
                    return false
                end

                return a1.shownDwellMs <= now() - u12
            end

            return false
        end,
        isVisible = function() -- Line: 273; upvalues: u3 (ref)
            return u3
        end,
    }
end