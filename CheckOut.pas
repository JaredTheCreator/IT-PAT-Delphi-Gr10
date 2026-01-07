unit CheckOut;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, Vcl.StdCtrls, Vcl.ExtCtrls, Appointment,
  Vcl.Imaging.pngimage;

type
  TfrmCheckout = class(TForm)
    pnlBook: TPanel;
    imgCO: TImage;
    lblCheckbook: TLabel;
    btnCheck: TButton;
    memebook: TMemo;
    btnClose: TButton;
    btnBack12: TButton;
    procedure btnCheckClick(Sender: TObject);
    procedure FormCreate(Sender: TObject);
    procedure btnCloseClick(Sender: TObject);
    procedure btnBack12Click(Sender: TObject);



  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  frmCheckout: TfrmCheckout;
  iDay,iMonth : Integer;
  sHairStyle : string;

implementation



{$R *.dfm}

procedure TfrmCheckout.btnBack12Click(Sender: TObject);
begin
frmapp.show;      //Shows the form appointment
frmCheckOut.hide;   //hides the form checkout
end;

procedure TfrmCheckout.btnCheckClick(Sender: TObject);
begin
frmapp.iApp := frmapp.iDay + frmapp.iMonth ;

memebook.Clear;
memebook.Lines.Add('Recipt:') ;
memebook.Lines.Add('======================' );
memebook.Lines.Add('Day:          ' + inttostr(frmapp.iDay) );    //makes a layout for the global variables from the prevoius from
memebook.Lines.Add('Month:      ' + inttostr(frmapp.iMonth) );
memebook.Lines.Add('HairStyle:  ' + frmapp.sHairStyle );
memebook.Lines.Add('======================');
end;


procedure TfrmCheckout.btnCloseClick(Sender: TObject);
begin
application.Terminate;    // terminates the application
end;

procedure TfrmCheckout.FormCreate(Sender: TObject);
begin
memebook.Clear; // clears the memebook
end;

end.
