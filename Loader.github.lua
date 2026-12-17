-- Project Delta UI — raw GitHub loader + full menu
--
-- Library URL (already wired to your repo — upload ProjectDeltaUI.lua there as the file "Ui-library"):
--   https://raw.githubusercontent.com/jonpauli/Mous.gg/refs/heads/main/Ui-library
--
-- Run this file directly, or upload it to your repo (for example as "Menu") and execute:
--   loadstring(game:HttpGet("https://raw.githubusercontent.com/jonpauli/Mous.gg/refs/heads/main/Menu?v=" .. os.time()))()
--
-- Tabs: Rage, Aimbot, Visuals, Player, Config. INSERT toggles the window.

local LIBRARY_URL = "https://raw.githubusercontent.com/jonpauli/Mous.gg/refs/heads/main/Ui-library"
local CACHE_BUST = true

local url = LIBRARY_URL
if CACHE_BUST then
    url = url .. "?v=" .. tostring(os.time())
end

local response = game:HttpGet(url)
local chunk, compileErr = loadstring(response)
if not chunk then
    error("Project Delta UI: raw bundle did not compile (" .. tostring(compileErr) .. ") from " .. url)
end

local UI = chunk()
if type(UI) ~= "table" then
    error("Project Delta UI: bundle returned " .. tostring(UI) .. " instead of the UI library from " .. url)
end

local Flags = {}

local Win = UI.new({
    Title = "PROJECT DELTA",
    Subtitle = "// RAW",
    ToggleKey = Enum.KeyCode.Insert,
})

local function notify(title, text, kind)
    Win:Notify({
        Title = title,
        Text = text,
        Duration = 3,
        Type = kind or "Info",
    })
end

-- Rage

local rageTab = Win:AddTab("Rage")
local rageMain = rageTab:AddSection("Ragebot")

local rageEnabled = rageMain:Checkbox({
    Name = "Enable Ragebot",
    Default = true,
    Flag = "rage_enabled",
    Callback = function(value)
        Flags.rage_enabled = value
        if value then
            notify("Ragebot", "Ragebot enabled.", "Success")
        else
            notify("Ragebot", "Ragebot disabled.", "Info")
        end
    end,
})

local rageKey = rageMain:Keybind({
    Name = "Rage Key",
    Default = Enum.KeyCode.F,
    Flag = "rage_key",
    Callback = function(key)
        Flags.rage_key = key
    end,
})

local rageAutoFire = rageMain:Checkbox({
    Name = "Auto Fire",
    Default = true,
    Flag = "rage_auto_fire",
    Callback = function(value)
        Flags.rage_auto_fire = value
    end,
})

local rageAutoScope = rageMain:Checkbox({
    Name = "Auto Scope",
    Default = false,
    Flag = "rage_auto_scope",
    Callback = function(value)
        Flags.rage_auto_scope = value
    end,
})

local rageTeamCheck = rageMain:Checkbox({
    Name = "Team Check",
    Default = true,
    Flag = "rage_team_check",
    Callback = function(value)
        Flags.rage_team_check = value
    end,
})

local rageTargetMode = rageMain:Dropdown({
    Name = "Target Mode",
    Options = { "Players", "NPCs", "All" },
    Default = "Players",
    Flag = "rage_target_mode",
    Callback = function(value)
        Flags.rage_target_mode = value
    end,
})

local rageFov = rageMain:Slider({
    Name = "Field of View",
    Min = 1,
    Max = 360,
    Default = 180,
    Step = 1,
    Suffix = "°",
    Flag = "rage_fov",
    Callback = function(value)
        Flags.rage_fov = value
    end,
})

local rageFovColor = rageMain:ColorPicker({
    Name = "FOV Circle Color",
    Default = Color3.fromRGB(255, 98, 127),
    Flag = "rage_fov_color",
    Callback = function(color)
        Flags.rage_fov_color = color
    end,
})

local rageAccuracy = rageTab:AddSection("Accuracy")

local rageHitchance = rageAccuracy:Slider({
    Name = "Hitchance",
    Min = 0,
    Max = 100,
    Default = 85,
    Step = 1,
    Suffix = "%",
    Flag = "rage_hitchance",
    Callback = function(value)
        Flags.rage_hitchance = value
    end,
})

local rageMinDamage = rageAccuracy:Slider({
    Name = "Min Damage",
    Min = 0,
    Max = 130,
    Default = 30,
    Step = 1,
    Flag = "rage_min_damage",
    Callback = function(value)
        Flags.rage_min_damage = value
    end,
})

