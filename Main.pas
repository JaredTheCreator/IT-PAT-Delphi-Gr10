unit Main;

// Jared Veldtsman

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants,
  System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, Vcl.ToolWin, Vcl.ComCtrls, Admin,
  Client,
  Vcl.StdCtrls, Vcl.ExtCtrls, Vcl.Imaging.jpeg;

type
  TfrmLogin = class(TForm)
    btnLogin: TButton;
    edtuser: TEdit;
    cmbbtn: TImage;
    cmbRole: TComboBox;
    pnlMain: TPanel;
    btnClose2: TButton;
    procedure edtuserChange(Sender: TObject);
    procedure btnLoginClick(Sender: TObject);
    procedure btnClose2Click(Sender: TObject);

  private
    { Private declarations }
  public
    { Public declarations }
  end;

Var
  frmLogin: TfrmLogin;
  sUsername: String;

implementation

{$R *.dfm}

procedure TfrmLogin.btnClose2Click(Sender: TObject);
begin
application.Terminate; // terminates the program
end;

procedure TfrmLogin.btnLoginClick(Sender: TObject);
begin
  if length(edtUser.Text) = 0 then
  begin
    showMessage('YOU HAVE NOT FILLED IN YOUR USERNAME!!');
    exit
  end ;


  if cmbRole.ItemIndex = -1 then
  begin
    showmessage('YOU HAVE NOT SELECTED A ROLE')    //Show a message if you didnt select and option from the combobox
  end;

  if cmbRole.ItemIndex = 0 then
  begin
    frmadm.show;           //shows the Admin form
    frmLogin.Hide;            //hides the Login form
  end;

  if cmbRole.ItemIndex = 1 then
  begin
    frmclnt.show;         //shows the clinet form
    frmLogin.Hide;         //hides the login from

  end;


end;

procedure TfrmLogin.edtuserChange(Sender: TObject);

begin
  sUsername := edtuser.Text; // changes the properties of edtuser
  btnLogin.Font.Color := clBlack;
end;

end.
