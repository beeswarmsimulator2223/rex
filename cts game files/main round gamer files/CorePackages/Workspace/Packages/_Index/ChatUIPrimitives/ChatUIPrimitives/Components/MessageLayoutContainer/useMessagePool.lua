-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.ChatUIPrimitives.ChatUIPrimitives.Components.MessageLayoutContainer.useMessagePool
-- Decompile time: 9.57 ms

local ChatUIPrimitives = script:FindFirstAncestor("ChatUIPrimitives")
local Parent = ChatUIPrimitives.Parent
local React = require(Parent.React)
local Signals = require(Parent.Signals)
local SignalsExperimental = require(Parent.SignalsExperimental)
local useStableSignal = require(ChatUIPrimitives.Hooks.useStableSignal)

return function(a1)
    -- Line: 66
    -- upvalues: React (val), useStableSignal (val), SignalsExperimental (val), Signals (val)
    -- types: a1: table
    local u4 = React.useRef({})
    local u8 = React.useRef({})
    local u12 = React.useRef(0)
    local u14 = a1.maxSlots or 50
    local u18 = React.useRef(a1.createSlotElement)
    u18.current = a1.createSlotElement
    local v1, u23 = useStableSignal({})

    local function publishChildrenFromCache() -- Line: 86; upvalues: u4 (val), u8 (val), u23 (val)
        local v1 = {}

        for i, j in u4.current do
            v1[j.stableKey] = j.element
        end

        for k, n in u8.current do
            v1[n.stableKey] = n.element
        end

        u23(v1)
    end

    local function rebuildElementsFromFactory()
        -- Line: 103
        -- upvalues: u18 (val), u4 (val), u8 (val), publishChildrenFromCache (val)
        local v1
        local current = u18.current

        for i, j in u4.current do
            v1 = {getMessageId = j.getMessageId, getLayoutOrder = j.getLayoutOrder}
            j.element = current(v1)
        end

        for k, n in u8.current do
            v1 = {getMessageId = n.getMessageId, getLayoutOrder = n.getLayoutOrder}
            n.element = current(v1)
        end

        publishChildrenFromCache()
    end

    local function reconcile(a1)
        -- Line: 137
        -- upvalues: SignalsExperimental (upval), u4 (val), u8 (val), u14 (val), u12 (val), Signals (upval), u18 (val)
        -- upvalues: publishChildrenFromCache (val)
        -- types: a1: table
        SignalsExperimental.batch(function()
            -- Line: 138
            -- upvalues: u4 (upval), u8 (upval), a1 (val), u14 (upval), u12 (upval), Signals (upval), u18 (upval)
            -- upvalues: publishChildrenFromCache (upval)
            local v1, v2, v3, v4, v5, v6, v7
            local current = u4.current
            local current_2 = u8.current
            local v8 = false
            local v9 = #a1
            local v10 = math.max(1, v9 - u14 + 1)
            local v11 = {}

            for i = v10, v9 do
                v11[a1[i]] = true
            end

            for j, k in current do
                if not v11[j] then
                    k.setMessageId(nil)

                    current_2[#current_2 + 1] = k
                    current[j] = nil
                end
            end

            for n = v10, v9 do
                v7 = a1[n]

                if not current[v7] then
                    if not (#current_2 > 0) then
                        v2 = u12
                        v2.current = v2.current + 1
                        v2 = "slot-" .. u12.current
                        v3, v4 = Signals.createSignal(v7)
                        v5, v6 = Signals.createSignal(0)
                        v1 = {
                            stableKey = v2,
                            getMessageId = v3,
                            setMessageId = v4,
                            getLayoutOrder = v5,
                            setLayoutOrder = v6,
                            element = u18.current({getMessageId = v3, getLayoutOrder = v5}),
                        }
                        v8 = true
                    else
                        v1 = current_2[#current_2]
                        current_2[#current_2] = nil

                        v1.setMessageId(v7)
                    end

                    current[v7] = v1
                end
            end

            local v12 = 0

            for m = v10, v9 do
                v1 = current[a1[m]]

                if v1 ~= nil then
                    v2 = v1.getLayoutOrder(false)

                    if v2 <= v12 then
                        v1.setLayoutOrder(v12 + 1)
                    end

                    v12 = v2
                end
            end

            if v8 then
                publishChildrenFromCache()
            end
        end)
    end

    local v2 = React.useRef(false)

    if not v2.current then
        v2.current = true
        local u34 = a1.messageIdsSignal()

        SignalsExperimental.batch(function()
            -- Line: 138
            -- upvalues: u4 (val), u8 (val), u34 (val), u14 (val), u12 (val), Signals (upval), u18 (val)
            -- upvalues: publishChildrenFromCache (val)
            local v1, v2, v3, v4, v5, v6, v7
            local current = u4.current
            local current_2 = u8.current
            local v8 = false
            local v9 = #u34
            local v10 = math.max(1, v9 - u14 + 1)
            local v11 = {}

            for i = v10, v9 do
                v11[u34[i]] = true
            end

            for j, k in current do
                if not v11[j] then
                    k.setMessageId(nil)

                    current_2[#current_2 + 1] = k
                    current[j] = nil
                end
            end

            for n = v10, v9 do
                v7 = u34[n]

                if not current[v7] then
                    if not (#current_2 > 0) then
                        u12.current = u12.current + 1
                        v2 = "slot-" .. u12.current
                        v3, v4 = Signals.createSignal(v7)
                        v5, v6 = Signals.createSignal(0)
                        v1 = {
                            stableKey = v2,
                            getMessageId = v3,
                            setMessageId = v4,
                            getLayoutOrder = v5,
                            setLayoutOrder = v6,
                            element = u18.current({getMessageId = v3, getLayoutOrder = v5}),
                        }
                        v8 = true
                    else
                        v1 = current_2[#current_2]
                        current_2[#current_2] = nil

                        v1.setMessageId(v7)
                    end

                    current[v7] = v1
                end
            end

            local v12 = 0

            for m = v10, v9 do
                v1 = current[u34[m]]

                if v1 ~= nil then
                    v2 = v1.getLayoutOrder(false)

                    if v2 <= v12 then
                        v1.setLayoutOrder(v12 + 1)
                    end

                    v12 = v2
                end
            end

            if v8 then
                publishChildrenFromCache()
            end
        end)
    end

    local useEffect = React.useEffect
    local v3 = {a1.messageIdsSignal, u23, u14}

    useEffect(
        function()
            -- Line: 234
            -- upvalues: Signals (upval), a1 (val), SignalsExperimental (upval), u4 (val), u8 (val), u14 (val)
            -- upvalues: u12 (val), u18 (val), publishChildrenFromCache (val)
            return (Signals.createEffect(function(a1_2)
                -- Line: 235
                -- upvalues: a1 (upval), SignalsExperimental (upval), u4 (upval), u8 (upval), u14 (upval), u12 (upval)
                -- upvalues: Signals (upval), u18 (upval), publishChildrenFromCache (upval)
                local u4_2 = a1.messageIdsSignal(a1_2)
                SignalsExperimental.batch(function()
                    -- Line: 138
                    -- upvalues: u4 (upval), u8 (upval), u4_2 (val), u14 (upval), u12 (upval), Signals (upval)
                    -- upvalues: u18 (upval), publishChildrenFromCache (upval)
                    local v1, v2, v3, v4, v5, v6, v7
                    local current = u4.current
                    local current_2 = u8.current
                    local v8 = false
                    local v9 = #u4_2
                    local v10 = math.max(1, v9 - u14 + 1)
                    local v11 = {}

                    for i = v10, v9 do
                        v11[u4_2[i]] = true
                    end

                    for j, k in current do
                        if not v11[j] then
                            k.setMessageId(nil)

                            current_2[#current_2 + 1] = k
                            current[j] = nil
                        end
                    end

                    for n = v10, v9 do
                        v7 = u4_2[n]

                        if not current[v7] then
                            if not (#current_2 > 0) then
                                v2 = u12
                                v2.current = v2.current + 1
                                v2 = "slot-" .. u12.current
                                v3, v4 = Signals.createSignal(v7)
                                v5, v6 = Signals.createSignal(0)
                                v1 = {
                                    stableKey = v2,
                                    getMessageId = v3,
                                    setMessageId = v4,
                                    getLayoutOrder = v5,
                                    setLayoutOrder = v6,
                                    element = u18.current({getMessageId = v3, getLayoutOrder = v5}),
                                }
                                v8 = true
                            else
                                v1 = current_2[#current_2]
                                current_2[#current_2] = nil

                                v1.setMessageId(v7)
                            end

                            current[v7] = v1
                        end
                    end

                    local v12 = 0

                    for m = v10, v9 do
                        v1 = current[u4_2[m]]

                        if v1 ~= nil then
                            v2 = v1.getLayoutOrder(false)

                            if v2 <= v12 then
                                v1.setLayoutOrder(v12 + 1)
                            end

                            v12 = v2
                        end
                    end

                    if v8 then
                        publishChildrenFromCache()
                    end
                end)
            end))
        end,
        v3
    )

    local u58 = React.useRef(false)
    local useEffect_2 = React.useEffect
    local v4 = {a1.createSlotElement}

    useEffect_2(
        function() -- Line: 248; upvalues: u58 (val), rebuildElementsFromFactory (val)
            if not u58.current then
                u58.current = true
                return
            end

            rebuildElementsFromFactory()
        end,
        v4
    )

    return v1
end