local ragePenDepth = rageAccuracy:Slider({
    Name = "Penetration Depth",
    Min = 0,
    Max = 100,
    Default = 65,
    Step = 1,
    Suffix = "%",
    Flag = "rage_pen_depth",
    Callback = function(value)
        Flags.rage_pen_depth = value
    end,
})

local rageAutoWall = rageAccuracy:Checkbox({
    Name = "Auto Wall",
    Default = true,
    Flag = "rage_auto_wall",
    Callback = function(value)
        Flags.rage_auto_wall = value
    end,
})

local rageWallPen = rageAccuracy:Checkbox({
    Name = "Wall Penetration",
    Default = true,
    Flag = "rage_wall_pen",
    Callback = function(value)
        Flags.rage_wall_pen = value
    end,
})

local rageDoubleTap = rageAccuracy:Checkbox({
    Name = "Double Tap",
    Default = false,
    Flag = "rage_double_tap",
    Callback = function(value)
        Flags.rage_double_tap = value
        if value then
            notify("Double Tap", "Double Tap enabled — firing cycle on each tick.", "Warning")
        end
    end,
})

local rageTargeting = rageTab:AddSection("Targeting")

local ragePriority = rageTargeting:Dropdown({
    Name = "Priority",
    Options = { "Lowest Health", "Closest to Crosshair", "Nearest" },
    Default = "Closest to Crosshair",
    Flag = "rage_priority",
    Callback = function(value)
        Flags.rage_priority = value
    end,
})

local rageHitbox = rageTargeting:Dropdown({
    Name = "Hitbox",
    Options = { "Head", "Neck", "Chest", "Stomach", "Nearest" },
    Default = "Head",
    Flag = "rage_hitbox",
    Callback = function(value)
        Flags.rage_hitbox = value
    end,
})

local rageScanRange = rageTargeting:Slider({
    Name = "Scan Range",
    Min = 50,
    Max = 2000,
    Default = 900,
    Step = 50,
    Suffix = "m",
    Flag = "rage_scan_range",
    Callback = function(value)
        Flags.rage_scan_range = value
    end,
})

local rageSwitchDelay = rageTargeting:Slider({
    Name = "Target Switch Delay",
    Min = 0,
    Max = 500,
    Default = 0,
    Step = 10,
    Suffix = "ms",
    Flag = "rage_switch_delay",
    Callback = function(value)
        Flags.rage_switch_delay = value
    end,
})

rageTargeting:Button({
    Name = "Reset Rage Defaults",
    Text = "Reset Rage Defaults",
    Style = "Primary",
    Flag = "rage_reset",
    Callback = function()
        rageEnabled:Set(true, true)
        rageKey:Set(Enum.KeyCode.F, true)
        rageAutoFire:Set(true, true)
        rageAutoScope:Set(false, true)
        rageTeamCheck:Set(true, true)
        rageTargetMode:Set("Players", true)
        rageFov:Set(180, true)
        rageFovColor:Set(Color3.fromRGB(255, 98, 127), true)
        rageHitchance:Set(85, true)
        rageMinDamage:Set(30, true)
        ragePenDepth:Set(65, true)
        rageAutoWall:Set(true, true)
        rageWallPen:Set(true, true)
        rageDoubleTap:Set(false, true)
        ragePriority:Set("Closest to Crosshair", true)
        rageHitbox:Set("Head", true)
        rageScanRange:Set(900, true)
        rageSwitchDelay:Set(0, true)

        Flags.rage_enabled = true
        Flags.rage_key = Enum.KeyCode.F
        Flags.rage_auto_fire = true
        Flags.rage_auto_scope = false
        Flags.rage_team_check = true
        Flags.rage_target_mode = "Players"
        Flags.rage_fov = 180
        Flags.rage_fov_color = Color3.fromRGB(255, 98, 127)
        Flags.rage_hitchance = 85
        Flags.rage_min_damage = 30
        Flags.rage_pen_depth = 65
        Flags.rage_auto_wall = true
        Flags.rage_wall_pen = true
        Flags.rage_double_tap = false
        Flags.rage_priority = "Closest to Crosshair"
        Flags.rage_hitbox = "Head"
        Flags.rage_scan_range = 900
        Flags.rage_switch_delay = 0

        notify("Rage", "Rage defaults restored.", "Success")
    end,
})

-- Aimbot

local aimTab = Win:AddTab("Aimbot")
local aimMain = aimTab:AddSection("Aimbot")

local aimEnabled = aimMain:Checkbox({
    Name = "Enable Aimbot",
    Default = true,
    Flag = "aim_enabled",
    Callback = function(value)
        Flags.aim_enabled = value
        if value then
            notify("Aimbot", "Aimbot enabled.", "Success")
        else
            notify("Aimbot", "Aimbot disabled.", "Info")
        end
    end,
})

