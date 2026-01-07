unit Admin;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, Vcl.ExtCtrls, Vcl.Imaging.jpeg, Stock, Appointment , HairStyles , ManageApp,
  Vcl.StdCtrls;

type
  Tfrmadm = class(TForm)
    pnlwc: TPanel;
    imgbg1: TImage;
    pnlStock: TPanel;
    pnlapp: TPanel;
    pnlhs: TPanel;
    btnBack: TButton;
    procedure pnlStockClick(Sender: TObject);
    procedure pnlappClick(Sender: TObject);
    procedure pnlhsClick(Sender: TObject);
    procedure btnBackClick(Sender: TObject);
    procedure FormShow(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  frmadm: Tfrmadm;

implementation

uses Main;

{$R *.dfm}

procedure Tfrmadm.pnlStockClick(Sender: TObject);
begin
frmstock.show;        //shows the next  form
frmadm.Hide;           //Hids the admin form
end;

procedure Tfrmadm.btnBackClick(Sender: TObject);
begin
frmLogin.show;          //shows the login form
frmadm.Hide;            // hides the admin form
end;

procedure Tfrmadm.FormShow(Sender: TObject);
begin
pnlwc.Caption := ' ';   //Clears the CaptionS
pnlwc.Caption :=  'WELCOME ' + Main.sUsername;    //changes the panels name and adds a string
end;

procedure Tfrmadm.pnlappClick(Sender: TObject);
begin
frmMapp.show;    //shows the appointment form
frmadm.Hide;    //hides the admin form
end;

procedure Tfrmadm.pnlhsClick(Sender: TObject);
begin
frmhair.show;
frmadm.Hide;
end;

end.
