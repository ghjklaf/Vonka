local Library = loadstring(readfile('library.lua'))()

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
    
    Library:SetWatermark(('Script Hub | %s fps | %s ms'):format(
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