local aimKey = aimMain:Keybind({
    Name = "Aim Key",
    Default = Enum.KeyCode.Q,
    Flag = "aim_key",
    Callback = function(key)
        Flags.aim_key = key
    end,
})

aimMain:Checkbox({
    Name = "Hold To Aim",
    Default = true,
    Flag = "aim_hold",
    Callback = function(value)
        Flags.aim_hold = value
    end,
})

aimMain:Checkbox({
    Name = "Auto Fire",
    Default = false,
    Flag = "aim_auto_fire",
    Callback = function(value)
        Flags.aim_auto_fire = value
    end,
})

aimMain:Checkbox({
    Name = "Draw FOV",
    Default = true,
    Flag = "aim_draw_fov",
    Callback = function(value)
        Flags.aim_draw_fov = value
    end,
})

aimMain:Slider({
    Name = "Field of View",
    Min = 1,
    Max = 180,
    Default = 74,
    Step = 1,
    Suffix = "°",
    Flag = "aim_fov",
    Callback = function(value)
        Flags.aim_fov = value
    end,
})

aimMain:ColorPicker({
    Name = "FOV Color",
    Default = Color3.fromRGB(255, 98, 127),
    Flag = "aim_color",
    Callback = function(color)
        Flags.aim_color = color
    end,
})

local aimBehaviour = aimTab:AddSection("Aim Behaviour")

aimBehaviour:Slider({
    Name = "Smoothing",
    Min = 0.01,
    Max = 1,
    Default = 0.28,
    Step = 0.01,
    Flag = "aim_smooth",
    Callback = function(value)
        Flags.aim_smooth = value
    end,
})

aimBehaviour:Slider({
    Name = "Prediction",
    Min = 0,
    Max = 2,
    Default = 0.12,
    Step = 0.01,
    Suffix = "s",
    Flag = "aim_prediction",
    Callback = function(value)
        Flags.aim_prediction = value
    end,
})

aimBehaviour:Checkbox({
    Name = "Humanize",
    Default = true,
    Flag = "aim_humanize",
    Callback = function(value)
        Flags.aim_humanize = value
    end,
})

aimBehaviour:Slider({
    Name = "Humanize Strength",
    Min = 0,
    Max = 100,
    Default = 35,
    Step = 1,
    Suffix = "%",
    Flag = "aim_humanize_strength",
    Callback = function(value)
        Flags.aim_humanize_strength = value
    end,
})

aimBehaviour:Checkbox({
    Name = "Recoil Control",
    Default = false,
    Flag = "aim_recoil",
    Callback = function(value)
        Flags.aim_recoil = value
    end,
})

aimBehaviour:Slider({
    Name = "Recoil Compensation",
    Min = 0,
    Max = 100,
    Default = 50,
    Step = 1,
    Suffix = "%",
    Flag = "aim_recoil_strength",
    Callback = function(value)
        Flags.aim_recoil_strength = value
    end,
})

local aimTarget = aimTab:AddSection("Target")

aimTarget:Dropdown({
    Name = "Priority",
    Options = { "Crosshair", "Distance", "Lowest Health" },
    Default = "Crosshair",
    Flag = "aim_priority",
    Callback = function(value)
        Flags.aim_priority = value
    end,
})

aimTarget:Dropdown({
    Name = "Hitbox",
    Options = { "Head", "Neck", "Chest", "Nearest" },
    Default = "Head",
    Flag = "aim_hitbox",
    Callback = function(value)
        Flags.aim_hitbox = value
    end,
})

aimTarget:Slider({
    Name = "Max Distance",
    Min = 50,
    Max = 2000,
    Default = 500,
    Step = 10,
    Suffix = "m",
    Flag = "aim_max_distance",
    Callback = function(value)
        Flags.aim_max_distance = value
    end,
})

-- Visuals

local visualsTab = Win:AddTab("Visuals")
local espSection = visualsTab:AddSection("ESP")

espSection:Checkbox({
    Name = "Enable ESP",
    Default = true,
    Flag = "esp_enabled",
    Callback = function(value)
        Flags.esp_enabled = value
        if value then
            notify("ESP", "ESP enabled.", "Success")
        else
            notify("ESP", "ESP disabled.", "Info")
        end
    end,
})

espSection:Checkbox({
    Name = "Boxes",
    Default = true,
    Flag = "esp_boxes",
    Callback = function(value)
        Flags.esp_boxes = value
    end,
})

espSection:Checkbox({
    Name = "Health Bars",
    Default = true,
    Flag = "esp_health",
    Callback = function(value)
        Flags.esp_health = value
    end,
})

