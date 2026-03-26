local repo = 'https://raw.githubusercontent.com/ghjklaf/Ui-Library/refs/heads/main/'

local success, Library = pcall(function()
    return loadstring(game:HttpGet(repo .. 'Library.lua'))()
end)

if not success then
    error("Failed to load library: " .. tostring(Library))
end

if not Library then
    error("Library loaded but returned nil - check if the file has 'return Library' at the end")
end

print("Library loaded successfully!")

local Window = Library:CreateWindow({
    Title = 'Script Hub',
    Center = true,
    AutoShow = true,
    TabPadding = 4,
    MenuFadeTime = 0.2
})

local Icons = {
    Aimbot = 'rbxassetid://7743875962',
    Combat = 'rbxassetid://7743871002',
    Visuals = 'rbxassetid://7743868134',
    World = 'rbxassetid://7733955511',
    Movement = 'rbxassetid://7733674079',
    Player = 'rbxassetid://7733911621',
    Misc = 'rbxassetid://7734053495',
    Settings = 'rbxassetid://7733964640',
    Weapon = 'rbxassetid://7743871002',
    ESP = 'rbxassetid://7743868134',
    Teleport = 'rbxassetid://7733920644',
    Farm = 'rbxassetid://7734053495',
}

Window:AddTab({ Name = 'Combat', Icon = Icons.Combat })
Window:AddTab({ Name = 'Visuals', Icon = Icons.Visuals })
Window:AddTab({ Name = 'World', Icon = Icons.World })
Window:AddTab({ Name = 'Movement', Icon = Icons.Movement })
Window:AddTab({ Name = 'Misc', Icon = Icons.Misc })
Window:AddTab({ Name = 'UI Settings', Icon = Icons.Settings })

local Tabs = Window.Tabs

print("Available tabs:")
for name, tab in pairs(Tabs) do
    print("  -", name)
end

local CombatBox = Tabs.Combat:AddLeftGroupbox('Aimbot')

CombatBox:AddToggle('AimbotEnabled', {
    Text = 'Enable Aimbot',
    Default = false,
    Tooltip = 'Toggle aimbot on/off',
    Callback = function(Value)
        print('[cb] Aimbot:', Value)
    end
})

CombatBox:AddToggle('TeamCheck', {
    Text = 'Team Check',
    Default = true,
    Tooltip = 'Ignore teammates',
    Callback = function(Value)
        print('[cb] Team Check:', Value)
    end
})

CombatBox:AddToggle('VisibleCheck', {
    Text = 'Visible Check',
    Default = true,
    Tooltip = 'Only aim at visible targets',
    Callback = function(Value)
        print('[cb] Visible Check:', Value)
    end
})

CombatBox:AddSlider('AimbotFOV', {
    Text = 'FOV Size',
    Default = 100,
    Min = 50,
    Max = 500,
    Rounding = 0,
    Compact = false,
    Callback = function(Value)
        print('[cb] FOV:', Value)
    end
})

CombatBox:AddSlider('AimbotSmooth', {
    Text = 'Smoothness',
    Default = 1,
    Min = 0,
    Max = 10,
    Rounding = 1,
    Compact = false,
    Callback = function(Value)
        print('[cb] Smoothness:', Value)
    end
})

CombatBox:AddDropdown('AimbotPart', {
    Values = { 'Head', 'Torso', 'HumanoidRootPart' },
    Default = 1,
    Multi = false,
    Text = 'Target Part',
    Tooltip = 'Which body part to aim at',
    Callback = function(Value)
        print('[cb] Target Part:', Value)
    end
})

local WeaponBox = Tabs.Combat:AddRightGroupbox('Weapon Mods')

WeaponBox:AddToggle('InfiniteAmmo', {
    Text = 'Infinite Ammo',
    Default = false,
    Tooltip = 'Never run out of ammo',
    Callback = function(Value)
        print('[cb] Infinite Ammo:', Value)
    end
})

WeaponBox:AddToggle('NoRecoil', {
    Text = 'No Recoil',
    Default = false,
    Tooltip = 'Remove weapon recoil',
    Callback = function(Value)
        print('[cb] No Recoil:', Value)
    end
})

WeaponBox:AddToggle('NoSpread', {
    Text = 'No Spread',
    Default = false,
    Tooltip = 'Remove bullet spread',
    Callback = function(Value)
        print('[cb] No Spread:', Value)
    end
})

WeaponBox:AddToggle('RapidFire', {
    Text = 'Rapid Fire',
    Default = false,
    Tooltip = 'Increase fire rate',
    Callback = function(Value)
        print('[cb] Rapid Fire:', Value)
    end
})

local VisualsBox = Tabs.Visuals:AddLeftGroupbox('ESP')

