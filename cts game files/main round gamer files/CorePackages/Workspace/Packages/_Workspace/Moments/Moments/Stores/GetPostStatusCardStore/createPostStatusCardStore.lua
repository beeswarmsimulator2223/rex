-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.Moments.Moments.Stores.GetPostStatusCardStore.createPostStatusCardStore
-- Decompile time: 6.83 ms

local Parent = script:FindFirstAncestor("Moments").Parent
require(Parent.MomentsTypes)

local SharedFlags = require(Parent.SharedFlags)
local Signals = require(Parent.Signals)

return function() -- Line: 76; upvalues: Signals (val), SharedFlags (val)
    local u3, u4 = Signals.createSignal({})
    local u5 = {}
    local u6 = {}
    local u7 = {}
    local u8 = {}
    local u12 = if not SharedFlags.FFlagMomentsPostFeedbackListener then nil else {}
    local u13 = {}
    local u14 = {}
    local u15 = {}
    local u16 = nil

    local function forgetCardFields(a1) -- Line: 89; upvalues: u16 (ref); types: a1: string
        if u16 ~= nil then
            u16[a1] = nil
        end
    end

    local function add(a1)
        -- Line: 95
        -- upvalues: u13 (ref), SharedFlags (upval), u16 (ref), u14 (ref), u5 (ref), u6 (ref), u12 (ref), u3 (val)
        -- upvalues: u4 (val)
        -- types: a1: table
        if u13[a1.id] then
            return
        end

        u13[a1.id] = true

        if SharedFlags.FFlagMomentsPostFeedbackListener then
            local id = a1.id

            if u16 ~= nil then
                u16[id] = nil
            end
        end

        if a1.cardType == "Live" then
            u14[a1.id] = true
        end

        u5[a1.id] = nil
        u6[a1.id] = nil

        if SharedFlags.FFlagMomentsPostFeedbackListener and u12 ~= nil and u12[a1.id] then
            return
        end

        local v1 = table.clone(u3(false))
        table.insert(v1, 1, a1)
        u4(v1)
    end

    local function dismiss(a1) -- Line: 177; upvalues: u3 (val), u4 (val); types: a1: string
        local v1 = {}

        for i, j in u3(false) do
            if j.id ~= a1 then
                table.insert(v1, j)
            end
        end

        u4(v1)
    end

    return {
        getCards = u3,
        add = add,
        markUploading = function(a1) -- Line: 116; upvalues: u13 (ref), u6 (ref); types: a1: string
            if not u13[a1] then
                u6[a1] = true
            end
        end,
        isUploading = function(a1) -- Line: 122; upvalues: u6 (ref); types: a1: string
            return u6[a1] == true
        end,
        awaitLiveCard = function(a1) -- Line: 126; upvalues: u6 (ref), u13 (ref), u5 (ref); types: a1: string
            u6[a1] = nil

            if not u13[a1] then
                u5[a1] = true
            end
        end,
        isAwaitingLiveCard = function(a1) -- Line: 133; upvalues: u5 (ref); types: a1: string
            return u5[a1] == true
        end,
        setCardFields = function(a1) -- Line: 137; upvalues: u16 (ref); types: a1: table
            local v1 = u16 or {}
            v1[a1.id] = a1
            u16 = v1
        end,
        getCardFields = function(a1) -- Line: 143; upvalues: u16 (ref); types: a1: string
            if u16 ~= nil then
                return u16[a1]
            end

            return nil
        end,
        markToastHiddenFor = function(a1) -- Line: 147; upvalues: u7 (ref); types: a1: string
            u7[a1] = true
        end,
        hadToastHidden = function(a1) -- Line: 151; upvalues: u7 (ref); types: a1: string
            return u7[a1] == true
        end,
        markToastProbablySpentFor = function(a1) -- Line: 155; upvalues: u8 (ref); types: a1: string
            u8[a1] = true
        end,
        hadToastProbablySpent = function(a1) -- Line: 159; upvalues: u8 (ref); types: a1: string
            return u8[a1] == true
        end,
        markToastSeenFor = function(a1) -- Line: 187; upvalues: u12 (ref), u15 (ref), u3 (val), dismiss (val); types: a1: string
            if u12 == nil then
                return "none"
            end

            u12[a1] = true

            if u15[a1] then
                return "kept"
            end

            for i, j in u3(false) do
                if j.id == a1 then
                    dismiss(a1)
                    return "removed"
                end
            end

            return "none"
        end,
        stopAwaitingLiveCard = function(a1, a2)
            -- Line: 163
            -- upvalues: u6 (ref), SharedFlags (upval), u16 (ref), u5 (ref), u7 (ref), add (val)
            -- types: a1: string, a2: table?
            u6[a1] = nil

            if SharedFlags.FFlagMomentsPostFeedbackListener and u16 ~= nil then
                u16[a1] = nil
            end

            if not u5[a1] then
                return
            end

            u5[a1] = nil

            if a2 ~= nil and u7[a1] then
                add(a2)
            end
        end,
        dismiss = dismiss,
        hasHadLiveCard = function(a1) -- Line: 204; upvalues: u14 (ref); types: a1: string
            return u14[a1] == true
        end,
        hasHadCard = function(a1) -- Line: 208; upvalues: u13 (ref); types: a1: string
            return u13[a1] == true
        end,
        markShown = function(a1) -- Line: 212; upvalues: u15 (ref); types: a1: string
            if u15[a1] then
                return false
            end

            u15[a1] = true

            return true
        end,
        reset = function()
            -- Line: 220
            -- upvalues: u5 (ref), u6 (ref), u7 (ref), u8 (ref), u12 (ref), SharedFlags (upval), u13 (ref), u14 (ref)
            -- upvalues: u15 (ref), u16 (ref), u4 (val)
            u5 = {}
            u6 = {}
            u7 = {}
            u8 = {}
            u12 = if not SharedFlags.FFlagMomentsPostFeedbackListener then nil else {}
            u13 = {}
            u14 = {}
            u15 = {}
            u16 = nil

            u4({})
        end,
    }
end