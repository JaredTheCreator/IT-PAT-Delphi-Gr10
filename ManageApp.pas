unit ManageApp;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, Vcl.ExtCtrls, Vcl.StdCtrls,  Appointment,
  Vcl.Imaging.jpeg;

type
  TfrmMapp = class(TForm)
    pnlMApp: TPanel;
    imgbg5: TImage;
    memMapp: TMemo;
    btnCheck2: TButton;
    btnBack7: TButton;
    procedure btnCheck2Click(Sender: TObject);
    procedure btnBack7Click(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  frmMapp: TfrmMapp;

implementation

uses Admin;

{$R *.dfm}

procedure TfrmMapp.btnBack7Click(Sender: TObject);
begin
frmadm.show;                //shows the admin form and hides the manage appointment form
frmMapp.hide;
end;

procedure TfrmMapp.btnCheck2Click(Sender: TObject);
begin
memMapp.Lines.Clear;                    //clears the lines of memo box

 if frmapp.iDay > 0 then
 begin
 memMapp.Lines.Add('APPOINTMENTS SCHEDULED:');                //adds a structure to the memobox
  memMapp.Lines.Add('==========================');
  memMapp.Lines.Add('Day :' + inttostr(frmapp.iDay) ) ;

 end;

 if frmapp.iMonth > 0 then
 begin
   memMapp.Lines.Add('Month : ' + inttostr(frmapp.iMonth) ) ;
   memMapp.Lines.Add('Hairstyle :' + frmapp.sHairStyle);               //uses the string and itegers and put it in the structure made in the memobox
   memMapp.Lines.Add('==========================') ;
 end;

 if frmapp.iDay = 0 then
 begin
   memMapp.Lines.Add('You No Appointments Scheduled');         //detects  appointments
 end;


end;

end.
