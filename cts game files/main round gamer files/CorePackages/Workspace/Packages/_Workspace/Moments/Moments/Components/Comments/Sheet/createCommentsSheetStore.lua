-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.Moments.Moments.Components.Comments.Sheet.createCommentsSheetStore
-- Decompile time: 2.83 ms

local Parent = script:FindFirstAncestor("Moments").Parent
local Signals = require(Parent.Signals)
local FFlagMomentsComments = (require(Parent.SharedFlags)).FFlagMomentsComments

require(script.Parent.Parent.createCommentsRecommendationSession)

local CommentsSheetSnapPoints = require(script.Parent.CommentsSheetSnapPoints)
require(script.Parent.getCommentsVideoLift)
require(script.Parent.Parent.createCommentsAnalyticsSession)

return function() -- Line: 51; upvalues: Signals (val), FFlagMomentsComments (val), CommentsSheetSnapPoints (val)
    local v1, u4 = Signals.createSignal(false)
    local u8, u9 = Signals.createSignal(nil)
    local u13, u14 = Signals.createSignal(0)
    local v2, u19 = Signals.createSignal(true)
    local v3, u24 = Signals.createSignal(nil)
    local v4, u29 = Signals.createSignal(false)
    local u30 = nil
    local u31 = nil
    local u32 = nil

    return {
        getIsOpen = v1,
        getFeedItemId = u8,
        getOpenSessionId = u13,
        getIsListScrollingEnabled = v2,
        getVideoLift = v3,
        getIsExpanded = v4,
        getRecommendationSession = function(a1, a2) -- Line: 138; upvalues: u8 (val), u13 (val), u30 (ref); types: a1: string, a2: number
            if u8(false) == a1 and u13(false) == a2 then
                return u30
            end

            return nil
        end,
        getAnalyticsSession = function(a1, a2) -- Line: 144; upvalues: u8 (val), u13 (val), u31 (ref); types: a1: string, a2: number
            if u8(false) == a1 and u13(false) == a2 then
                return u31
            end

            return nil
        end,
        getTarget = function(a1, a2) -- Line: 150; upvalues: u8 (val), u13 (val), u32 (ref); types: a1: string, a2: number
            if u8(false) == a1 and u13(false) == a2 then
                return u32
            end

            return nil
        end,
        open = function(a1, a2, a3, a4)
            -- Line: 65
            -- upvalues: FFlagMomentsComments (upval), u31 (ref), u30 (ref), u32 (ref), u9 (val), u14 (val), u13 (val)
            -- upvalues: u19 (val), u24 (val), u29 (val), u4 (val)
            -- types: a1: string, a4: table?
            if FFlagMomentsComments then
                if u31 ~= nil then
                    u31.finishView("replaced")
                end

                u31 = a3

                if u31 ~= nil then
                    u31.open()
                end
            end

            if FFlagMomentsComments then
                if u30 ~= nil then
                    u30.finishView()
                end

                u30 = a2
            end

            u32 = a4
            u9(a1)
            u14(u13(false) + 1)
            u19(true)
            u24(nil)
            u29(false)
            u4(true)
        end,
        close = function(a1)
            -- Line: 95
            -- upvalues: FFlagMomentsComments (upval), u31 (ref), u30 (ref), u32 (ref), u29 (val), u4 (val)
            if FFlagMomentsComments and u31 ~= nil then
                u31.finishView(a1 or "closed")
            end

            if FFlagMomentsComments and u30 ~= nil then
                u30.finishView()
            end

            u32 = nil
            u29(false)
            u4(false)
        end,
        reset = function()
            -- Line: 108
            -- upvalues: FFlagMomentsComments (upval), u31 (ref), u30 (ref), u32 (ref), u4 (val), u9 (val), u14 (val)
            -- upvalues: u13 (val), u19 (val), u24 (val), u29 (val)
            if FFlagMomentsComments and u31 ~= nil then
                u31.cancel()

                u31 = nil
            end

            if FFlagMomentsComments and u30 ~= nil then
                u30.cancel()

                u30 = nil
            end

            u32 = nil
            u4(false)
            u9(nil)
            u14(u13(false) + 1)
            u19(true)
            u24(nil)
            u29(false)
        end,
        setSnapPointIndex = function(a1)
            -- Line: 126
            -- upvalues: u19 (val), CommentsSheetSnapPoints (upval), u29 (val)
            -- types: a1: number
            u19(a1 == #CommentsSheetSnapPoints)
            u29(a1 == #CommentsSheetSnapPoints)
        end,
        setVideoLift = u24,
    }
end