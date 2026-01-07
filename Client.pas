unit Client;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, Vcl.ExtCtrls, Vcl.Imaging.jpeg, Appointment,
  Vcl.Imaging.pngimage, Vcl.StdCtrls;

type
  Tfrmclnt = class(TForm)
    Image1: TImage;
    pn2: TPanel;
    pnlC1: TPanel;
    Image2: TImage;
    btnBack2: TButton;
    procedure pnlC1Click(Sender: TObject);
    procedure btnBack2Click(Sender: TObject);
    procedure FormShow(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }

  end;

var
  frmclnt: Tfrmclnt;

implementation

uses Main;



{$R *.dfm}

procedure Tfrmclnt.btnBack2Click(Sender: TObject);
begin
frmLogin.show;          //shows the login form and hidea the clinet form
frmclnt.Hide;
end;



procedure Tfrmclnt.FormShow(Sender: TObject);
begin
pn2.Caption := ' ' ;
pn2.Caption := 'WELCOME ' + main.sUsername;      //Changes the caption of the panel
end;

procedure Tfrmclnt.pnlC1Click(Sender: TObject);
begin
frmapp.show;
frmclnt.Hide;                 //shows the appointment form and hides the client form
end;

end.
