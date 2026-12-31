local PANEL = {}

function PANEL:Init()
    self:SetPos(0,ScrH()*0.5)
    self:SetSize(ScrW()*0.3,ScrH()*0.3)
    self:MakePopup()

    self.Navbar = self:Add("Panel")
    self.Navbar:Dock(TOP)
    self.Navbar:SetTall(40)
    self:PopulateNavbar()

    self.Chatbox = self:Add("NYX.UI.Panel")
    self.Chatbox:Dock(FILL)

    self.TextBox = self:Add("NYX.UI.InputField")
    self.TextBox:Dock(BOTTOM)
    -- self.TextBox:SetPlaceholderText("")
end

function PANEL:PopulateNavbar()
    for k, v in ipairs(NYX.Chat.Config.Chats) do
        self.Navbar[k] = self.Navbar:Add("NYX.UI.Button")
        self.Navbar[k]:Dock(LEFT)
        self.Navbar[k]:SetText(string.lower(v.Name))
        self.Navbar[k]:SizeToContents()
    end
end

function PANEL:Think()
    if input.IsKeyDown(KEY_ESCAPE) then
        self:Remove()
    end
end
-- function PANEL:Paint( w, h )
-- end

vgui.Register( "NYX.Chat.Chatbox", PANEL, "Panel" )


function NYX.Chat.Open(tab)
    local chatbox = vgui.Create("NYX.Chat.Chatbox")
end