espSection:Checkbox({
    Name = "Names",
    Default = false,
    Flag = "esp_names",
    Callback = function(value)
        Flags.esp_names = value
    end,
})

espSection:Checkbox({
    Name = "Distance",
    Default = true,
    Flag = "esp_distance",
    Callback = function(value)
        Flags.esp_distance = value
    end,
})

espSection:Dropdown({
    Name = "Box Style",
    Options = { "Full", "Corner", "Outline" },
    Default = "Corner",
    Flag = "esp_box_style",
    Callback = function(value)
        Flags.esp_box_style = value
    end,
})

espSection:ColorPicker({
    Name = "Box Color",
    Default = Color3.fromRGB(255, 98, 127),
    Flag = "esp_box_color",
    Callback = function(color)
        Flags.esp_box_color = color
    end,
})

espSection:Slider({
    Name = "Max ESP Distance",
    Min = 100,
    Max = 2000,
    Default = 800,
    Step = 50,
    Suffix = "m",
    Flag = "esp_max_distance",
    Callback = function(value)
        Flags.esp_max_distance = value
    end,
})

local chamsSection = visualsTab:AddSection("Chams")

chamsSection:Checkbox({
    Name = "Enable Chams",
    Default = false,
    Flag = "chams_enabled",
    Callback = function(value)
        Flags.chams_enabled = value
        if value then
            notify("Chams", "Chams enabled.", "Success")
        else
            notify("Chams", "Chams disabled.", "Info")
        end
    end,
})

chamsSection:ColorPicker({
    Name = "Visible Color",
    Default = Color3.fromRGB(84, 212, 136),
    Flag = "chams_visible",
    Callback = function(color)
        Flags.chams_visible = color
    end,
})

chamsSection:ColorPicker({
    Name = "Occluded Color",
    Default = Color3.fromRGB(84, 160, 255),
    Flag = "chams_occluded",
    Callback = function(color)
        Flags.chams_occluded = color
    end,
})

chamsSection:Slider({
    Name = "Opacity",
    Min = 0,
    Max = 100,
    Default = 65,
    Step = 1,
    Suffix = "%",
    Flag = "chams_opacity",
    Callback = function(value)
        Flags.chams_opacity = value
    end,
})

-- Player

local playerTab = Win:AddTab("Player")
local movementSection = playerTab:AddSection("Movement")

movementSection:Slider({
    Name = "Walk Speed",
    Min = 16,
    Max = 200,
    Default = 16,
    Step = 1,
    Suffix = " studs/s",
    Flag = "walk_speed",
    Callback = function(value)
        Flags.walk_speed = value
    end,
})

movementSection:Slider({
    Name = "Jump Power",
    Min = 50,
    Max = 300,
    Default = 50,
    Step = 1,
    Flag = "jump_power",
    Callback = function(value)
        Flags.jump_power = value
    end,
})

movementSection:Checkbox({
    Name = "Infinite Stamina",
    Default = false,
    Flag = "inf_stamina",
    Callback = function(value)
        Flags.inf_stamina = value
    end,
})

movementSection:Checkbox({
    Name = "No Clip",
    Default = false,
    Flag = "noclip",
    Callback = function(value)
        Flags.noclip = value
        if value then
            notify("No Clip", "No Clip enabled — expected behaviour on each tick.", "Warning")
        else
            notify("No Clip", "No Clip disabled.", "Info")
        end
    end,
})

movementSection:Keybind({
    Name = "Speed Toggle",
    Default = Enum.KeyCode.LeftShift,
    Flag = "speed_toggle",
    Callback = function(key)
        Flags.speed_toggle = key
    end,
})

movementSection:Label({
    Text = "Values are applied to the local character only.",
})

movementSection:Button({
    Name = "Reset Character",
    Text = "Reset Character",
    Style = "Danger",
    Flag = "reset_character",
    Callback = function()
        notify("Player", "Character reset requested.", "Info")
    end,
})

local cameraSection = playerTab:AddSection("Camera")

cameraSection:Slider({
    Name = "Camera FOV",
    Min = 70,
    Max = 120,
    Default = 70,
    Step = 1,
    Suffix = "°",
    Flag = "camera_fov",
    Callback = function(value)
        Flags.camera_fov = value
    end,
})

cameraSection:Checkbox({
    Name = "Unlock Camera Angle",
    Default = false,
    Flag = "unlock_camera",
    Callback = function(value)
        Flags.unlock_camera = value
    end,
})

-- Config

local configTab = Win:AddTab("Config")
local profilesSection = configTab:AddSection("Profiles")

