-- Script path: game:GetService("ReplicatedStorage").Commands
-- Decompile time: 1.50 ms

return {
    {
        name = "Attack",
        key = "1",
        commands = {
            {display = "Attack the A point!", key = "1"},
            {display = "Attack the B point!", key = "2"},
            {display = "Attack the C point!", key = "3"},
            {display = "Attack the D point!", key = "4", urgent = true},
            {display = "Flank left!", key = "5"},
            {display = "Flank right!", key = "6"},
        },
    },
    {
        name = "Defend",
        key = "2",
        commands = {
            {display = "Defend the A point!", key = "1"},
            {display = "Defend the B point!", key = "2"},
            {display = "Defend the C point!", key = "3"},
            {display = "Attack the D point!", key = "4", urgent = true},
            {display = "Fall back!", key = "5"},
            {display = "Watch our flanks!", key = "6"},
            {display = "They're in our spawn!", key = "7", urgent = true},
        },
    },
    {
        name = "Answer",
        key = "3",
        commands = {
            {display = "Affirmative!", key = "1"},
            {display = "Never!", key = "2"},
            {display = "Tufffffffff", key = "3"},
            {display = "Thank you!", key = "4"},
            {display = "Sorry!", key = "5"},
            {display = "Good shot!", key = "6"},
            {display = "Yessssssssss", key = "7"},
            {display = "Nice landing!", key = "8"},
        },
    },
    {
        name = "Support",
        key = "4",
        commands = {
            {display = "I'm out of ammo!", key = "1", urgent = false},
            {display = "I need repairs!", key = "2"},
            {display = "Cover me!", key = "3"},
        },
    },
    {
        name = "Directives",
        key = "5",
        directive = true,
        commands = {
            {display = "{target}, behind you!", key = "1", urgent = true},
            {display = "Follow me, {target}!", key = "2"},
            {display = "{target}, on me!", key = "3", urgent = false},
        },
    },
    {
        name = "Urgent",
        key = "6",
        commands = {
            {display = "Bingo fuel, RTB!", key = "1", urgent = true},
            {display = "TAKING FIRE, NEED BACKUP!", key = "2", urgent = true},
        },
    },
    {
        name = "Vehicle",
        key = "7",
        commands = {
            {
                display = "Reloading, {sec}s remaining",
                menuLabel = "Reloading",
                dynamic = "reload",
                key = "1",
            },
            {
                display = "Repairing, {sec}s remaining",
                menuLabel = "Repairing",
                dynamic = "repair",
                key = "2",
            },
        },
    },
}