VisualsBox:AddToggle('PlayerESP', {
    Text = 'Player ESP',
    Default = false,
    Tooltip = 'See players through walls',
    Callback = function(Value)
        print('[cb] Player ESP:', Value)
    end
})

VisualsBox:AddToggle('NameESP', {
    Text = 'Name ESP',
    Default = false,
    Tooltip = 'Show player names',
    Callback = function(Value)
        print('[cb] Name ESP:', Value)
    end
})

VisualsBox:AddToggle('HealthESP', {
    Text = 'Health ESP',
    Default = false,
    Tooltip = 'Show player health',
    Callback = function(Value)
        print('[cb] Health ESP:', Value)
    end
})

VisualsBox:AddToggle('DistanceESP', {
    Text = 'Distance ESP',
    Default = false,
    Tooltip = 'Show distance to players',
    Callback = function(Value)
        print('[cb] Distance ESP:', Value)
    end
})

VisualsBox:AddToggle('BoxESP', {
    Text = 'Box ESP',
    Default = false,
    Tooltip = 'Draw boxes around players',
    Callback = function(Value)
        print('[cb] Box ESP:', Value)
    end
})

VisualsBox:AddLabel('ESP Color'):AddColorPicker('ESPColor', {
    Default = Color3.fromRGB(255, 255, 255),
    Title = 'ESP Color',
    Transparency = 0,
    Callback = function(Value)
        print('[cb] ESP Color:', Value)
    end
})

local ChamsBox = Tabs.Visuals:AddRightGroupbox('Chams')

ChamsBox:AddToggle('PlayerChams', {
    Text = 'Player Chams',
    Default = false,
    Tooltip = 'Highlight players',
    Callback = function(Value)
        print('[cb] Player Chams:', Value)
    end
})

ChamsBox:AddLabel('Chams Color'):AddColorPicker('ChamsColor', {
    Default = Color3.fromRGB(255, 0, 0),
    Title = 'Chams Color',
    Transparency = 0.5,
    Callback = function(Value)
        print('[cb] Chams Color:', Value)
    end
})

local WorldBox = Tabs.World:AddLeftGroupbox('World Modifications')

WorldBox:AddToggle('Fullbright', {
    Text = 'Fullbright',
    Default = false,
    Tooltip = 'Remove darkness',
    Callback = function(Value)
        print('[cb] Fullbright:', Value)
    end
})

WorldBox:AddToggle('NoFog', {
    Text = 'No Fog',
    Default = false,
    Tooltip = 'Remove fog',
    Callback = function(Value)
        print('[cb] No Fog:', Value)
    end
})

WorldBox:AddToggle('NoClip', {
    Text = 'NoClip',
    Default = false,
    Tooltip = 'Walk through walls',
    Callback = function(Value)
        print('[cb] NoClip:', Value)
    end
})

WorldBox:AddSlider('TimeOfDay', {
    Text = 'Time of Day',
    Default = 14,
    Min = 0,
    Max = 24,
    Rounding = 0,
    Compact = false,
    Callback = function(Value)
        print('[cb] Time:', Value)
    end
})

local TeleportBox = Tabs.World:AddRightGroupbox('Teleports')

TeleportBox:AddButton({
    Text = 'Teleport to Player',
    Func = function()
        print('Teleporting to player...')
    end,
    Tooltip = 'Teleport to selected player'
})

TeleportBox:AddDropdown('TeleportPlayer', {
    SpecialType = 'Player',
    Text = 'Select Player',
    Tooltip = 'Choose a player to teleport to',
    Callback = function(Value)
        print('[cb] Selected player:', Value)
    end
})

TeleportBox:AddButton({
    Text = 'Teleport to Spawn',
    Func = function()
        print('Teleporting to spawn...')
    end,
    Tooltip = 'Teleport to spawn point'
})

local MovementBox = Tabs.Movement:AddLeftGroupbox('Movement')

MovementBox:AddToggle('SpeedHack', {
    Text = 'Speed Hack',
    Default = false,
    Tooltip = 'Increase walk speed',
    Callback = function(Value)
        print('[cb] Speed Hack:', Value)
    end
})

MovementBox:AddSlider('WalkSpeed', {
    Text = 'Walk Speed',
    Default = 16,
    Min = 16,
    Max = 200,
    Rounding = 0,
    Compact = false,
    Callback = function(Value)
        print('[cb] Walk Speed:', Value)
    end
})

MovementBox:AddToggle('JumpPower', {
    Text = 'Jump Power',
    Default = false,
    Tooltip = 'Increase jump height',
    Callback = function(Value)
        print('[cb] Jump Power:', Value)
    end
})

