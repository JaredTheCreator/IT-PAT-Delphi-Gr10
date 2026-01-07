unit Appointment;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, Vcl.StdCtrls, Vcl.Samples.Spin,
  Vcl.ExtCtrls, Vcl.Imaging.pngimage;

type
  Tfrmapp = class(TForm)
    spnMonth: TSpinEdit;
    lbldate: TLabel;
    spnDay: TSpinEdit;
    lblMonth: TLabel;
    lblDay: TLabel;
    pnlapp: TPanel;
    imgBG: TImage;
    lblHair: TLabel;
    imghp1: TImage;
    imghp2: TImage;
    imghp3: TImage;
    cmbHC: TComboBox;
    pnlhc: TPanel;
    lblhp1: TLabel;
    lblhp2: TLabel;
    lblhp3: TLabel;
    btnBook: TButton;
    lblCheckOut: TLabel;
    btnBack3: TButton;
    btnHome: TButton;
    procedure spnMonthChange(Sender: TObject);
    procedure spnDayChange(Sender: TObject);
    procedure cmbHCChange(Sender: TObject);
    procedure btnBookClick(Sender: TObject);
    procedure btnBack3Click(Sender: TObject);
    procedure btnHomeClick(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  var
  iDay,iMonth,iApp : Integer;
  sHairStyle : string;

  end;

var
  frmapp: Tfrmapp;

implementation

uses CheckOut, Main ;

{$R *.dfm}

procedure Tfrmapp.btnBack3Click(Sender: TObject);
begin
frmapp.Hide;                   //shows login form and hides the appointment from
frmLogin.show;
end;

procedure Tfrmapp.btnBookClick(Sender: TObject);
begin
if spnMonth.Value  = 0 then
 begin
   showmessage('You Have Not selected A Month');
  exit
 end;

 if spnDay.Value = 0 then
 begin
   showmessage('You have not selected a Day');  //detacts if there is a value for the day, month or hairstyle
 exit
 end;


if cmbHC.ItemIndex = -1 then
 begin
   Showmessage('You Have Not Selected A HairStyle');

 end;

 if cmbHC.ItemIndex >= 0 then
 begin
   frmCheckOut.show;
   frmapp.Hide;
 end;

end;

procedure Tfrmapp.btnHomeClick(Sender: TObject);
begin
frmapp.Hide;
frmLogin.show;
end;

procedure Tfrmapp.cmbHCChange(Sender: TObject);
begin
sHairStyle := cmbHC.Text;     //Makes the values stored into a global string
end;

procedure Tfrmapp.spnDayChange(Sender: TObject);
begin
iDay := StrToInt(spnDay.Text);                         //set the values from the spin edits into the day and month integer
end;

procedure Tfrmapp.spnMonthChange(Sender: TObject);
begin
iMonth := StrToInt(spnMonth.Text);
end;

end.