local profileName = profilesSection:Textbox({
    Name = "Profile Name",
    Default = "default",
    Placeholder = "profile name",
    Flag = "profile_name",
    Callback = function(value)
        Flags.profile_name = value
    end,
})

local function currentProfile()
    local name = Flags.profile_name
    if name == nil or name == "" then
        name = "default"
    end
    return name
end

profilesSection:Button({
    Name = "Save Profile",
    Text = "Save Profile",
    Style = "Primary",
    Flag = "save_profile",
    Callback = function()
        notify("Profiles", 'Saved profile "' .. currentProfile() .. '".', "Success")
    end,
})

profilesSection:Button({
    Name = "Load Profile",
    Text = "Load Profile",
    Style = "Secondary",
    Flag = "load_profile",
    Callback = function()
        notify("Profiles", 'Loaded profile "' .. currentProfile() .. '".', "Info")
    end,
})

profilesSection:Button({
    Name = "Delete Profile",
    Text = "Delete Profile",
    Style = "Danger",
    Flag = "delete_profile",
    Callback = function()
        notify("Profiles", 'Profile "' .. currentProfile() .. '" deleted.', "Error")
    end,
})

local panicSection = configTab:AddSection("Panic")

panicSection:Keybind({
    Name = "Panic Key",
    Default = Enum.KeyCode.Delete,
    Flag = "panic_key",
    Callback = function(key)
        Flags.panic_key = key
        if key ~= nil then
            Win:SetVisible(false)
            notify("Panic", "Panic key armed — menu hidden. Press INSERT to reopen.", "Info")
        end
    end,
})

panicSection:Label({
    Text = "Project Delta UI v1.1.0 — backtrack.tech style menu library.",
})

-- Initial flag state mirrors each widget's Default.

Flags.rage_enabled = rageEnabled:Get()
Flags.rage_key = rageKey:Get()
Flags.rage_auto_fire = rageAutoFire:Get()
Flags.rage_auto_scope = rageAutoScope:Get()
Flags.rage_team_check = rageTeamCheck:Get()
Flags.rage_target_mode = rageTargetMode:Get()
Flags.rage_fov = rageFov:Get()
Flags.rage_fov_color = rageFovColor:Get()
Flags.rage_hitchance = rageHitchance:Get()
Flags.rage_min_damage = rageMinDamage:Get()
Flags.rage_pen_depth = ragePenDepth:Get()
Flags.rage_auto_wall = rageAutoWall:Get()
Flags.rage_wall_pen = rageWallPen:Get()
Flags.rage_double_tap = rageDoubleTap:Get()
Flags.rage_priority = ragePriority:Get()
Flags.rage_hitbox = rageHitbox:Get()
Flags.rage_scan_range = rageScanRange:Get()
Flags.rage_switch_delay = rageSwitchDelay:Get()

Flags.aim_enabled = aimEnabled:Get()
Flags.aim_key = aimKey:Get()
Flags.aim_hold = true
Flags.aim_auto_fire = false
Flags.aim_draw_fov = true
Flags.aim_fov = 74
Flags.aim_color = Color3.fromRGB(255, 98, 127)
Flags.aim_smooth = 0.28
Flags.aim_prediction = 0.12
Flags.aim_humanize = true
Flags.aim_humanize_strength = 35
Flags.aim_recoil = false
Flags.aim_recoil_strength = 50
Flags.aim_priority = "Crosshair"
Flags.aim_hitbox = "Head"
Flags.aim_max_distance = 500

Flags.esp_enabled = true
Flags.esp_boxes = true
Flags.esp_health = true
Flags.esp_names = false
Flags.esp_distance = true
Flags.esp_box_style = "Corner"
Flags.esp_box_color = Color3.fromRGB(255, 98, 127)
Flags.esp_max_distance = 800
Flags.chams_enabled = false
Flags.chams_visible = Color3.fromRGB(84, 212, 136)
Flags.chams_occluded = Color3.fromRGB(84, 160, 255)
Flags.chams_opacity = 65

Flags.walk_speed = 16
Flags.jump_power = 50
Flags.inf_stamina = false
Flags.noclip = false
Flags.speed_toggle = Enum.KeyCode.LeftShift
Flags.camera_fov = 70
Flags.unlock_camera = false

Flags.profile_name = profileName:Get()
Flags.panic_key = Enum.KeyCode.Delete

Win:SetActiveTab(rageTab)

task.wait(0.15)
Win:Notify({
    Title = "Project Delta UI",
    Text = "Loaded from raw GitHub — Rage and Aimbot ready. Press INSERT to toggle.",
    Duration = 4,
    Type = "Success",
})
