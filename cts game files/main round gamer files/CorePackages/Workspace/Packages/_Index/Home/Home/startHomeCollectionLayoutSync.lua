-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.Home.Home.startHomeCollectionLayoutSync
-- Decompile time: 1.90 ms

local Home = script:FindFirstAncestor("Home")
local Parent = Home.Parent
local Signals = require(Parent.Signals)
local CollectionViews = require(Parent.CollectionViews)
local Display = require(Parent.Display)
local measureHomeCollectionLayout = require(Home.measureHomeCollectionLayout)
local writeHomePageSduiCollectionLayout = require(Home.writeHomePageSduiCollectionLayout)

return function()
    -- Line: 16
    -- upvalues: CollectionViews (val), Display (val), Signals (val), measureHomeCollectionLayout (val)
    -- upvalues: writeHomePageSduiCollectionLayout (val)
    local u3 = CollectionViews.getMainCollectionLayoutStore(false)
    local u7 = Display.GetDisplayStore(false)
    local u11 = Signals.createComputed(function(a1)
        -- Line: 22
        -- upvalues: u3 (val), u7 (val), measureHomeCollectionLayout (upval)
        u3.getContainerWidth(a1)
        u3.getIsContainerMeasured(a1)
        u7.getViewportSize(a1)
        u7.getTopBarHeight(a1)

        local v1 = measureHomeCollectionLayout()

        if v1 then
            return v1.rows_above_fold
        end

        return nil
    end)
    local u12 = false

    return (Signals.createEffect(function(a1)
        -- Line: 32
        -- upvalues: u11 (val), u3 (val), u12 (ref), measureHomeCollectionLayout (upval)
        -- upvalues: writeHomePageSduiCollectionLayout (upval)
        local v1 = u11(a1)
        u3.getNumItemsForAllCategories(a1)

        if v1 ~= nil and not u12 then
            u12 = true
            task.delay(
                1,
                function()
                    -- Line: 41
                    -- upvalues: u12 (upval), measureHomeCollectionLayout (upval)
                    -- upvalues: writeHomePageSduiCollectionLayout (upval)
                    u12 = false
                    local v1 = measureHomeCollectionLayout()

                    if v1 then
                        writeHomePageSduiCollectionLayout(v1)
                    end
                end
            )
        end
    end))
end