unit Stock;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, Vcl.ExtCtrls, Vcl.Imaging.pngimage,
  Vcl.StdCtrls;

type
  TfrmStock = class(TForm)
    imgStock: TImage;
    pnlStock: TPanel;
    cmbStock: TComboBox;
    edtAddS: TEdit;
    edtRemoveS: TEdit;
    lblAddS: TLabel;
    lblRemoveS: TLabel;
    btnAddS: TButton;
    btnRemoveS: TButton;
    btnBack4: TButton;
    procedure edtAddSChange(Sender: TObject);
    procedure edtRemoveSChange(Sender: TObject);
    procedure btnAddSClick(Sender: TObject);
    procedure btnRemoveSClick(Sender: TObject);
    procedure btnBack4Click(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  frmStock: TfrmStock;

 sStockA, sStockR : String ;

implementation

uses Admin;

{$R *.dfm}

procedure TfrmStock.btnAddSClick(Sender: TObject);
begin
 cmbStock.Items.Add(sStockA) ;                //adds the string to the combo box
end;

procedure TfrmStock.btnBack4Click(Sender: TObject);
begin
frmadm.show  ;                        //shows admin form and hides the stock form
self.Hide;
end;

procedure TfrmStock.btnRemoveSClick(Sender: TObject);
Var
iStock : Integer;

begin
iStock := cmbStock.Items.IndexOf(sStockR)  ;
if iStock <> -1 then
 begin                                                  //removes items from the combo box
   cmbStock.Items.Delete(iStock) ;
 end;


end;

procedure TfrmStock.edtAddSChange(Sender: TObject);
begin
sStockA := edtAddS.Text;                                         //sets the Tedit as the add string
end;

procedure TfrmStock.edtRemoveSChange(Sender: TObject);
begin
sStockR := edtRemoveS.Text;                                      //sets the Tedt as the remove string
end;

end.
