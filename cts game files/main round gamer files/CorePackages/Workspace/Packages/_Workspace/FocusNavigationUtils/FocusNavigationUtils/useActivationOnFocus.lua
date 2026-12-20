-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.FocusNavigationUtils.FocusNavigationUtils.useActivationOnFocus
-- Decompile time: 10.74 ms

local Parent = script:FindFirstAncestor("FocusNavigationUtils").Parent
local React = require(Parent.React)
local ReactFocusNavigation = require(Parent.ReactFocusNavigation)
local PendingActivationOnFocus = require(script.Parent.PendingActivationOnFocus)
local u17 = nil
local u18 = nil

return function(a1, a2, a3, a4, a5, a6, a7)
    -- Line: 17
    -- upvalues: React (val), ReactFocusNavigation (val), u17 (ref), u18 (ref), PendingActivationOnFocus (val)
    -- types: a1: boolean, a2: table, a3: function?, a4: function?, a5: function?, a6: boolean?, a7: number?
    local u8 = a3 ~= nil
    local u11 = a6 == true
    local u16 = if a7 == nil then nil else if not (a7 > 0) then nil else a7
    local u24 = React.useRef(a3)
    local u32 = React.useRef(a4)
    local u40 = React.useRef(a5)
    u24.current = a3
    u32.current = a4
    u40.current = a5
    local u45 = React.useContext(ReactFocusNavigation.FocusNavigationContext)
    local v1 = {a1, u8, u11, u16, u45, a2}

    React.useEffect(
        function()
            -- Line: 42
            -- upvalues: a1 (val), u8 (val), u45 (val), u40 (val), u11 (val), u17 (upval), u18 (upval)
            -- upvalues: PendingActivationOnFocus (upval), u24 (val), a2 (val), u32 (val), u16 (val)
            if a1 and u8 and u45 then
                local u3 = {}

                local function getIdentity() -- Line: 49; upvalues: u40 (upval)
                    local current = u40.current

                    if current then
                        return (current())
                    end

                    return nil
                end

                local function isAlreadyActivated(a1, a2) -- Line: 54; upvalues: u11 (upval), u17 (upval), u18 (upval)
                    local v1 = not u11

                    if v1 then
                        v1 = false

                        if u17 == a1 then
                            v1 = u18 == a2
                        end
                    end

                    return v1
                end

                local function isOwnPendingActivation()
                    -- Line: 60
                    -- upvalues: PendingActivationOnFocus (upval), u3 (val)
                    local v1 = PendingActivationOnFocus.get()
                    local v2 = false

                    if v1 ~= nil then
                        v2 = v1.owner == u3
                    end

                    return v2
                end

                local function commitActivation(a1, a2)
                    -- Line: 65
                    -- upvalues: u11 (upval), u17 (upval), u18 (upval), u24 (upval)
                    if not u11 then
                        u17 = a1
                        u18 = a2
                    end

                    local current = u24.current

                    if current then
                        current()
                    end
                end

                local u13 = u45.focusedGuiObject:subscribe(function(a1)
                    -- Line: 76
                    -- upvalues: a2 (upval), u32 (upval), PendingActivationOnFocus (upval), u11 (upval), u40 (upval)
                    -- upvalues: u17 (upval), u18 (upval), u16 (upval), u24 (upval), u3 (val)
                    local v1, v2
                    local current = a2.current
                    local current_2 = u32.current
                    local u8 = if not current_2 then current else current_2(current)

                    if u8 ~= nil and a1 == u8 then
                        PendingActivationOnFocus.cancel()

                        if not u11 then
                            local current_3 = u40.current
                            v1 = if not current_3 then nil else current_3()
                        else
                            v1 = nil
                        end

                        v2 = not u11

                        if v2 then
                            v2 = false

                            if u17 == u8 then
                                v2 = u18 == v1
                            end
                        end

                        if v2 then
                            return
                        end

                        if u16 ~= nil then
                            PendingActivationOnFocus.set({
                                owner = u3,
                                thread = task.delay(
                                    u16,
                                    function()
                                        -- Line: 104
                                        -- upvalues: PendingActivationOnFocus (upval), u40 (upval), u8 (val)
                                        -- upvalues: u11 (upval), u17 (upval), u18 (upval), u24 (upval)
                                        PendingActivationOnFocus.set(nil)

                                        local current = u40.current
                                        local v1 = if not current then nil else current()
                                        local v2 = not u11

                                        if v2 then
                                            v2 = false

                                            if u17 == u8 then
                                                v2 = u18 == v1
                                            end
                                        end

                                        if v2 then
                                            return
                                        end

                                        if not u11 then
                                            u17 = u8
                                            u18 = v1
                                        end

                                        local current_2 = u24.current

                                        if current_2 then
                                            current_2()
                                        end
                                    end
                                ),
                                activate = function()
                                    -- Line: 94
                                    -- upvalues: u40 (upval), u8 (val), u11 (upval), u17 (upval), u18 (upval)
                                    -- upvalues: u24 (upval)
                                    local current = u40.current
                                    local v1 = if not current then nil else current()
                                    local v2 = not u11

                                    if v2 then
                                        v2 = false

                                        if u17 == u8 then
                                            v2 = u18 == v1
                                        end
                                    end

                                    if v2 then
                                        return nil
                                    end

                                    if not u11 then
                                        u17 = u8
                                        u18 = v1
                                    end

                                    local current_2 = u24.current

                                    if current_2 then
                                        current_2()
                                    end

                                    return v1
                                end,
                            })
                            return
                        end

                        if not u11 then
                            u17 = u8
                            u18 = v1
                        end

                        local current_4 = u24.current

                        if current_4 then
                            current_4()
                        end

                        return
                    end

                    v2 = PendingActivationOnFocus.get()
                    v1 = false

                    if v2 ~= nil then
                        v1 = v2.owner == u3
                    end

                    if v1 then
                        if a1 == nil then
                            PendingActivationOnFocus.cancel()
                            return
                        end

                        local u66 = PendingActivationOnFocus.get()
                        task.defer(function() -- Line: 120; upvalues: PendingActivationOnFocus (upval), u66 (val)
                            if PendingActivationOnFocus.get() == u66 then
                                PendingActivationOnFocus.flush()
                            end
                        end)
                    end
                end)

                return function() -- Line: 128; upvalues: u13 (val), PendingActivationOnFocus (upval), u3 (val)
                    u13:unsubscribe()

                    local v1 = PendingActivationOnFocus.get()
                    local v2 = false

                    if v1 ~= nil then
                        v2 = v1.owner == u3
                    end

                    if v2 then
                        PendingActivationOnFocus.cancel()
                    end
                end
            end

            return function() -- Line: 44
            end
        end,
        v1
    )
end