MovementBox:AddSlider('JumpHeight', {
    Text = 'Jump Height',
    Default = 50,
    Min = 50,
    Max = 200,
    Rounding = 0,
    Compact = false,
    Callback = function(Value)
        print('[cb] Jump Height:', Value)
    end
})

MovementBox:AddToggle('InfiniteJump', {
    Text = 'Infinite Jump',
    Default = false,
    Tooltip = 'Jump infinitely',
    Callback = function(Value)
        print('[cb] Infinite Jump:', Value)
    end
})

MovementBox:AddToggle('Fly', {
    Text = 'Fly',
    Default = false,
    Tooltip = 'Enable flight',
    Callback = function(Value)
        print('[cb] Fly:', Value)
    end
})

MovementBox:AddLabel('Fly Keybind'):AddKeyPicker('FlyKeybind', {
    Default = 'E',
    SyncToggleState = false,
    Mode = 'Toggle',
    Text = 'Fly Toggle',
    NoUI = false,
    Callback = function(Value)
        print('[cb] Fly keybind:', Value)
    end
})

local MiscBox = Tabs.Misc:AddLeftGroupbox('Miscellaneous')

MiscBox:AddToggle('AutoFarm', {
    Text = 'Auto Farm',
    Icon = Icons.Farm,
    Default = false,
    Tooltip = 'Automatically farm',
    Callback = function(Value)
        print('[cb] Auto Farm:', Value)
    end
})

MiscBox:AddToggle('AntiAFK', {
    Text = 'Anti AFK',
    Icon = Icons.Misc,
    Default = false,
    Tooltip = 'Prevent being kicked for inactivity',
    Callback = function(Value)
        print('[cb] Anti AFK:', Value)
    end
})

MiscBox:AddToggle('AutoCollect', {
    Text = 'Auto Collect',
    Icon = Icons.Farm,
    Default = false,
    Tooltip = 'Automatically collect items',
    Callback = function(Value)
        print('[cb] Auto Collect:', Value)
    end
})

MiscBox:AddButton({
    Text = 'Rejoin Server',
    Icon = Icons.Misc,
    Func = function()
        print('Rejoining server...')
    end,
    Tooltip = 'Rejoin the current server'
})

MiscBox:AddButton({
    Text = 'Server Hop',
    Icon = Icons.Misc,
    Func = function()
        print('Server hopping...')
    end,
    Tooltip = 'Join a different server'
})

local PlayerBox = Tabs.Misc:AddRightGroupbox('Player')

PlayerBox:AddToggle('GodMode', {
    Text = 'God Mode',
    Icon = Icons.Player,
    Default = false,
    Risky = true,
    Tooltip = 'Take no damage',
    Callback = function(Value)
        print('[cb] God Mode:', Value)
    end
})

PlayerBox:AddToggle('InfiniteStamina', {
    Text = 'Infinite Stamina',
    Icon = Icons.Player,
    Default = false,
    Tooltip = 'Never run out of stamina',
    Callback = function(Value)
        print('[cb] Infinite Stamina:', Value)
    end
})

PlayerBox:AddInput('CustomName', {
    Default = '',
    Numeric = false,
    Finished = true,
    Text = 'Custom Name',
    Tooltip = 'Change your display name',
    Placeholder = 'Enter name...',
    Callback = function(Value)
        print('[cb] Custom Name:', Value)
    end
})

Library:SetWatermarkVisibility(true)

local FrameTimer = tick()
local FrameCounter = 0;
local FPS = 60;

local WatermarkConnection = game:GetService('RunService').RenderStepped:Connect(function()
    FrameCounter += 1;
    
    if (tick() - FrameTimer) >= 1 then
        FPS = FrameCounter;
        FrameTimer = tick();
        FrameCounter = 0;
    end;
    
    Library:SetWatermark(('LinoriaLib demo | %s fps | %s ms'):format(
        math.floor(FPS),
        math.floor(game:GetService('Stats').Network.ServerStatsItem['Data Ping']:GetValue())
    ));
end);

Library.KeybindFrame.Visible = true;

Library:OnUnload(function()
    WatermarkConnection:Disconnect()
    print('Unloaded!')
    Library.Unloaded = true
end)

local UISettingsTab = Tabs['UI Settings'] or Window.Tabs['UI Settings']
if not UISettingsTab then
    print("ERROR: UI Settings tab not found!")
    print("Available tabs:", Tabs)
    for k,v in pairs(Tabs) do print("  ", k, v) end
    return
end

local MenuGroup = UISettingsTab:AddLeftGroupbox('Menu')

MenuGroup:AddButton('Unload', function() Library:Unload() end)
MenuGroup:AddLabel('Menu bind'):AddKeyPicker('MenuKeybind', { Default = 'End', NoUI = true, Text = 'Menu keybind' })

Library.ToggleKeybind = Options.MenuKeybind
