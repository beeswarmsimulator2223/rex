-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.SearchResults.SearchResults.SduiSearchResultsPage.createSearchResultsVideoAutoplayWinnerLine
-- Decompile time: 5.17 ms

local CollectionService = game:GetService("CollectionService")
local Parent = script:FindFirstAncestor("SearchResults").Parent
local VideoUtils = require(Parent.VideoUtils)
local ReadingOrderPosition = VideoUtils.ReadingOrderPosition
local ViewportAutoplayAnchorTileTag = VideoUtils.ViewportAutoplayAnchorTileTag
local FIntLuaAppVideoAutoplayWinnerLineOffsetFromTopBarPx = require(Parent.SharedFlags).FIntLuaAppVideoAutoplayWinnerLineOffsetFromTopBarPx
local u26 = (game:DefineFastInt("LuaAppVideoAutoplayWinnerLineTieMarginTenthsPx", 5)) / 10

local function getFirstTwoAnchors(a1, a2)
    -- Line: 22
    -- upvalues: CollectionService (val), ViewportAutoplayAnchorTileTag (val), ReadingOrderPosition (val)
    -- types: a1: userdata, a2: number
    local AbsolutePosition, AbsoluteSize, v1
    local v2 = nil
    local v3 = nil
    local v4 = nil
    local v5 = nil
    local v6, v7 = a1, a2

    for i, j in CollectionService:GetTagged(ViewportAutoplayAnchorTileTag) do
        if j:IsA("GuiObject") and j:IsDescendantOf(v6) then
            AbsolutePosition = j.AbsolutePosition
            AbsoluteSize = j.AbsoluteSize

            if not (AbsoluteSize.X <= 0) and not (AbsoluteSize.Y <= 0) then
                v1 = ReadingOrderPosition.get(AbsolutePosition.Y, AbsolutePosition.X, AbsoluteSize.Y, v7)

                if v3 == nil or v1 < v3 then
                    v4 = v2
                    v5 = v3
                    v2 = j
                    v3 = v1
                elseif v5 == nil or v1 < v5 then
                    v4 = j
                    v5 = v1
                end
            end
        end
    end

    return v2, v3, v4, v5
end

return function()
    -- Line: 58
    -- upvalues: getFirstTwoAnchors (val), u26 (val), FIntLuaAppVideoAutoplayWinnerLineOffsetFromTopBarPx (val)
    local u0 = nil
    local u1 = nil
    local u2 = nil
    local u3 = nil

    return function(a1, a2)
        -- Line: 64
        -- upvalues: u0 (ref), u3 (ref), u1 (ref), u2 (ref), getFirstTwoAnchors (upval), u26 (upval)
        -- upvalues: FIntLuaAppVideoAutoplayWinnerLineOffsetFromTopBarPx (upval)
        -- types: a2: userdata
        local v1 = math.max(a1.max.X - a1.min.X, 1)
        local v2 = a2:IsA("ScrollingFrame") and a2.CanvasPosition.Y == 0

        if not v2 then
            if v1 == u0 and u3 ~= nil and u1 ~= nil and u1:IsDescendantOf(a2) then
                if u2 ~= nil and not u2:IsDescendantOf(a2) then
                    return nil
                end

                return u3 - a1.min.Y
            end

            return nil
        end

        u0 = nil
        u1 = nil
        u2 = nil
        u3 = nil
        local v3, v4, v5, v6 = getFirstTwoAnchors(a2, v1)

        if v3 ~= nil and v4 ~= nil then
            local v7

            if a1.max.Y
                < (if v5 == nil or v6 == nil or v3.Parent ~= v5.Parent then
                    math.min(v3.AbsolutePosition.Y + v3.AbsoluteSize.Y / 2, a1.min.Y + FIntLuaAppVideoAutoplayWinnerLineOffsetFromTopBarPx)
                else
                    (v4 + v6) / 2 - u26) then
                return nil
            end

            u0 = v1
            u1 = v3
            u2 = v5
            u3 = v7

            return v7 - a1.min.Y
        end

        return nil
    end
end