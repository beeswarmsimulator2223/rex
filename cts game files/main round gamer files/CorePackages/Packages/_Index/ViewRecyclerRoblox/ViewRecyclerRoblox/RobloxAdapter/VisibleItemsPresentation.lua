-- Script path: game:GetService("CorePackages").Packages._Index.ViewRecyclerRoblox.ViewRecyclerRoblox.RobloxAdapter.VisibleItemsPresentation
-- Decompile time: 3.50 ms

local FFlagViewRecyclerReact084 = require(script:FindFirstAncestor("ViewRecyclerRoblox").Flags).FFlagViewRecyclerReact084
local FFlagViewRecyclerReact08 = require(script:FindFirstAncestor("ViewRecyclerRoblox").Flags).FFlagViewRecyclerReact08
local ViewRecyclerRoblox = script:FindFirstAncestor("ViewRecyclerRoblox")

require(ViewRecyclerRoblox.Parent.ViewRecycler)

return {
    new = function(a1)
        -- Line: 23
        -- upvalues: FFlagViewRecyclerReact084 (val), FFlagViewRecyclerReact08 (val)
        -- types: a1: function
        local u1 = true
        local u2 = false
        local u3 = nil
        local u7 = setmetatable(
            {},
            {__mode = "k"}
        )

        local function check() -- Line: 31; upvalues: u3 (ref), u1 (ref), u2 (ref), u7 (val), a1 (val)
            local v1 = u3

            if u1 and not u2 and v1 ~= nil then
                local index
                local visibleRange = v1.visibleRange

                if visibleRange.lastIndex < visibleRange.firstIndex then
                    return
                end

                local v2 = 0

                for i, j in v1.mountedViews do
                    index = j.state.index

                    if index ~= nil
                        and visibleRange.firstIndex <= index
                        and index <= visibleRange.lastIndex then
                        if u7[j.itemView] ~= j.state.assignment then
                            return
                        end

                        v2 = v2 + 1
                    end
                end

                if v2 <= visibleRange.lastIndex - visibleRange.firstIndex then
                    return
                end

                u1 = false
                local v3 = a1()

                if v3 ~= nil then
                    v3(
                        table.freeze({visibleRange = visibleRange})
                    )
                end
            end
        end

        return {
            rearm = function() -- Line: 61; upvalues: u1 (ref)
                u1 = true
            end,
            present = function(a1, a2, a3)
                -- Line: 64
                -- upvalues: u2 (ref), FFlagViewRecyclerReact084 (upval), FFlagViewRecyclerReact08 (upval), u3 (ref)
                -- upvalues: u1 (ref), check (val)
                local v1, v2
                u2 = true

                if not FFlagViewRecyclerReact084 then
                    v1 = nil
                    v2 = nil

                    if not FFlagViewRecyclerReact08 then
                        a3()
                    else
                        local success_2, err_2 = pcall(a3)
                        v1 = success_2
                        v2 = err_2
                    end
                else
                    local success, err = pcall(a3)
                    v1 = success
                    v2 = err
                end

                u2 = false
                u3 = a1

                if if not FFlagViewRecyclerReact084 then FFlagViewRecyclerReact08 else not v1 then
                    if FFlagViewRecyclerReact084 or not v1 then
                        error(v2, 0)
                    end
                end

                if a2 == 0 then
                    u1 = true
                    return
                end

                check()
            end,
            presentationChanged = function(a1, a2) -- Line: 95; upvalues: u7 (val), check (val)
                u7[a1] = a2
                check()
            end,
        }
    end,
}