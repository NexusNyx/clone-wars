local PANEL = {}

function PANEL:Init()
    self:SetWide(ScrW()*0.9)
    self:SetTall(ScrH()*0.9)
    self:Center()
    self:SetTitle("reactor")

    local TotalWidth,TotalHeight = self:GetWide(),self:GetTall()

    --[[------------------------------------
    Aux Reactor
    ]]--------------------------------------
    self.LeftPanel = self:Add("Panel")
        self.LeftPanel:Dock(LEFT)
        self.LeftPanel:SetWide(TotalWidth*.2)
        self.LeftPanel:DockMargin(0,0,12,0)

        self.LeftPanel.Header = self.LeftPanel:Add("NYX.UI.Panel")
            self.LeftPanel.Header:Dock(TOP)
            self.LeftPanel.Header:SetTall(TotalHeight*.1)
            self.LeftPanel.Header:DockMargin(0,0,0,12)
            NYX.UI.DrawHeader(self.LeftPanel.Header,"Auxillary")
            

        self.LeftPanel.Body = self.LeftPanel:Add("NYX.UI.Panel")
            self.LeftPanel.Body:Dock(FILL)

            for k, v in pairs(NYX.Ship.Reactor.Config.Aux) do
                self.LeftPanel.Body[k] = self.LeftPanel.Body:Add("NYX.UI.Panel")
                    self.LeftPanel.Body[k]:Dock(TOP)
                    self.LeftPanel.Body[k]:SetTall(TotalHeight*0.1)
                    self.LeftPanel.Body[k]:DockMargin(12,12,12,0)
                    NYX.UI.DrawSubHeader(self.LeftPanel.Body[k],k)

                    self.LeftPanel.Body[k].Switch = self.LeftPanel.Body[k]:Add("NYX.UI.ToggleButton")
                        self.LeftPanel.Body[k].Switch:Dock(BOTTOM)
                        self.LeftPanel.Body[k].Switch:DockMargin(12,0,12,12)
                        self.LeftPanel.Body[k].Switch.DoClick = function(self)
                            NYX.Ship.Reactor.Data.AuxActive[k] = self:GetToggle()
                            NYX.Ship.Reactor.SyncChanges()
                        end
            end

    --[[------------------------------------
    Primary Reactor
    ]]--------------------------------------
    self.RightPanel = self:Add("Panel")
        self.RightPanel:Dock(FILL)

        self.RightPanel.Header = self.RightPanel:Add("NYX.UI.Panel")
            self.RightPanel.Header:Dock(TOP)
            self.RightPanel.Header:SetTall(TotalHeight*.1)
            self.RightPanel.Header:DockMargin(0,0,0,12)
            NYX.UI.DrawHeader(self.RightPanel.Header,"Primary")

        local container = self.RightPanel:Add("Panel")
            container:Dock(LEFT)
            container:SetWide(TotalWidth*0.4)

            --[[------------------------------------
            Power tuning
            ]]--------------------------------------

            self.RightPanel.SliderPanel = container:Add("NYX.UI.Panel")
                self.RightPanel.SliderPanel:Dock(FILL)

                NYX.UI.DrawSubHeader(self.RightPanel.SliderPanel,"engines")
                self.RightPanel.SliderPanel.Engines = self.RightPanel.SliderPanel:Add("NYX.UI.Slider")
                    self.RightPanel.SliderPanel.Engines:Dock(TOP)
                    self.RightPanel.SliderPanel.Engines:DockMargin(100,12,100,12)
                    function self.RightPanel.SliderPanel.Engines:OnValueChanged(fraction)
                        NYX.Ship.Reactor.Data.Power["Engines"] = fraction
                        NYX.Ship.Reactor.SyncChanges()
                    end

                NYX.UI.DrawSubHeader(self.RightPanel.SliderPanel,"shields")
                self.RightPanel.SliderPanel.Shields = self.RightPanel.SliderPanel:Add("NYX.UI.Slider")
                    self.RightPanel.SliderPanel.Shields:Dock(TOP)
                    self.RightPanel.SliderPanel.Shields:DockMargin(100,12,100,12)
                    function self.RightPanel.SliderPanel.Shields:OnValueChanged(fraction)
                        NYX.Ship.Reactor.Data.Power["Shields"] = fraction
                        NYX.Ship.Reactor.SyncChanges()
                    end

                NYX.UI.DrawSubHeader(self.RightPanel.SliderPanel,"weapons")
                self.RightPanel.SliderPanel.Weapons = self.RightPanel.SliderPanel:Add("NYX.UI.Slider")
                    self.RightPanel.SliderPanel.Weapons:Dock(TOP)
                    self.RightPanel.SliderPanel.Weapons:DockMargin(100,12,100,12)
                    function self.RightPanel.SliderPanel.Weapons:OnValueChanged(fraction)
                        NYX.Ship.Reactor.Data.Power["Weapons"] = fraction
                        NYX.Ship.Reactor.SyncChanges()
                    end

                NYX.UI.DrawSubHeader(self.RightPanel.SliderPanel,"total usage")
                self.RightPanel.SliderPanel.Total = self.RightPanel.SliderPanel:Add("NYX.UI.Slider")
                    self.RightPanel.SliderPanel.Total:Dock(TOP)
                    self.RightPanel.SliderPanel.Total:DockMargin(100,12,100,12)
                    function self.RightPanel.SliderPanel.Total:OnValueChanged(fraction)
                        NYX.Ship.Reactor.Data.Total = fraction
                        NYX.Ship.Reactor.SyncChanges()
                    end

            --[[------------------------------------
            Coolant controls
            ]]--------------------------------------

            self.RightPanel.CoolantPanel = container:Add("NYX.UI.Panel")
                self.RightPanel.CoolantPanel:Dock(BOTTOM)
                self.RightPanel.CoolantPanel:SetTall(TotalHeight*0.25)
                self.RightPanel.CoolantPanel:SetWide(TotalWidth*0.4)
                self.RightPanel.CoolantPanel:DockMargin(0,12,0,0)

                local ButtonWidth = (self.RightPanel.CoolantPanel:GetWide()/2)-18

                NYX.UI.DrawSubHeader(self.RightPanel.CoolantPanel,"Coolant Pump")
                self.RightPanel.CoolantPanel.Bar = self.RightPanel.CoolantPanel:Add("NYX.UI.Panel")
                    self.RightPanel.CoolantPanel.Bar:Dock(TOP)
                    self.RightPanel.CoolantPanel.Bar:DockMargin(12,0,12,12)
                    self.RightPanel.CoolantPanel.Bar:SetTall(TotalHeight*.05)
                    function self.RightPanel.CoolantPanel.Bar:Paint(w,h)
                        local length = (GetGlobal2Int("NYX.Ship.Reactor.Coolant",NYX.Ship.Reactor.Config.CoolantCapacity) / NYX.Ship.Reactor.Config.CoolantCapacity) *w

                        surface.SetDrawColor( NYX.UI.Outline)
                        surface.DrawRect(0,0,length,h)

                        surface.SetDrawColor( NYX.UI.Outline)
                        surface.DrawOutlinedRect(0,0,w,h,2)

                    end

                self.RightPanel.CoolantPanel.Toggle = self.RightPanel.CoolantPanel:Add("NYX.UI.ToggleButton")
                    self.RightPanel.CoolantPanel.Toggle:Dock(FILL)
                    self.RightPanel.CoolantPanel.Toggle:DockMargin(12,0,12,12)
                    self.RightPanel.CoolantPanel.Toggle.DoClick = function(self)
                        NYX.Ship.Reactor.Data.CoolantActive = self:GetToggle()
                        NYX.Ship.Reactor.SyncChanges()
                    end
                    
        --[[------------------------------------
        Data readout
        ]]--------------------------------------

        self.RightPanel.Data = self.RightPanel:Add("NYX.UI.Panel")
            self.RightPanel.Data:Dock(FILL)
            self.RightPanel.Data:DockMargin(12,0,0,0)

            self.RightPanel.Data.Output = self.RightPanel.Data:Add("DPanel")
                self.RightPanel.Data.Output:Dock(TOP)
                self.RightPanel.Data.Output:DockMargin(12,12,12,12)
                self.RightPanel.Data.Output:SetTall(TotalHeight*.2)
                function self.RightPanel.Data.Output:Paint(w,h)
	                draw.SimpleText( "Engines Usage: "..NYX.Ship.Reactor.GetSystemOutput("Engines"), "DermaDefault", 50, 50, color_white )
	                draw.SimpleText( "Shields Usage:"..NYX.Ship.Reactor.GetSystemOutput("Shields"), "DermaDefault", 50, 75, color_white )
	                draw.SimpleText( "Weapons Usage:"..NYX.Ship.Reactor.GetSystemOutput("Weapons"), "DermaDefault", 50, 100, color_white )
	                draw.SimpleText( "Total Usage: "..NYX.Ship.Reactor.GetTotalOutput(), "DermaDefault", 50, 125, color_white )
                end


            NYX.UI.DrawSubHeader(self.RightPanel.Data,"Temperature")
            self.RightPanel.Data.Temperature = self.RightPanel.Data:Add("NYX.UI.Panel")
                self.RightPanel.Data.Temperature:Dock(TOP)
                self.RightPanel.Data.Temperature:DockMargin(12,0,12,12)
                self.RightPanel.Data.Temperature:SetTall(TotalHeight*.05)
                function self.RightPanel.Data.Temperature:Paint(w,h)
                    local Length = (GetGlobal2Int("NYX.Ship.Reactor.Temperature",0)/NYX.Ship.Reactor.Config.MaxTemperature*w)

                    surface.SetDrawColor( NYX.UI.Outline)
                    surface.DrawRect(0,0,Length,h)

                    surface.SetDrawColor( NYX.UI.Outline)
                    surface.DrawOutlinedRect(0,0,w,h,2)
                end

            NYX.UI.DrawSubHeader(self.RightPanel.Data,"Reactor Stability")
            self.RightPanel.Data.Stability = self.RightPanel.Data:Add("NYX.UI.Panel")
                self.RightPanel.Data.Stability:Dock(TOP)
                self.RightPanel.Data.Stability:DockMargin(12,0,12,12)
                self.RightPanel.Data.Stability:SetTall(TotalHeight*.05)
                function self.RightPanel.Data.Stability:Paint(w,h)
                    local Length = (GetGlobal2Int("NYX.Ship.Reactor.Stability",0)/100*w)

                    surface.SetDrawColor( NYX.UI.Outline)
                    surface.DrawRect(0,0,Length,h)

                    surface.SetDrawColor( NYX.UI.Outline)
                    surface.DrawOutlinedRect(0,0,w,h,2)
                end

            NYX.UI.DrawSubHeader(self.RightPanel.Data,"Power Distribution")
            self.RightPanel.Data.Distribution = self.RightPanel.Data:Add("NYX.UI.Panel")
                self.RightPanel.Data.Distribution:Dock(TOP)
                self.RightPanel.Data.Distribution:DockMargin(12,0,12,12)
                self.RightPanel.Data.Distribution:SetTall(TotalHeight*.05)
                function self.RightPanel.Data.Distribution:Paint(w,h)
                    local Engines = (NYX.Ship.Reactor.GetSystemOutput("Engines")/NYX.Ship.Reactor.Config.MaxOutput*w)
                    local Shields = (NYX.Ship.Reactor.GetSystemOutput("Shields")/NYX.Ship.Reactor.Config.MaxOutput*w)
                    local Weapons = (NYX.Ship.Reactor.GetSystemOutput("Weapons")/NYX.Ship.Reactor.Config.MaxOutput*w)

                    surface.SetDrawColor(Color(255,0,0))
                    surface.DrawRect(0,0,Engines,h)

                    surface.SetDrawColor(Color(0,255,0))
                    surface.DrawRect(Engines,0,Shields,h)

                    surface.SetDrawColor(Color(0,0,255))
                    surface.DrawRect(Engines+Shields,0,Weapons,h)

                    surface.SetDrawColor( NYX.UI.Outline)
                    surface.DrawOutlinedRect(0,0,w,h,2)

                end

            NYX.UI.DrawSubHeader(self.RightPanel.Data,"Fuel")
            self.RightPanel.Data.Fuel = self.RightPanel.Data:Add("NYX.UI.Panel")
                self.RightPanel.Data.Fuel:Dock(TOP)
                self.RightPanel.Data.Fuel:DockMargin(12,0,12,12)
                self.RightPanel.Data.Fuel:SetTall(TotalHeight*.05)
                function self.RightPanel.Data.Fuel:Paint(w,h)
                    local Length = (GetGlobal2Int("NYX.Ship.Reactor.Fuel",NYX.Ship.Reactor.Config.FuelCap)/NYX.Ship.Reactor.Config.FuelCap*w)

                    surface.SetDrawColor( NYX.UI.Outline)
                    surface.DrawRect(0,0,Length,h)

                    surface.SetDrawColor( NYX.UI.Outline)
                    surface.DrawOutlinedRect(0,0,w,h,2)
                end

            NYX.UI.DrawSubHeader(self.RightPanel.Data,"Overcharge")
            self.RightPanel.Data.Overcharge = self.RightPanel.Data:Add("NYX.UI.Panel")
                self.RightPanel.Data.Overcharge:Dock(TOP)
                self.RightPanel.Data.Overcharge:DockMargin(12,0,12,12)
                self.RightPanel.Data.Overcharge:SetTall(TotalHeight*.05)
                    
    --[[------------------------------------
    Networking
    ]]--------------------------------------

    net.Receive("NYX.Ship.Reactor.Update", function(len)
        local data = net.ReadTable(false)

        NYX.Ship.Reactor.Data = data

        self.RightPanel.SliderPanel.Engines.Fraction = NYX.Ship.Reactor.Data.Power.Engines
        self.RightPanel.SliderPanel.Shields.Fraction = NYX.Ship.Reactor.Data.Power.Shields
        self.RightPanel.SliderPanel.Weapons.Fraction = NYX.Ship.Reactor.Data.Power.Weapons
        self.RightPanel.SliderPanel.Total.Fraction = NYX.Ship.Reactor.Data.Total

        self.RightPanel.CoolantPanel.Toggle:SetToggle(NYX.Ship.Reactor.Data.CoolantActive)

        for k, v in pairs(NYX.Ship.Reactor.Data.AuxActive) do
            self.LeftPanel.Body[k].Switch:SetToggle(v)
        end
    end)







    
       
end

function PANEL:Paint(w,h) end

local delay = 1
function PANEL:Think()
    -- if CurTime() < delay then return end

    -- delay = CurTime()+1
end

vgui.Register( "NYX.Ship.PowerPanel", PANEL, "NYX.UI.Frame" )

