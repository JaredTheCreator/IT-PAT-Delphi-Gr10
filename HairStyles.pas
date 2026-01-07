unit HairStyles;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, Vcl.ExtCtrls, Vcl.Imaging.pngimage,
  Vcl.StdCtrls;

type
  TfrmHair = class(TForm)
    imghair: TImage;
    pnlHE: TPanel;
    btnAdd: TButton;
    edtaddhair: TEdit;
    lblAdd: TLabel;
    lblRemove: TLabel;
    edtRemove: TEdit;
    btnRemove: TButton;
    btnBack4: TButton;
    procedure edtaddhairChange(Sender: TObject);
    procedure edtRemoveChange(Sender: TObject);
    procedure btnAddClick(Sender: TObject);
    procedure btnRemoveClick(Sender: TObject);
    procedure btnBack4Click(Sender: TObject);

  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  frmHair: TfrmHair;
  sHair , sHairR : String;


implementation

uses Appointment , Admin;

{$R *.dfm}


procedure TfrmHair.btnAddClick(Sender: TObject);
begin
frmapp.cmbHC.Items.Add(edtaddhair.Text) ; // adds item to combo box in appointment from

end;

procedure TfrmHair.btnBack4Click(Sender: TObject);
begin
frmadm.show;   //shows the admin from and hides the hairstyle form
self.Hide;
end;

procedure TfrmHair.btnRemoveClick(Sender: TObject);
Var
i2 : Integer;

begin
i2 := frmapp.cmbHC.Items.IndexOf(sHairR)  ;
if i2 <> -1 then
 begin
   frmapp.cmbHC.Items.Delete(i2) ;                 //the code checks for the item that one to be removed and removes it from the combo box
 end;

end;

procedure TfrmHair.edtaddhairChange(Sender: TObject);
begin
sHair := edtaddhair.Text;        // delcares the string as the Tedit

end;

procedure TfrmHair.edtRemoveChange(Sender: TObject);
begin
sHairR := edtRemove.Text;

end;

end.
